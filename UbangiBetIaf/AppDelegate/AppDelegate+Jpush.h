
#import "AppDelegate.h"
#ifdef NSFoundationVersionNumber_iOS_9_x_Max
#import <UserNotifications/UserNotifications.h>
#endif
#import <AdSupport/AdSupport.h>
NS_ASSUME_NONNULL_BEGIN

@interface AppDelegate (Jpush)

- (void)qyFunc_initJPusApplication:(UIApplication *)application andLaunchOptions:(NSDictionary *)launchOptions;


- (void)qyFunc_setLocalPush:(NSDictionary *)data messageType:(NSString *)messageType;

- (void)qyFunc_customerServiceLocalPush;

- (void)qyFunc_cancelNotification;


- (void)getIos14down:(void (^)(NSDictionary * data,NSString *flg))handler ;
@end

NS_ASSUME_NONNULL_END
