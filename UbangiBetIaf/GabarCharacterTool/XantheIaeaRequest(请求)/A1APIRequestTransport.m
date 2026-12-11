#import "A1APIRequestTransport.h"

#import <AFNetworking.h>

#import "A1APIClientCrypto.h"
#import "QYCLA_RequestUrlConst.h"
#import "QYCLA_UserDefaults.h"
#import "QYCLA_YZEGlobalTool.h"

static NSString * const A1ConfigPath = @"app/basic/config";
static NSString * const A1ChallengePath = @"account/login/challenge";

typedef void (^A1APIExchangeCompletion)(NSDictionary *response, NSInteger status, NSError *error);

static NSError *A1TransportError(NSInteger code, NSString *message) {
    return [NSError errorWithDomain:@"com.a1.api.transport" code:code
                           userInfo:@{NSLocalizedDescriptionKey:message}];
}

static NSDictionary *A1RequestParameters(NSDictionary *parameters) {
    NSMutableDictionary *body = [parameters mutableCopy];
    [body removeObjectsForKeys:@[@"access_token", @"sign"]];
    return body;
}

static BOOL A1RequiresLoginProof(NSString *path) {
    NSArray *paths = @[@"account/login/index", @"account/login/accountLogin", @"account/login/phonePwd",
                       @"account/login/phoneCodePwd", @"account/register/index", @"account/login/switchAccount"];
    return [paths containsObject:path];
}

static NSString *A1SessionNonce(void) {
    uint8_t bytes[16];
    if (SecRandomCopyBytes(kSecRandomDefault, sizeof(bytes), bytes) != errSecSuccess) return nil;

    NSMutableString *nonce = [NSMutableString stringWithCapacity:32];
    for (NSUInteger index = 0; index < sizeof(bytes); index++) {
        [nonce appendFormat:@"%02x", bytes[index]];
    }
    return nonce;
}

static NSDictionary *A1LegacyResponse(NSDictionary *response) {
    NSInteger code = [response[@"code"] integerValue];
    NSDictionary *data = response[@"data"];
    // a1api wraps a top-level list or scalar in a single field.
    id legacyData = data;
    if (data.count == 1) {
        if ([data[@"items"] isKindOfClass:[NSArray class]]) legacyData = data[@"items"];
        if (data[@"value"] && ![data[@"value"] isKindOfClass:[NSDictionary class]] &&
            ![data[@"value"] isKindOfClass:[NSArray class]]) legacyData = data[@"value"];
    }
    return @{@"c":@(code == 200 ? 0 : code), @"m":response[@"msg"], @"d":legacyData};
}

@interface A1APIRequestTransport ()

@property (nonatomic, strong) AFHTTPSessionManager *manager;
@property (nonatomic, strong) NSMutableArray<A1APICompletion> *configWaiters;
@property (nonatomic, copy) NSString *requestKeyOrigin;
@property (nonatomic, assign) NSUInteger generation;

@end

@implementation A1APIRequestTransport

+ (instancetype)sharedInstance {
    static A1APIRequestTransport *transport;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        transport = [[A1APIRequestTransport alloc] init];
    });
    return transport;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _manager = [AFHTTPSessionManager manager];
        _manager.requestSerializer.timeoutInterval = 15;
        _manager.responseSerializer = [AFHTTPResponseSerializer serializer];
        _manager.responseSerializer.acceptableStatusCodes = nil;
        _manager.completionQueue = dispatch_get_main_queue();
        [_manager setTaskWillPerformHTTPRedirectionBlock:^NSURLRequest *(
            NSURLSession *session, NSURLSessionTask *task, NSURLResponse *response, NSURLRequest *request) {
            return nil;
        }];
        _configWaiters = [NSMutableArray array];
    }
    return self;
}

- (void)sendPath:(NSString *)path parameters:(NSDictionary *)parameters completion:(A1APICompletion)completion {
    if (!NSThread.isMainThread) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self sendPath:path parameters:parameters completion:completion];
        });
        return;
    }

    NSString *origin = YZEApiUrl;
    NSURLComponents *base = [NSURLComponents componentsWithString:origin ?: @""];
    BOOL https = [base.scheme.lowercaseString isEqualToString:@"https"];
    BOOL local = [base.scheme.lowercaseString isEqualToString:@"http"] &&
                 [base.host.lowercaseString isEqualToString:@"a1api.localhost"] &&
                 [YZEJPushEnvironment isEqualToString:@"dev"];
    if (!base.host.length || (!https && !local) || base.user || base.password || base.query || base.fragment ||
        (![base.path isEqualToString:@"/"] && base.path.length != 0)) {
        completion(nil, A1TransportError(1, @"API 地址无效"));
        return;
    }
    parameters = A1RequestParameters(parameters);
    if ([path isEqualToString:A1ConfigPath]) {
        [self fetchConfig:parameters origin:origin completion:completion];
        return;
    }

    BOOL needsProof = A1RequiresLoginProof(path);
    NSString *keyId = needsProof ? nil : [QYCLA_UserDefaults qyFunc_getUserModel].key_id;
    [self sendBusinessPath:path parameters:parameters origin:origin keyId:keyId
                needsProof:needsProof retry:YES completion:completion];
}

- (void)sendBusinessPath:(NSString *)path parameters:(NSDictionary *)parameters origin:(NSString *)origin
                   keyId:(NSString *)keyId needsProof:(BOOL)needsProof retry:(BOOL)retry
              completion:(A1APICompletion)completion {
    A1APIClientCrypto *crypto = [A1APIClientCrypto sharedInstance];
    if (![crypto hasCurrentRequestKey] || ![self.requestKeyOrigin isEqualToString:origin]) {
        [self fetchConfig:A1RequestParameters([QYCLA_YZEGlobalTool qyFunc_getPublicParameters]) origin:origin
               completion:^(NSDictionary *response, NSError *error) {
            if (error || [response[@"c"] integerValue] != 0) {
                completion(response, error);
                return;
            }
            [self sendBusinessPath:path parameters:parameters origin:origin keyId:keyId
                        needsProof:needsProof retry:retry completion:completion];
        }];
        return;
    }

    NSUInteger generation = self.generation;
    NSString *requestKeyId = crypto.requestKeyId;
    A1APIExchangeCompletion finished = ^(NSDictionary *json, NSInteger status, NSError *error) {
        NSString *activeKeyId = [QYCLA_UserDefaults qyFunc_getUserModel].key_id;
        if (generation != self.generation || (keyId.length && ![keyId isEqualToString:activeKeyId])) {
            completion(nil, [NSError errorWithDomain:NSURLErrorDomain code:NSURLErrorCancelled userInfo:nil]);
            return;
        }
        // This 409 is emitted before decrypting or dispatching the business request.
        if (retry && status == 409 && [json[@"code"] integerValue] == 409 &&
            [json[@"msg"] isEqual:@"请求密钥失效，请重新获取"]) {
            if ([requestKeyId isEqualToString:crypto.requestKeyId]) [crypto clearRequestKey];
            [self sendBusinessPath:path parameters:parameters origin:origin keyId:keyId
                        needsProof:needsProof retry:NO completion:completion];
            return;
        }
        completion(json ? A1LegacyResponse(json) : nil, error);
    };

    if (!needsProof) {
        [self exchangePath:path parameters:parameters origin:origin keyId:keyId
                 encrypted:YES completion:finished];
        return;
    }

    [self exchangePath:A1ChallengePath parameters:A1RequestParameters([QYCLA_YZEGlobalTool qyFunc_getPublicParameters])
                origin:origin keyId:nil encrypted:YES completion:^(NSDictionary *json, NSInteger status, NSError *error) {
        if (error || [json[@"code"] integerValue] != 200 || generation != self.generation) {
            finished(json, status, error);
            return;
        }
        NSString *challenge = json[@"data"][@"challenge"];
        NSString *devicePoint = [crypto devicePublicKey];
        NSString *host = [NSURLComponents componentsWithString:origin].host;
        NSString *signature = nil;
        if ([challenge isKindOfClass:[NSString class]] && challenge.length == 64 && devicePoint.length) {
            signature = [crypto loginSignatureForPath:path appFlag:parameters[@"public_app_flg"]
                                                 host:host challenge:challenge publicKey:devicePoint];
        }
        if (!signature) {
            finished(nil, 0, A1TransportError(2, @"无法生成设备登录证明"));
            return;
        }

        NSMutableDictionary *login = [parameters mutableCopy];
        login[@"device_public_key"] = devicePoint;
        login[@"login_challenge"] = challenge;
        login[@"login_signature"] = signature;
        [self exchangePath:path parameters:login origin:origin keyId:nil encrypted:YES completion:finished];
    }];
}

- (void)fetchConfig:(NSDictionary *)parameters origin:(NSString *)origin completion:(A1APICompletion)completion {
    if (self.configWaiters.count) {
        [self.configWaiters addObject:[completion copy]];
        return;
    }
    [self.configWaiters addObject:[completion copy]];
    NSUInteger generation = self.generation;
    [self exchangePath:A1ConfigPath parameters:parameters origin:origin keyId:nil
             encrypted:NO completion:^(NSDictionary *json, NSInteger status, NSError *error) {
        if (generation != self.generation) return;

        NSMutableDictionary *config = [json mutableCopy];
        if ([json[@"code"] integerValue] == 200) {
            NSMutableDictionary *data = [json[@"data"] mutableCopy];
            NSDictionary *key = data[@"request_encryption"];
            if ([key isKindOfClass:[NSDictionary class]] && [[A1APIClientCrypto sharedInstance] storeRequestKey:key]) {
                self.requestKeyOrigin = origin;
                [data removeObjectForKey:@"request_encryption"];
                config[@"data"] = data;
            } else {
                config = nil;
                error = A1TransportError(3, @"启动配置缺少有效请求密钥");
            }
        }
        NSArray<A1APICompletion> *waiters = [self.configWaiters copy];
        [self.configWaiters removeAllObjects];
        NSDictionary *response = config ? A1LegacyResponse(config) : nil;
        for (A1APICompletion waiter in waiters) waiter(response, error);
    }];
}

- (void)exchangePath:(NSString *)path parameters:(NSDictionary *)parameters origin:(NSString *)origin
               keyId:(NSString *)keyId encrypted:(BOOL)encrypted completion:(A1APIExchangeCompletion)completion {
    NSString *base = [origin hasSuffix:@"/"] ? origin : [origin stringByAppendingString:@"/"];
    NSURLComponents *parts = [NSURLComponents componentsWithString:[base stringByAppendingString:path]];
    if (!parts.URL || parts.query || parts.fragment) {
        completion(nil, 0, A1TransportError(1, @"API 请求路径无效"));
        return;
    }

    NSString *host = parts.host.lowercaseString;
    NSString *uri = parts.percentEncodedPath;
    A1APIClientCrypto *crypto = [A1APIClientCrypto sharedInstance];
    A1APIResponseKey *responseKey = [crypto newResponseKey];
    if (!responseKey) {
        completion(nil, 0, A1TransportError(2, @"无法生成响应解密密钥"));
        return;
    }

    NSError *error = nil;
    NSData *body;
    if (encrypted) {
        body = [crypto encryptBody:parameters method:@"POST" host:host uri:uri
                       responseKey:responseKey.encodedPublicKey error:&error];
    } else {
        body = [NSJSONSerialization dataWithJSONObject:parameters options:0 error:&error];
    }
    if (!body) {
        completion(nil, 0, error ?: A1TransportError(2, @"无法生成请求正文"));
        return;
    }

    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:parts.URL];
    request.HTTPMethod = @"POST";
    request.HTTPBody = body;
    request.timeoutInterval = 15;
    [request setValue:encrypted ? @"application/jose" : @"application/json" forHTTPHeaderField:@"Content-Type"];
    [request setValue:@"application/jose" forHTTPHeaderField:@"Accept"];
    [request setValue:responseKey.encodedPublicKey forHTTPHeaderField:@"X-Response-Key"];

    if (keyId.length) {
        NSString *timestamp = [NSString stringWithFormat:@"%lld", (long long)NSDate.date.timeIntervalSince1970];
        NSString *nonce = A1SessionNonce();
        NSString *signature = nonce ? [crypto sessionSignatureForBody:body appFlag:parameters[@"public_app_flg"]
                                                                 host:host uri:uri timestamp:timestamp nonce:nonce
                                                                keyId:keyId responseKey:responseKey.encodedPublicKey] : nil;
        if (!signature.length) {
            completion(nil, 0, A1TransportError(2, @"无法生成会话签名"));
            return;
        }
        [request setValue:keyId forHTTPHeaderField:@"X-Key-Id"];
        [request setValue:timestamp forHTTPHeaderField:@"X-Timestamp"];
        [request setValue:nonce forHTTPHeaderField:@"X-Nonce"];
        [request setValue:signature forHTTPHeaderField:@"X-Signature"];
    }

    NSURLSessionDataTask *task = [self.manager dataTaskWithRequest:request uploadProgress:nil downloadProgress:nil
        completionHandler:^(NSURLResponse *response, id object, NSError *networkError) {
            NSInteger status = [(NSHTTPURLResponse *)response statusCode];
            if (networkError) {
                completion(nil, status, networkError);
                return;
            }
            if (![response.MIMEType.lowercaseString isEqualToString:@"application/jose"]) {
                NSString *message = [NSString stringWithFormat:@"API 响应不是加密报文（HTTP %ld）", (long)status];
                completion(nil, status, A1TransportError(status, message));
                return;
            }

            NSError *parseError = nil;
            NSData *plaintext = [responseKey decryptCompactResponse:object error:&parseError];
            id parsed = plaintext ? [NSJSONSerialization JSONObjectWithData:plaintext options:0 error:&parseError] : nil;
            NSDictionary *json = [parsed isKindOfClass:[NSDictionary class]] ? parsed : nil;
            if (![json[@"code"] isKindOfClass:[NSNumber class]] || ![json[@"msg"] isKindOfClass:[NSString class]]
                || ![json[@"data"] isKindOfClass:[NSDictionary class]]
                || (status >= 300 && [json[@"code"] integerValue] == 200)) {
                completion(nil, status, parseError ?: A1TransportError(status, @"API 响应格式无效"));
                return;
            }
            completion(json, status, nil);
        }];
    [task resume];
}

- (void)cancelRequests {
    self.generation++;
    NSArray<A1APICompletion> *waiters = [self.configWaiters copy];
    [self.configWaiters removeAllObjects];
    for (NSURLSessionDataTask *task in self.manager.dataTasks) [task cancel];
    NSError *cancelled = [NSError errorWithDomain:NSURLErrorDomain code:NSURLErrorCancelled userInfo:nil];
    for (A1APICompletion waiter in waiters) waiter(nil, cancelled);
}

@end
