
#import "AppDelegate+Root.h"
#import "QYCLA_LoginController.h"
#import "QYCLA_NavigationController.h"
#import "QYCLA_TabBarController.h"
#import "QYCLA_SelectSexVC.h"

@implementation AppDelegate (Root)


- (void)qyFunc_initRootController {
    self.window.backgroundColor = [UIColor whiteColor];
    [self.window makeKeyAndVisible];
    [self qyFunc_autoSelectRoot];
}

- (void)qyFunc_autoSelectRoot {
    [self qyFunc_autoSelectRootWithLoginTips:@"" animated:YES];
}
- (void)qyFunc_autoSelectRootWithAnimated:(BOOL)animated {
    
    [self qyFunc_autoSelectRootWithLoginTips:@"" animated:animated];
}

- (void)qyFunc_autoSelectRootWithLoginTips:(NSString *)loginTips animated:(BOOL)animated {
   
    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];

    
    if (qyParm_userModel!= nil && qyParm_userModel.user_id.isNotBlank && qyParm_userModel.access_token.isNotBlank) {

        if (qyParm_userModel.gender_type == YZEUserGenderUnset) {

            QYCLA_SelectSexVC *gender = [[QYCLA_SelectSexVC alloc] init];
            QYCLA_NavigationController *navi = [QYCLA_NavigationController rootVC:gender];

            [self qyFunc_rootControllerTransitionWithRootController:navi animated:animated];

        } else {

            QYCLA_TabBarController *tabbar = [[QYCLA_TabBarController alloc] init];


            [self qyFunc_rootControllerTransitionWithRootController:tabbar animated:animated];
        }

    } else {
        UIViewController * vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        if ([vc isKindOfClass:[QYCLA_LoginController class]] ){
            return;
        }
        QYCLA_LoginController *login = [[QYCLA_LoginController alloc] init];
        QYCLA_NavigationController *navi = [QYCLA_NavigationController rootVC:login];
        [self qyFunc_rootControllerTransitionWithRootController:navi animated:animated];
    }

    
}






- (void)qyFunc_rootControllerTransitionWithRootController:(UIViewController *)rootController animated:(BOOL)animated {
    [self qyFunc_rootControllerTransitionWithRootController:rootController qyParm_animationType:kCATransitionFade animationSubtype:kCATransitionFromLeft animationDuration:0.5f animated:animated];
}




- (void)qyFunc_rootControllerTransitionWithRootController:(UIViewController *)rootController qyParm_animationType:(NSString *)qyParm_animationType animationSubtype:(NSString *)animationSubtype animationDuration:(CFTimeInterval)animationDuration animated:(BOOL)animated{
    
    UIWindow *keywindow = [UIApplication sharedApplication].keyWindow;
    
    if (animated == YES) {
   
        CATransition *animation = [CATransition animation];
        animation.duration = animationDuration;
        animation.type = qyParm_animationType;
        animation.subtype = animationSubtype;
        
        [keywindow.layer addAnimation:animation forKey:nil];
    }
    
    keywindow.rootViewController = rootController;
}

@end
