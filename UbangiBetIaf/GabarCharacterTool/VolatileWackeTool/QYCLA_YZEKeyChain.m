
#import "QYCLA_YZEKeyChain.h"

@implementation QYCLA_YZEKeyChain

+ (NSMutableDictionary *)getKeychainQuery:(NSString *)qyParm_service {
    
    return [NSMutableDictionary dictionaryWithObjectsAndKeys:
            
            (id)kSecClassGenericPassword,(id)kSecClass,
            
            qyParm_service, (id)kSecAttrService,
            
            qyParm_service, (id)kSecAttrAccount,
            
            (id)kSecAttrAccessibleAfterFirstUnlock,(id)kSecAttrAccessible,
            
            nil];
    
}


+ (void)qyParm_storeWithIdentifier:(NSString *)identifier data:(id)data {
    
    NSMutableDictionary *keychainQuery = [self getKeychainQuery:identifier];
    
    
    SecItemDelete((CFDictionaryRef)keychainQuery);
    
    
    [keychainQuery setObject:[NSKeyedArchiver archivedDataWithRootObject:data] forKey:(id)kSecValueData];
    
    
    SecItemAdd((CFDictionaryRef)keychainQuery, NULL);
}

+ (id)qyParm_loadWithIdentifier:(NSString *)identifier {
    
    id ret = nil;
    
    NSMutableDictionary *keychainQuery = [self getKeychainQuery:identifier];
    
    
    
    [keychainQuery setObject:(id)kCFBooleanTrue forKey:(id)kSecReturnData];
    
    [keychainQuery setObject:(id)kSecMatchLimitOne forKey:(id)kSecMatchLimit];
    
    CFDataRef keyData = NULL;
    
    if (SecItemCopyMatching((CFDictionaryRef)keychainQuery, (CFTypeRef *)&keyData) == noErr) {
        
        @try {
            
            ret = [NSKeyedUnarchiver unarchiveObjectWithData:(__bridge NSData *)keyData];
            
        } @catch (NSException *e) {
            
            kLog(@"Unarchive of %@ failed: %@", identifier, e);
            
        } @finally {
            
        }
        
    }
    
    if (keyData)
        
        CFRelease(keyData);
    
    return ret;
}

+ (void)qyParm_deleteKeyDataWithIdentifier:(NSString *)identifier {
   
    NSMutableDictionary *keychainQuery = [self getKeychainQuery:identifier];
    
    SecItemDelete((CFDictionaryRef)keychainQuery);
}


@end
