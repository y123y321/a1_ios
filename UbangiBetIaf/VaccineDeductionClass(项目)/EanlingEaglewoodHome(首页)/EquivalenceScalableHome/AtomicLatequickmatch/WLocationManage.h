
#import <Foundation/Foundation.h>
typedef void(^MoLocationSuccess) (double lat, double lng);
typedef void(^MoLocationFailed) (NSError *error);

NS_ASSUME_NONNULL_BEGIN

@interface WLocationManage : NSObject
+ (WLocationManage *) sharedGpsManager;

+ (void) getMoLocationWithSuccess:(MoLocationSuccess)success Failure:(MoLocationFailed)failure;

+ (void) stop;


+ (NSArray *)latitudeStr:(NSString*)Latitude LongitudeStr:(NSString*)Longitude ;

@end

NS_ASSUME_NONNULL_END
