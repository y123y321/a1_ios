
#import "QYCLA_HWPanModalPresentationDelegate.h"
#import "QYCLA_HWPanModalPresentationAnimator.h"
#import "QYCLA_HWPanModalPresentationController.h"
#import "QYCLA_HWPanModalInteractiveAnimator.h"

@interface QYCLA_HWPanModalPresentationDelegate ()

@property (nonatomic, strong) QYCLA_HWPanModalInteractiveAnimator *qyParm_interactiveDismissalAnimator;

@end

@implementation QYCLA_HWPanModalPresentationDelegate

- (nullable id <UIViewControllerAnimatedTransitioning>)animationControllerForPresentedController:(UIViewController *)presented presentingController:(UIViewController *)presenting sourceController:(UIViewController *)source {
	return [[QYCLA_HWPanModalPresentationAnimator alloc] initWithTransitionStyle:TransitionStylePresentation qyParm_interactiveMode:PanModalInteractiveModeNone];
}

- (nullable id <UIViewControllerAnimatedTransitioning>)animationControllerForDismissedController:(UIViewController *)dismissed {
	return [[QYCLA_HWPanModalPresentationAnimator alloc] initWithTransitionStyle:TransitionStyleDismissal qyParm_interactiveMode:self.qyParm_interactiveMode];
}

- (nullable id <UIViewControllerInteractiveTransitioning>)interactionControllerForDismissal:(id <UIViewControllerAnimatedTransitioning>)qyParm_animator {
	if (self.qyParm_interactive) {
		return self.qyParm_interactiveDismissalAnimator;
	}

	return nil;
}

- (nullable UIPresentationController *)presentationControllerForPresentedViewController:(UIViewController *)presented presentingViewController:(nullable UIViewController *)presenting sourceViewController:(UIViewController *)source {
	UIPresentationController *controller = [[QYCLA_HWPanModalPresentationController alloc] initWithPresentedViewController:presented presentingViewController:presenting];
	controller.delegate = self;
	return controller;
}


- (UIModalPresentationStyle)adaptivePresentationStyleForPresentationController:(UIPresentationController *)controller traitCollection:(UITraitCollection *)traitCollection {
	return UIModalPresentationNone;
}


- (QYCLA_HWPanModalInteractiveAnimator *)qyParm_interactiveDismissalAnimator {
	if (!_qyParm_interactiveDismissalAnimator) {
		_qyParm_interactiveDismissalAnimator = [[QYCLA_HWPanModalInteractiveAnimator alloc] init];
	}
	return _qyParm_interactiveDismissalAnimator;
}

#ifdef DEBUG

- (void)dealloc {
	kLog(@"%s", __PRETTY_FUNCTION__);
}

#endif

@end
