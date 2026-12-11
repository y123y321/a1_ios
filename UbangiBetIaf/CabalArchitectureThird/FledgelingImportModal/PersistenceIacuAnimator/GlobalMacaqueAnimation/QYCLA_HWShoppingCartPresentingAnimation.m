
#import "QYCLA_HWShoppingCartPresentingAnimation.h"

@implementation QYCLA_HWShoppingCartPresentingAnimation

- (void)presentAnimateTransition:(nonnull id <HWPresentingViewControllerContextTransitioning>)context {

    NSTimeInterval duration = [context transitionDuration];
    UIViewController *qyParm_fromVC = [context viewControllerForKey:UITransitionContextFromViewControllerKey];
    CGFloat statusBarHeight = [UIApplication sharedApplication].statusBarFrame.size.height;
    CGFloat scale = 1 - statusBarHeight * 2 / CGRectGetHeight(qyParm_fromVC.view.bounds);
    [UIView animateWithDuration:duration * 0.4 delay:0 options:UIViewAnimationOptionCurveLinear animations:^{
        CATransform3D tran = CATransform3DIdentity;
        tran.m34 = -1 / 1000.0f;
        tran = CATransform3DRotate(tran, M_PI / 16, 1, 0, 0);
        tran = CATransform3DTranslate(tran, 0, 0, -100);
        qyParm_fromVC.view.layer.transform = tran;
    } completion:^(BOOL finished) {

        [UIView animateWithDuration:duration * 0.6 delay:0 options:UIViewAnimationOptionCurveLinear animations:^{
            qyParm_fromVC.view.layer.transform = CATransform3DMakeScale(scale, scale, 1);
        } completion:^(BOOL finished) {

        }];
    }];
}

- (void)dismissAnimateTransition:(nonnull id <HWPresentingViewControllerContextTransitioning>)context {
    UIViewController *qyParm_toVC = [context viewControllerForKey:UITransitionContextToViewControllerKey];
    qyParm_toVC.view.layer.transform = CATransform3DIdentity;
}

@end
