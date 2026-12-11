
#import <Foundation/Foundation.h>

@interface QYCLA_HmTool : NSObject

+ (NSString *)getIPAddress:(BOOL)preferIPv4;

+ (BOOL)isValidatIP:(NSString *)qyParm_ipAddress;

+ (NSDictionary *)getIPAddresses;

@end
