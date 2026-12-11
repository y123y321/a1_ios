#import "A1APIClientCrypto.h"

#import <CommonCrypto/CommonDigest.h>
#import "qyta-Swift.h"

static NSString * const A1APIErrorDomain = @"com.a1.api.crypto";

static NSString *A1APIBase64URLEncode(NSData *data) {
    NSString *encoded = [data base64EncodedStringWithOptions:0];
    encoded = [[encoded stringByReplacingOccurrencesOfString:@"+" withString:@"-"]
               stringByReplacingOccurrencesOfString:@"/" withString:@"_"];
    return [encoded stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@"="]];
}

static NSData *A1APIBase64URLDecode(NSString *value) {
    if (![value isKindOfClass:[NSString class]]) return nil;
    NSString *base64 = [[value stringByReplacingOccurrencesOfString:@"-" withString:@"+"]
                        stringByReplacingOccurrencesOfString:@"_" withString:@"/"];
    NSUInteger remainder = base64.length % 4;
    if (remainder > 0) {
        base64 = [base64 stringByPaddingToLength:base64.length + 4 - remainder withString:@"=" startingAtIndex:0];
    }
    NSData *decoded = [[NSData alloc] initWithBase64EncodedString:base64 options:0];
    return [A1APIBase64URLEncode(decoded) isEqualToString:value] ? decoded : nil;
}

static NSData *A1APISHA256(NSData *data) {
    uint8_t digest[CC_SHA256_DIGEST_LENGTH];
    CC_SHA256(data.bytes, (CC_LONG)data.length, digest);
    return [NSData dataWithBytes:digest length:sizeof(digest)];
}

static void A1APIAppendUInt32(NSMutableData *data, uint32_t value) {
    uint32_t bigEndian = CFSwapInt32HostToBig(value);
    [data appendBytes:&bigEndian length:sizeof(bigEndian)];
}

static NSError *A1APICryptoError(NSString *message) {
    return [NSError errorWithDomain:A1APIErrorDomain code:1 userInfo:@{NSLocalizedDescriptionKey:message}];
}

@interface A1APIResponseKey ()

@property (nonatomic, copy, readwrite) NSString *encodedPublicKey;
@property (nonatomic, assign) SecKeyRef privateKey;

@end

@implementation A1APIResponseKey

- (void)dealloc {
    if (_privateKey != NULL) {
        CFRelease(_privateKey);
    }
}

- (NSData *)decryptCompactResponse:(NSData *)response error:(NSError **)error {
    NSString *compact = response.length ? [[NSString alloc] initWithData:response encoding:NSUTF8StringEncoding] : nil;
    NSArray<NSString *> *parts = [compact componentsSeparatedByString:@"."];
    if (parts.count != 5 || [parts[1] length] != 0) {
        if (error) *error = A1APICryptoError(@"响应 JWE 格式无效");
        return nil;
    }

    NSData *protectedData = A1APIBase64URLDecode(parts[0]);
    id parsedHeader = protectedData ? [NSJSONSerialization JSONObjectWithData:protectedData options:0 error:NULL] : nil;
    NSDictionary *header = [parsedHeader isKindOfClass:[NSDictionary class]] ? parsedHeader : nil;
    NSDictionary *epk = [header[@"epk"] isKindOfClass:[NSDictionary class]] ? header[@"epk"] : nil;
    if (![header[@"alg"] isEqual:@"ECDH-ES"] || ![header[@"enc"] isEqual:@"A256GCM"]
        || ![epk[@"kty"] isEqual:@"EC"] || ![epk[@"crv"] isEqual:@"P-256"]
        || self.privateKey == NULL) {
        if (error) *error = A1APICryptoError(@"响应密钥参数无效");
        return nil;
    }

    NSData *x = A1APIBase64URLDecode(epk[@"x"]);
    NSData *y = A1APIBase64URLDecode(epk[@"y"]);
    NSData *clientPoint = A1APIBase64URLDecode(self.encodedPublicKey);
    NSData *expectedApv = clientPoint ? A1APISHA256(clientPoint) : nil;
    NSData *apv = A1APIBase64URLDecode(header[@"apv"]);
    if (x.length != 32 || y.length != 32 || clientPoint.length != 65 || ![apv isEqualToData:expectedApv]) {
        if (error) *error = A1APICryptoError(@"响应公钥或指纹无效");
        return nil;
    }

    NSMutableData *serverPoint = [NSMutableData dataWithCapacity:65];
    uint8_t pointType = 0x04;
    [serverPoint appendBytes:&pointType length:1];
    [serverPoint appendData:x];
    [serverPoint appendData:y];
    NSDictionary *peerAttributes = @{
        (__bridge id)kSecAttrKeyType:(__bridge id)kSecAttrKeyTypeECSECPrimeRandom,
        (__bridge id)kSecAttrKeyClass:(__bridge id)kSecAttrKeyClassPublic,
        (__bridge id)kSecAttrKeySizeInBits:@256
    };
    CFErrorRef keyError = NULL;
    SecKeyRef peerKey = SecKeyCreateWithData((__bridge CFDataRef)serverPoint, (__bridge CFDictionaryRef)peerAttributes, &keyError);
    if (peerKey == NULL) {
        if (keyError) CFRelease(keyError);
        if (error) *error = A1APICryptoError(@"无法读取响应公钥");
        return nil;
    }

    CFErrorRef exchangeError = NULL;
    CFDataRef secretData = SecKeyCopyKeyExchangeResult(self.privateKey, kSecKeyAlgorithmECDHKeyExchangeStandard,
                                                        peerKey, (__bridge CFDictionaryRef)@{}, &exchangeError);
    CFRelease(peerKey);
    if (exchangeError) CFRelease(exchangeError);
    if (secretData == NULL || CFDataGetLength(secretData) != 32) {
        if (secretData) CFRelease(secretData);
        if (error) *error = A1APICryptoError(@"响应密钥协商失败");
        return nil;
    }

    NSMutableData *kdfInput = [NSMutableData data];
    A1APIAppendUInt32(kdfInput, 1);
    [kdfInput appendData:(__bridge NSData *)secretData];
    NSData *algorithm = [@"A256GCM" dataUsingEncoding:NSASCIIStringEncoding];
    A1APIAppendUInt32(kdfInput, (uint32_t)algorithm.length);
    [kdfInput appendData:algorithm];
    A1APIAppendUInt32(kdfInput, 0);
    A1APIAppendUInt32(kdfInput, (uint32_t)apv.length);
    [kdfInput appendData:apv];
    A1APIAppendUInt32(kdfInput, 256);
    NSData *contentKey = A1APISHA256(kdfInput);
    CFRelease(secretData);

    NSData *iv = A1APIBase64URLDecode(parts[2]);
    NSData *cipherText = A1APIBase64URLDecode(parts[3]);
    NSData *tag = A1APIBase64URLDecode(parts[4]);
    NSData *aad = [parts[0] dataUsingEncoding:NSASCIIStringEncoding];
    if (iv.length != 12 || tag.length != 16 || !cipherText.length || !aad) {
        if (error) *error = A1APICryptoError(@"响应 JWE 格式无效");
        return nil;
    }
    NSData *plaintext = [A1AESGCM open:cipherText key:contentKey iv:iv aad:aad tag:tag];
    if (plaintext == nil && error) *error = A1APICryptoError(@"响应认证失败");
    return plaintext;
}

@end

@interface A1APIClientCrypto ()

@property (nonatomic, strong) NSString *keyIdentifier;
@property (nonatomic, strong) NSData *symmetricKey;
@property (nonatomic, assign) NSTimeInterval keyExpiresAt;
@property (nonatomic, assign) SecKeyRef signingPrivateKey;

@end

@implementation A1APIClientCrypto

+ (instancetype)sharedInstance {
    static A1APIClientCrypto *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[A1APIClientCrypto alloc] init];
    });
    return instance;
}

- (void)dealloc {
    if (_signingPrivateKey != NULL) {
        CFRelease(_signingPrivateKey);
    }
}

- (A1APIResponseKey *)newResponseKey {
    NSDictionary *privateAttributes = @{
        (__bridge id)kSecAttrIsPermanent:@NO,
        (__bridge id)kSecAttrCanSign:@YES,
        (__bridge id)kSecAttrCanDerive:@YES
    };
    NSDictionary *attributes = @{
        (__bridge id)kSecAttrKeyType:(__bridge id)kSecAttrKeyTypeECSECPrimeRandom,
        (__bridge id)kSecAttrKeySizeInBits:@256,
        (__bridge id)kSecPrivateKeyAttrs:privateAttributes
    };
    CFErrorRef error = NULL;
    SecKeyRef privateKey = SecKeyCreateRandomKey((__bridge CFDictionaryRef)attributes, &error);
    if (error) CFRelease(error);
    if (privateKey == NULL) return nil;

    SecKeyRef publicKey = SecKeyCopyPublicKey(privateKey);
    if (!publicKey) {
        CFRelease(privateKey);
        return nil;
    }
    CFErrorRef exportError = NULL;
    CFDataRef point = SecKeyCopyExternalRepresentation(publicKey, &exportError);
    CFRelease(publicKey);
    if (exportError) CFRelease(exportError);
    if (point == NULL || CFDataGetLength(point) != 65) {
        if (point) CFRelease(point);
        CFRelease(privateKey);
        return nil;
    }

    A1APIResponseKey *context = [[A1APIResponseKey alloc] init];
    context.privateKey = privateKey;
    context.encodedPublicKey = A1APIBase64URLEncode((__bridge NSData *)point);
    CFRelease(point);
    return context;
}

- (BOOL)storeRequestKey:(NSDictionary *)requestKey {
    NSString *kid = requestKey[@"kid"];
    NSString *encodedKey = requestKey[@"symmetric_key"];
    NSNumber *expiresAt = requestKey[@"expires_at"];
    NSData *key = [encodedKey isKindOfClass:[NSString class]] ? A1APIBase64URLDecode(encodedKey) : nil;
    if (![kid isKindOfClass:[NSString class]] || kid.length != 32
        || [kid rangeOfCharacterFromSet:[[NSCharacterSet characterSetWithCharactersInString:@"0123456789abcdef"] invertedSet]].location != NSNotFound
        || key.length != 32
        || ![expiresAt isKindOfClass:[NSNumber class]] || expiresAt.doubleValue <= NSDate.date.timeIntervalSince1970) {
        return NO;
    }
    self.keyIdentifier = kid;
    self.symmetricKey = key;
    self.keyExpiresAt = expiresAt.doubleValue;
    return YES;
}

- (NSString *)requestKeyId {
    return self.keyIdentifier;
}

- (BOOL)hasCurrentRequestKey {
    return self.keyIdentifier.length == 32 && self.symmetricKey.length == 32
        && self.keyExpiresAt > NSDate.date.timeIntervalSince1970;
}

- (NSData *)encryptBody:(NSDictionary *)body method:(NSString *)method host:(NSString *)host uri:(NSString *)uri
            responseKey:(NSString *)responseKey error:(NSError **)error {
    if (![self hasCurrentRequestKey]) {
        if (error) *error = A1APICryptoError(@"请求加密密钥已失效");
        return nil;
    }
    NSData *requestNonce = [self randomDataOfLength:16];
    if (requestNonce.length != 16) {
        if (error) *error = A1APICryptoError(@"无法生成加密随机数");
        return nil;
    }
    NSDictionary *envelope = @{
        @"method":method,
        @"host":host.lowercaseString,
        @"uri":uri,
        @"timestamp":@((NSInteger)NSDate.date.timeIntervalSince1970),
        @"nonce":A1APIBase64URLEncode(requestNonce),
        @"response_key":responseKey,
        @"body":body ?: @{}
    };
    NSData *plainText = [NSJSONSerialization dataWithJSONObject:envelope options:0 error:error];
    if (!plainText) return nil;
    NSDictionary *protectedHeader = @{@"alg":@"dir", @"enc":@"A256GCM", @"kid":self.keyIdentifier};
    NSData *headerData = [NSJSONSerialization dataWithJSONObject:protectedHeader options:0 error:error];
    if (!headerData) return nil;
    NSString *protected = A1APIBase64URLEncode(headerData);
    NSData *aad = [protected dataUsingEncoding:NSASCIIStringEncoding];
    NSData *iv = [self randomDataOfLength:12];
    if (iv.length != 12) {
        if (error) *error = A1APICryptoError(@"无法生成随机加密参数");
        return nil;
    }
    NSArray<NSData *> *sealed = [A1AESGCM seal:plainText key:self.symmetricKey iv:iv aad:aad];
    if (sealed.count != 2) {
        if (error) *error = A1APICryptoError(@"请求加密失败");
        return nil;
    }
    NSData *cipherText = sealed[0];
    NSData *tag = sealed[1];

    NSString *compact = [NSString stringWithFormat:@"%@..%@.%@.%@", protected, A1APIBase64URLEncode(iv),
                         A1APIBase64URLEncode(cipherText), A1APIBase64URLEncode(tag)];
    if (compact.length > 1048576) {
        if (error) *error = A1APICryptoError(@"加密请求超过允许大小");
        return nil;
    }
    return [compact dataUsingEncoding:NSASCIIStringEncoding];
}

- (NSString *)devicePublicKey {
    SecKeyRef privateKey = [self signingPrivateKeyRef];
    if (privateKey == NULL) return nil;
    SecKeyRef publicKey = SecKeyCopyPublicKey(privateKey);
    if (!publicKey) return nil;
    CFErrorRef error = NULL;
    CFDataRef point = SecKeyCopyExternalRepresentation(publicKey, &error);
    CFRelease(publicKey);
    if (error) CFRelease(error);
    if (point == NULL || CFDataGetLength(point) != 65) {
        if (point) CFRelease(point);
        return nil;
    }
    NSString *encoded = A1APIBase64URLEncode((__bridge NSData *)point);
    CFRelease(point);
    return encoded;
}

- (NSString *)loginSignatureForPath:(NSString *)path appFlag:(NSString *)appFlag host:(NSString *)host
                          challenge:(NSString *)challenge publicKey:(NSString *)publicKey {
    if (!host.length || !appFlag.length || !publicKey.length) return nil;
    NSString *requestURI = [path hasPrefix:@"/"] ? path : [@"/" stringByAppendingString:path];
    NSString *payload = [@[ [NSString stringWithFormat:@"POST %@", requestURI], appFlag, host.lowercaseString,
                            challenge, publicKey ] componentsJoinedByString:@"\n"];
    return [self signText:payload];
}

- (NSString *)sessionSignatureForBody:(NSData *)body appFlag:(NSString *)appFlag host:(NSString *)host uri:(NSString *)uri
                            timestamp:(NSString *)timestamp nonce:(NSString *)nonce keyId:(NSString *)keyId
                         responseKey:(NSString *)responseKey {
    if (!appFlag.length || !host.length) return nil;
    NSData *digest = A1APISHA256(body);
    const uint8_t *bytes = digest.bytes;
    NSMutableString *hash = [NSMutableString stringWithCapacity:digest.length * 2];
    for (NSUInteger index = 0; index < digest.length; index++) {
        [hash appendFormat:@"%02x", bytes[index]];
    }
    NSMutableArray *parts = [NSMutableArray arrayWithArray:@[appFlag, @"POST", host.lowercaseString, uri,
                                                              hash, timestamp, nonce, keyId]];
    if (responseKey.length > 0) [parts addObject:responseKey];
    return [self signText:[parts componentsJoinedByString:@"\n"]];
}

- (void)clearRequestKey {
    self.keyIdentifier = nil;
    self.symmetricKey = nil;
    self.keyExpiresAt = 0;
}

- (SecKeyRef)signingPrivateKeyRef {
    if (self.signingPrivateKey != NULL) return self.signingPrivateKey;
    NSString *tagString = [NSString stringWithFormat:@"%@.device-p256", NSBundle.mainBundle.bundleIdentifier ?: @"a1.ios"];
    NSData *tag = [tagString dataUsingEncoding:NSUTF8StringEncoding];
    NSDictionary *query = @{
        (__bridge id)kSecClass:(__bridge id)kSecClassKey,
        (__bridge id)kSecAttrApplicationTag:tag,
        (__bridge id)kSecAttrKeyType:(__bridge id)kSecAttrKeyTypeECSECPrimeRandom,
        (__bridge id)kSecAttrKeyClass:(__bridge id)kSecAttrKeyClassPrivate,
        (__bridge id)kSecReturnRef:@YES
    };
    CFTypeRef result = NULL;
    OSStatus status = SecItemCopyMatching((__bridge CFDictionaryRef)query, &result);
    if (status == errSecSuccess) {
        self.signingPrivateKey = (SecKeyRef)result;
        return self.signingPrivateKey;
    }

    if (status != errSecItemNotFound) return NULL;

    NSDictionary *privateAttributes = @{
        (__bridge id)kSecAttrIsPermanent:@YES,
        (__bridge id)kSecAttrApplicationTag:tag,
        (__bridge id)kSecAttrAccessible:(__bridge id)kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly,
        (__bridge id)kSecAttrCanSign:@YES,
        (__bridge id)kSecAttrCanDerive:@YES
    };
    NSDictionary *attributes = @{
        (__bridge id)kSecAttrKeyType:(__bridge id)kSecAttrKeyTypeECSECPrimeRandom,
        (__bridge id)kSecAttrKeySizeInBits:@256,
        (__bridge id)kSecPrivateKeyAttrs:privateAttributes
    };
    CFErrorRef error = NULL;
    self.signingPrivateKey = SecKeyCreateRandomKey((__bridge CFDictionaryRef)attributes, &error);
    if (error) CFRelease(error);
    return self.signingPrivateKey;
}

- (NSString *)signText:(NSString *)text {
    SecKeyRef privateKey = [self signingPrivateKeyRef];
    if (privateKey == NULL) return nil;
    NSData *data = [text dataUsingEncoding:NSUTF8StringEncoding];
    CFErrorRef error = NULL;
    CFDataRef signature = SecKeyCreateSignature(privateKey, kSecKeyAlgorithmECDSASignatureMessageX962SHA256,
                                                 (__bridge CFDataRef)data, &error);
    if (error) CFRelease(error);
    if (signature == NULL) return nil;
    NSString *encoded = A1APIBase64URLEncode((__bridge NSData *)signature);
    CFRelease(signature);
    return encoded;
}

- (NSData *)randomDataOfLength:(NSUInteger)length {
    NSMutableData *data = [NSMutableData dataWithLength:length];
    if (SecRandomCopyBytes(kSecRandomDefault, length, data.mutableBytes) != errSecSuccess) return nil;
    return data;
}

@end
