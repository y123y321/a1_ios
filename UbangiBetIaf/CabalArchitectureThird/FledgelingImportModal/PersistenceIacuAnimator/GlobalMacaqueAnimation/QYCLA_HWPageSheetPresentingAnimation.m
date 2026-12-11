
#import "QYCLA_HWPageSheetPresentingAnimation.h"

@implementation QYCLA_HWPageSheetPresentingAnimation

- (void)presentAnimateTransition:(nonnull id <HWPresentingViewControllerContextTransitioning>)context {
    NSTimeInterval duration = [context transitionDuration];
    UIViewController *qyParm_fromVC = [context viewControllerForKey:UITransitionContextFromViewControllerKey];
    [UIView animateWithDuration:duration delay:0 usingSpringWithDamping:0.9 initialSpringVelocity:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        CGFloat statusBarHeight = [UIApplication sharedApplication].statusBarFrame.size.height;
        CGFloat scale = 1 - statusBarHeight * 2 / CGRectGetHeight(qyParm_fromVC.view.bounds);
        qyParm_fromVC.view.transform = CGAffineTransformMakeScale(scale, scale);
    } completion:^(BOOL finished) {

    }];
}

- (void)dismissAnimateTransition:(nonnull id <HWPresentingViewControllerContextTransitioning>)context {
    UIViewController *qyParm_toVC = [context viewControllerForKey:UITransitionContextToViewControllerKey];
    qyParm_toVC.view.transform = CGAffineTransformIdentity;
}

@end
