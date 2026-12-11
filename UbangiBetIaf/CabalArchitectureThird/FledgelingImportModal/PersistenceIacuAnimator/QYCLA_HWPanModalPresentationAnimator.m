
#import "QYCLA_HWPanModalPresentationAnimator.h"
#import "QYCLA_HWPanModalAnimator.h"
#import "UIViewController+NewTT_LayoutHelper.h"
#import "QYCLA_HWPanContainerView.h"
#import "UIView+NewTT_HW_Frame.h"
#import "QYCLA_HWPageSheetPresentingAnimation.h"
#import "QYCLA_HWShoppingCartPresentingAnimation.h"

@interface HWPresentingVCTransitionContext : NSObject <HWPresentingViewControllerContextTransitioning>

@property (nonatomic, weak) UIViewController *qyParm_fromVC;
@property (nonatomic, weak) UIViewController *qyParm_toVC;
@property (nonatomic, assign) NSTimeInterval duration;
@property (nonatomic, strong) UIView *containerView;

- (instancetype)initWithFromVC:(UIViewController *)qyParm_fromVC qyParm_toVC:(UIViewController *)qyParm_toVC duration:(NSTimeInterval)duration containerView:(UIView *)containerView;

@end

@interface QYCLA_HWPanModalPresentationAnimator ()

@property (nonatomic, assign) TransitionStyle qyParm_transitionStyle;

@property (nullable, nonatomic, strong) UISelectionFeedbackGenerator *qyParm_feedbackGenerator API_AVAILABLE(ios(10.0));
@property (nonatomic, strong) HWPresentingVCTransitionContext *qyParm_presentingVCTransitionContext;
@property (nonatomic, assign) PanModalInteractiveMode qyParm_interactiveMode;

@end

@implementation QYCLA_HWPanModalPresentationAnimator

- (instancetype)initWithTransitionStyle:(TransitionStyle)qyParm_transitionStyle qyParm_interactiveMode:(PanModalInteractiveMode)mode {
	self = [super init];
	if (self) {
		_qyParm_transitionStyle = qyParm_transitionStyle;
		_qyParm_interactiveMode = mode;
		if (qyParm_transitionStyle == TransitionStylePresentation) {
			if (@available(iOS 10.0, *)) {
				_qyParm_feedbackGenerator = [UISelectionFeedbackGenerator new];
				[_qyParm_feedbackGenerator prepare];
			} else {
			}
		}
	}

	return self;
}




- (void)animatePresentation:(id<UIViewControllerContextTransitioning>)context {

	UIViewController *qyParm_toVC = [context viewControllerForKey:UITransitionContextToViewControllerKey];
	UIViewController *qyParm_fromVC = [context viewControllerForKey:UITransitionContextFromViewControllerKey];
	if (!qyParm_toVC && !qyParm_fromVC)
		return;

    
	[qyParm_fromVC beginAppearanceTransition:NO animated:YES];
    [self beginAppearanceTransitionForController:qyParm_toVC isAppearing:YES animated:YES];
    
	UIViewController<HWPanModalPresentable> *qyParm_presentable = [self panModalViewController:context];

	CGFloat yPos = qyParm_presentable.qyParm_shortFormYPos;
	if ([qyParm_presentable originPresentationState] == PresentationStateLong) {
		yPos = qyParm_presentable.qyParm_longFormYPos;
	}

	UIView *panView = context.containerView.qyParm_panContainerView ?: qyParm_toVC.view;
	panView.frame = [context finalFrameForViewController:qyParm_toVC];
	panView.qyParm_hw_top = context.containerView.frame.size.height;

	if ([qyParm_presentable isHapticFeedbackEnabled]) {
        if (@available(iOS 10.0, *)) {
            [self.qyParm_feedbackGenerator selectionChanged];
        }
	}

	[QYCLA_HWPanModalAnimator qyParm_animate:^{
		panView.qyParm_hw_top = yPos;
	} config:qyParm_presentable completion:^(BOOL completion) {
		[qyParm_fromVC endAppearanceTransition];
        [self endAppearanceTransitionForController:qyParm_toVC];
		[context completeTransition:completion];

        if (@available(iOS 10.0, *)) {
            self.qyParm_feedbackGenerator = nil;
        }
	}];

	self.qyParm_presentingVCTransitionContext = [[HWPresentingVCTransitionContext alloc] initWithFromVC:qyParm_fromVC qyParm_toVC:qyParm_toVC duration:[qyParm_presentable transitionDuration] containerView:context.containerView];
	[self presentAnimationForPresentingVC:qyParm_presentable];
}




- (void)animateDismissal:(id<UIViewControllerContextTransitioning>)context {

	UIViewController *qyParm_fromVC = [context viewControllerForKey:UITransitionContextFromViewControllerKey];
	UIViewController *qyParm_toVC = [context viewControllerForKey:UITransitionContextToViewControllerKey];
	if (!qyParm_fromVC && !qyParm_toVC)
		return;

    [self beginAppearanceTransitionForController:qyParm_fromVC isAppearing:NO animated:YES];
	[qyParm_toVC beginAppearanceTransition:YES animated:YES];

	UIViewController<HWPanModalPresentable> *qyParm_presentable = [self panModalViewController:context];

	UIView *panView = context.containerView.qyParm_panContainerView ?: qyParm_fromVC.view;
    self.qyParm_presentingVCTransitionContext = [[HWPresentingVCTransitionContext alloc] initWithFromVC:qyParm_fromVC qyParm_toVC:qyParm_toVC duration:[qyParm_presentable transitionDuration] containerView:context.containerView];

	if ([context isInteractive]) {
		[self interactionDismiss:context qyParm_fromVC:qyParm_fromVC qyParm_toVC:qyParm_toVC qyParm_presentable:qyParm_presentable panView:panView];
	} else {
		[self springDismiss:context qyParm_fromVC:qyParm_fromVC qyParm_toVC:qyParm_toVC qyParm_presentable:qyParm_presentable panView:panView];
	}
}

- (void)springDismiss:(id <UIViewControllerContextTransitioning>)context qyParm_fromVC:(UIViewController *)qyParm_fromVC qyParm_toVC:(UIViewController *)qyParm_toVC qyParm_presentable:(UIViewController <HWPanModalPresentable> *)qyParm_presentable panView:(UIView *)panView {
	CGFloat offsetY = 0;
	HWPanModalShadow shadowConfig = [qyParm_presentable contentShadow];
	if (shadowConfig.shadowColor) {
		offsetY = offsetY + shadowConfig.shadowRadius + shadowConfig.shadowOffset.height;
		if ([qyParm_presentable showDragIndicator]) {
			offsetY += [qyParm_presentable customIndicatorView] ? [qyParm_presentable customIndicatorView].indicatorSize.height : 13;
		}
	}

	[QYCLA_HWPanModalAnimator dismissAnimate:^{
		[self dismissAnimationForPresentingVC:qyParm_presentable];
		panView.qyParm_hw_top = (context.containerView.frame.size.height + offsetY);
	} config:qyParm_presentable completion:^(BOOL completion) {
		[qyParm_fromVC.view removeFromSuperview];
		[self endAppearanceTransitionForController:qyParm_fromVC];
		[qyParm_toVC endAppearanceTransition];
		[context completeTransition:completion];
	}];
}

- (void)interactionDismiss:(id <UIViewControllerContextTransitioning>)context qyParm_fromVC:(UIViewController *)qyParm_fromVC qyParm_toVC:(UIViewController *)qyParm_toVC qyParm_presentable:(UIViewController <HWPanModalPresentable> *)qyParm_presentable panView:(UIView *)panView {
	[QYCLA_HWPanModalAnimator smoothAnimate:^{
		if (self.qyParm_interactiveMode == PanModalInteractiveModeSideslip) {
			panView.qyParm_hw_left = panView.qyParm_hw_width;
		}

		[self dismissAnimationForPresentingVC:qyParm_presentable];
	} duration:[qyParm_presentable dismissalDuration] completion:^(BOOL completion) {
		BOOL finished = ![context transitionWasCancelled];

		if (finished) {
			[qyParm_fromVC.view removeFromSuperview];
			[self endAppearanceTransitionForController:qyParm_fromVC];
			[qyParm_toVC endAppearanceTransition];
			context.containerView.userInteractionEnabled = YES;
		}
		[context completeTransition:finished];
	}];
}


- (void)presentAnimationForPresentingVC:(UIViewController<HWPanModalPresentable> *)qyParm_presentable {
	id<HWPresentingViewControllerAnimatedTransitioning> presentingAnimation = [self presentingVCAnimation:qyParm_presentable];
	if (presentingAnimation) {
		[presentingAnimation presentAnimateTransition:self.qyParm_presentingVCTransitionContext];
	}
}

- (void)dismissAnimationForPresentingVC:(UIViewController<HWPanModalPresentable> *)qyParm_presentable {
    id<HWPresentingViewControllerAnimatedTransitioning> presentingAnimation = [self presentingVCAnimation:qyParm_presentable];
    if (presentingAnimation) {
        [presentingAnimation dismissAnimateTransition:self.qyParm_presentingVCTransitionContext];
    }
}

- (UIViewController <HWPanModalPresentable> *)panModalViewController:(id <UIViewControllerContextTransitioning>)context {
	switch (self.qyParm_transitionStyle) {
		case TransitionStylePresentation: {
			UIViewController *controller = [context viewControllerForKey:UITransitionContextToViewControllerKey];
			if ([controller conformsToProtocol:@protocol(HWPanModalPresentable)]) {
				return (UIViewController <HWPanModalPresentable> *) controller;
			} else {
				return nil;
			}
		}
		case TransitionStyleDismissal: {
			UIViewController *controller = [context viewControllerForKey:UITransitionContextFromViewControllerKey];
			if ([controller conformsToProtocol:@protocol(HWPanModalPresentable)]) {
				return (UIViewController <HWPanModalPresentable> *) controller;
			} else {
				return nil;
			}
		}
	}
}


- (void)animateTransition:(nonnull id<UIViewControllerContextTransitioning>)qyParm_transitionContext { 
	switch (self.qyParm_transitionStyle) {
		case TransitionStylePresentation: {
			[self animatePresentation:qyParm_transitionContext];
		}
			break;
		case TransitionStyleDismissal: {
			[self animateDismissal:qyParm_transitionContext];
		}
		default:
			break;
	}
}

- (NSTimeInterval)transitionDuration:(nullable id<UIViewControllerContextTransitioning>)qyParm_transitionContext {
	if (qyParm_transitionContext && [self panModalViewController:qyParm_transitionContext]) {
		UIViewController<HWPanModalPresentable> *controller = [self panModalViewController:qyParm_transitionContext];
		return [controller transitionDuration];
	}
	return kTransitionDuration;
}


- (id<HWPresentingViewControllerAnimatedTransitioning>)presentingVCAnimation:(UIViewController<HWPanModalPresentable> *)qyParm_presentable {
	switch ([qyParm_presentable presentingVCAnimationStyle]) {
		case PresentingViewControllerAnimationStylePageSheet:
			return [QYCLA_HWPageSheetPresentingAnimation new];
		case PresentingViewControllerAnimationStyleShoppingCart:
			return [QYCLA_HWShoppingCartPresentingAnimation new];
		case PresentingViewControllerAnimationStyleCustom:
			return [qyParm_presentable customPresentingVCAnimation];
		default:
			return nil;
	}
}


- (void)beginAppearanceTransitionForController:(UIViewController *)viewController isAppearing:(BOOL)isAppearing animated:(BOOL)animated {
    if (![viewController isKindOfClass:UINavigationController.class]) {
        [viewController beginAppearanceTransition:isAppearing animated:animated];
    }
}

- (void)endAppearanceTransitionForController:(UIViewController *)viewController {
    if (![viewController isKindOfClass:UINavigationController.class]) {
        [viewController endAppearanceTransition];
    }
}

@end

@implementation HWPresentingVCTransitionContext

- (instancetype)initWithFromVC:(UIViewController *)qyParm_fromVC qyParm_toVC:(UIViewController *)qyParm_toVC duration:(NSTimeInterval)duration containerView:(UIView *)containerView {
	self = [super init];
	if (self) {
		_qyParm_fromVC = qyParm_fromVC;
		_qyParm_toVC = qyParm_toVC;
		_duration = duration;
		_containerView = containerView;
	}

	return self;
}


- (__kindof UIViewController *)viewControllerForKey:(UITransitionContextViewControllerKey)key {
    if ([key isEqualToString:UITransitionContextFromViewControllerKey]) {
        return self.qyParm_fromVC;
    } else if ([key isEqualToString:UITransitionContextToViewControllerKey]) {
        return self.qyParm_toVC;
    }
	return nil;
}

- (NSTimeInterval)transitionDuration {
	return self.duration;
}

@end
