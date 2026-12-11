
#import "AppDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface AppDelegate (Root)

- (void)qyFunc_initRootController;
- (void)qyFunc_autoSelectRoot;
- (void)qyFunc_autoSelectRootWithAnimated:(BOOL)animated;
- (void)qyFunc_autoSelectRootWithLoginTips:(NSString *)loginTips animated:(BOOL)animated;


- (void)qyFunc_rootControllerTransitionWithRootController:(UIViewController *)rootController animated:(BOOL)animated ;
@end

NS_ASSUME_NONNULL_END
