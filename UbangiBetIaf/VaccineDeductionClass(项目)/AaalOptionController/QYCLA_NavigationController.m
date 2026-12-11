
#import "QYCLA_NavigationController.h"
#import "UIBarButtonItem+Global.h"
#import "UIViewController+Extension.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_RankBaseController.h"
#import "HWPanModal.h"

@interface QYCLA_NavigationController ()<HWPanModalPresentable>

@end

@implementation QYCLA_NavigationController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
}

- (void)pushViewController:(UIViewController *)viewController animated:(BOOL)animated
{
    if (self.viewControllers.count) { 
        

        viewController.hidesBottomBarWhenPushed = YES;
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCONavigationPushNotification object:nil];
        
    }

    [super pushViewController:viewController animated:animated];
    kLog(@"push---%@--%@", self.viewControllers,viewController);
}

- (UIViewController *)popViewControllerAnimated:(BOOL)animated {
    
    kLog(@"pop前-----%@", self.viewControllers);
    
    UIViewController *vc = [super popViewControllerAnimated:animated];
    
    kLog(@"pop后-----%@", self.viewControllers);
    
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCONavigationPopNotification object:nil];
    
    return vc;
}

- (void)back
{
    [self popViewControllerAnimated:YES];
    
}

- (void)dealloc {
    kLog(@"----%@释放了", self);
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self removeObserverBlocks];
}




- (PanModalHeight)longFormHeight {
    if (self.viewControllers.count > 0) {
        UIViewController *vc = self.viewControllers[0];
        if ([vc respondsToSelector:@selector(qyFunc_getHeight)]) {
            CGFloat str = [vc qyFunc_getHeight];
            return PanModalHeightMake(PanModalHeightTypeContent, str);
        }
    }
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(420)+kSafeAreaBottomHeight);
}

- (BOOL)shouldAnimatePresentingVC {
    return YES;
}

- (BOOL)showDragIndicator {
    return NO;
}

- (CGFloat)cornerRadius{
    return kScaleWidth(16);
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer{
    CGPoint loc = [panGestureRecognizer locationInView:self.topViewController.view];
    return !CGRectContainsPoint(self.topViewController.view.frame, loc);
}

- (CGFloat)springDamping {
    return 1;
}

@end
