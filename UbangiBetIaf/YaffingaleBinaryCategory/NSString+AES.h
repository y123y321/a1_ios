
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSString (AES)


- (NSString*)qyFunc_encryptWithAESByKey:(NSString *)key iv:(NSString *)iv ;


- (NSString*)qyFunc_encryptWithAES;

- (NSString*)qyFunc_encryptWithAES2;



- (NSString*)qyFunc_decryptWithAES;
@end

NS_ASSUME_NONNULL_END
