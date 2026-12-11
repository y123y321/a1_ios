
#import "NSString+AES.h"

#import <CommonCrypto/CommonDigest.h>
#import <CommonCrypto/CommonCryptor.h>
#import <GTMBase64.h>



@implementation NSString (AES)
- (NSString*)qyFunc_encryptWithAES {
    
    return [self qyFunc_encryptWithAESByKey:PSW_AES_KEY iv:AES_IV_PARAMETER];
}


- (NSString*)qyFunc_encryptWithAES2 {
    
    return [self qyFunc_encryptWithAESByKey:kHMD("12e2a553b9f5c3bb") iv:kHMD("a9144c9a0f920867")];
}


- (NSString*)qyFunc_encryptWithAESByKey:(NSString *)key iv:(NSString *)iv {
    
    NSData *data = [self dataUsingEncoding:NSUTF8StringEncoding];
    NSData *AESData = [self AES128operation:kCCEncrypt
                                       data:data
                                        key:key
                                         iv:iv];
    NSString *baseStr_GTM = [self encodeBase64Data:AESData];
    
    kLog(@"*****************\nGTMBase:%@\n*****************", baseStr_GTM);
    
    return baseStr_GTM;
}


- (NSString*)qyFunc_decryptWithAES {
    
    NSData *data = [self dataUsingEncoding:NSUTF8StringEncoding];
    NSData *baseData_GTM = [self decodeBase64Data:data];
    NSData *baseData = [[NSData alloc]initWithBase64EncodedString:self options:0];
    
    NSData *AESData_GTM = [self AES128operation:kCCDecrypt
                                           data:baseData_GTM
                                            key:PSW_AES_KEY
                                             iv:AES_IV_PARAMETER];
    NSData *AESData = [self AES128operation:kCCDecrypt
                                       data:baseData
                                        key:PSW_AES_KEY
                                         iv:AES_IV_PARAMETER];
    
    NSString *decStr = [[NSString alloc] initWithData:AESData encoding:NSUTF8StringEncoding];
    
    
    return decStr;
}




- (NSData *)AES128operation:(CCOperation)operation data:(NSData *)data key:(NSString *)key iv:(NSString *)iv {
    char qyParm_keyPtr[kCCKeySizeAES128 + 1];
    bzero(qyParm_keyPtr, sizeof(qyParm_keyPtr));
    [key getCString:qyParm_keyPtr maxLength:sizeof(qyParm_keyPtr) encoding:NSUTF8StringEncoding];
    
    char qyParm_ivPtr[kCCBlockSizeAES128 + 1];
    bzero(qyParm_ivPtr, sizeof(qyParm_ivPtr));
    [iv getCString:qyParm_ivPtr maxLength:sizeof(qyParm_ivPtr) encoding:NSUTF8StringEncoding];
    
    size_t bufferSize = [data length] + kCCBlockSizeAES128;
    void *qyParm_buffer = malloc(bufferSize);
    size_t numBytesEncrypted = 0;
    
    CCCryptorStatus cryptorStatus = CCCrypt(operation, kCCAlgorithmAES128, kCCOptionPKCS7Padding,
                                            qyParm_keyPtr, kCCKeySizeAES128,
                                            qyParm_ivPtr,
                                            [data bytes], [data length],
                                            qyParm_buffer, bufferSize,
                                            &numBytesEncrypted);
    
    if(cryptorStatus == kCCSuccess) {
        kLog(@"Success");
        return [NSData dataWithBytesNoCopy:qyParm_buffer length:numBytesEncrypted];
        
    } else {
        kLog(@"Error");
    }
    
    free(qyParm_buffer);
    return nil;
}




- (NSString*)encodeBase64Data:(NSData *)data {
    data = [GTMBase64 encodeData:data];
    NSString *base64String = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    return base64String;
}




- (NSData*)decodeBase64Data:(NSData *)data {
    data = [GTMBase64 decodeData:data];
    return data;
}

@end
