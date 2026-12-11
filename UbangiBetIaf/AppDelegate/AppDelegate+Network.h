
#import "AppDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface AppDelegate (Network)


- (void)qyFunc_checkNetworkStatus;

- (void)qyFunc_registerHeart;
- (void)startAllHeart ;
- (void)endAllHeart;




- (void)settingSurroundings:(void (^)(void))handler;
- (void)getBaseUrl ;

@end

NS_ASSUME_NONNULL_END
