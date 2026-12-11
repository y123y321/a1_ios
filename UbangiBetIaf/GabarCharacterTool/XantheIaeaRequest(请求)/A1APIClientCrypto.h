#import <Foundation/Foundation.h>
#import <Security/Security.h>

NS_ASSUME_NONNULL_BEGIN

@interface A1APIResponseKey : NSObject

@property (nonatomic, copy, readonly) NSString *encodedPublicKey;

- (nullable NSData *)decryptCompactResponse:(NSData *)response error:(NSError **)error;

@end

@interface A1APIClientCrypto : NSObject

+ (instancetype)sharedInstance;

- (nullable A1APIResponseKey *)newResponseKey;
- (BOOL)storeRequestKey:(NSDictionary *)requestKey;
- (BOOL)hasCurrentRequestKey;
@property (nonatomic, copy, readonly, nullable) NSString *requestKeyId;
- (nullable NSData *)encryptBody:(NSDictionary *)body
                          method:(NSString *)method
                            host:(NSString *)host
                             uri:(NSString *)uri
                     responseKey:(NSString *)responseKey
                           error:(NSError **)error;
- (nullable NSString *)devicePublicKey;
- (nullable NSString *)loginSignatureForPath:(NSString *)path
                                  appFlag:(NSString *)appFlag
                                     host:(NSString *)host
                                challenge:(NSString *)challenge
                               publicKey:(NSString *)publicKey;
- (nullable NSString *)sessionSignatureForBody:(NSData *)body
                                        appFlag:(NSString *)appFlag
                                           host:(NSString *)host
                                            uri:(NSString *)uri
                                      timestamp:(NSString *)timestamp
                                          nonce:(NSString *)nonce
                                         keyId:(NSString *)keyId
                                   responseKey:(NSString *)responseKey;
- (void)clearRequestKey;

@end

NS_ASSUME_NONNULL_END
