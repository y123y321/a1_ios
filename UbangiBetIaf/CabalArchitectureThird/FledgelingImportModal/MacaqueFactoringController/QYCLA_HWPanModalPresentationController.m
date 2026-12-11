
#import "QYCLA_HWPanModalPresentationController.h"
#import "QYCLA_HWDimmedView.h"
#import "QYCLA_HWPanContainerView.h"
#import "UIViewController+NewTT_LayoutHelper.h"
#import "QYCLA_HWPanModalAnimator.h"
#import "QYCLA_HWPanModalInteractiveAnimator.h"
#import "QYCLA_HWPanModalPresentationDelegate.h"
#import "UIViewController+NewTT_PanModalPresenter.h"
#import "QYCLA_HWPanIndicatorView.h"
#import "UIView+NewTT_HW_Frame.h"
#import "QYCLA_HWPanModalPresentableHandler.h"

@interface QYCLA_HWPanModalPresentationController () <UIGestureRecognizerDelegate, HWPanModalPresentableHandlerDelegate, HWPanModalPresentableHandlerDataSource>

@property (nonatomic, assign) BOOL qyParm_isPresentedViewAnimating;
@property (nonatomic, assign) PresentationState qyParm_currentPresentationState;

@property (nonatomic, strong) id<HWPanModalPresentable> qyParm_presentable;

@property (nonatomic, strong) QYCLA_HWDimmedView *backgroundView;
@property (nonatomic, strong) QYCLA_HWPanContainerView *qyParm_panContainerView;
@property (nonatomic, strong) UIView<HWPanModalIndicatorProtocol> *qyParm_dragIndicatorView;

@property (nonatomic, strong) QYCLA_HWPanModalPresentableHandler *handler;

@end

@implementation QYCLA_HWPanModalPresentationController

- (instancetype)initWithPresentedViewController:(UIViewController *)presentedViewController presentingViewController:(nullable UIViewController *)presentingViewController {
	self = [super initWithPresentedViewController:presentedViewController presentingViewController:presentingViewController];
	if (self) {
		_handler = [[QYCLA_HWPanModalPresentableHandler alloc] initWithPresentable:[self qyParm_presentable]];
		_handler.delegate = self;
		_handler.dataSource = self;
	}

	return self;
}


- (UIView *)qyParm_presentedView {
	return self.qyParm_panContainerView;
}

- (void)containerViewWillLayoutSubviews {
	[super containerViewWillLayoutSubviews];
	[self configureViewLayout];
}


- (void)presentationTransitionWillBegin {

	if (!self.containerView)
		return;
    
    [self layoutBackgroundView:self.containerView];

    if ([[self qyParm_presentable] originPresentationState] == PresentationStateLong) {
    	self.qyParm_currentPresentationState = PresentationStateLong;
    }

	[self layoutPresentedView:self.containerView];
	[self.handler configureScrollViewInsets];

	if (!self.presentedViewController.transitionCoordinator) {
		self.backgroundView.qyParm_dimState = DimStateMax;
		return;
	}

	__weak  typeof(self) wkSelf = self;
	[self.presentedViewController.transitionCoordinator animateAlongsideTransition:^(id <UIViewControllerTransitionCoordinatorContext> context) {
		wkSelf.backgroundView.qyParm_dimState = DimStateMax;
		[wkSelf.presentedViewController setNeedsStatusBarAppearanceUpdate];
    } completion:^(id<UIViewControllerTransitionCoordinatorContext>  _Nonnull context) {
        
        if ([[wkSelf qyParm_presentable] allowsTouchEventsPassingThroughTransitionView]) {
            [wkSelf.containerView setValue:@(YES) forKey:kHMD("ignoreDirectTouchEvents")];

        }
    }];

}

- (void)presentationTransitionDidEnd:(BOOL)completed {
	if (completed)
		return;

	[self.backgroundView removeFromSuperview];
    [self.qyParm_presentedView endEditing:YES];
}

- (void)dismissalTransitionWillBegin {
	id <UIViewControllerTransitionCoordinator> transitionCoordinator = self.presentedViewController.transitionCoordinator;
	if (!transitionCoordinator) {
		self.backgroundView.qyParm_dimState = DimStateOff;
		return;
	}

	__weak  typeof(self) wkSelf = self;
	[transitionCoordinator animateAlongsideTransition:^(id <UIViewControllerTransitionCoordinatorContext> context) {
		wkSelf.qyParm_dragIndicatorView.alpha = 0;
		wkSelf.backgroundView.qyParm_dimState = DimStateOff;
		[wkSelf.presentedViewController setNeedsStatusBarAppearanceUpdate];
	} completion:^(id <UIViewControllerTransitionCoordinatorContext> context) {

	}];
}

- (void)dismissalTransitionDidEnd:(BOOL)completed {
	if (completed) {
		self.delegate = nil;
	}
}


- (void)viewWillTransitionToSize:(CGSize)size withTransitionCoordinator:(id <UIViewControllerTransitionCoordinator>)coordinator {
	[super viewWillTransitionToSize:size withTransitionCoordinator:coordinator];

	[coordinator animateAlongsideTransition:^(id <UIViewControllerTransitionCoordinatorContext> context) {
		if (self && [self qyParm_presentable]) {
			[self adjustPresentedViewFrame];

			if ([self.qyParm_presentable shouldRoundTopCorners]) {
				[self addRoundedCornersToView:self.qyParm_panContainerView.contentView];
			}
		}
	} completion:^(id <UIViewControllerTransitionCoordinatorContext> context) {
		[self transitionToState:self.qyParm_currentPresentationState animated:YES];
	}];
}


- (void)setNeedsLayoutUpdate {
	[self configureViewLayout];
    [self updateBackgroundColor];
    [self.handler observeScrollable];
    [self adjustPresentedViewFrame];
	[self.handler configureScrollViewInsets];
    [self checkEdgeInteractive];
}

- (void)transitionToState:(PresentationState)state animated:(BOOL)animated {

    if (![self.qyParm_presentable shouldTransitionToState:state])
        return;

    [self.qyParm_dragIndicatorView didChangeToState:HWIndicatorStateNormal];
    [self.qyParm_presentable willTransitionToState:state];

    switch (state) {
        case PresentationStateLong: {
            [self snapToYPos:self.handler.qyParm_longFormYPosition animated:animated];
        }
            break;
        case PresentationStateShort: {
            [self snapToYPos:self.handler.qyParm_shortFormYPosition animated:animated];
        }
            break;
        default:
            break;
    }
    self.qyParm_currentPresentationState = state;
}

- (void)setScrollableContentOffset:(CGPoint)offset animated:(BOOL)animated {
	[self.handler setScrollableContentOffset:offset animated:animated];
}


- (void)adjustPresentedViewFrame {

	if (!self.containerView)
		return;

	CGRect frame = self.containerView.frame;
	CGSize size = CGSizeMake(CGRectGetWidth(frame), CGRectGetHeight(frame) - self.handler.qyParm_anchoredYPosition);

	self.qyParm_presentedView.qyParm_hw_size = frame.size;
	self.qyParm_panContainerView.contentView.frame = CGRectMake(0, 0, size.width, size.height);
	self.presentedViewController.view.frame = self.qyParm_panContainerView.contentView.bounds;
    [self.presentedViewController.view setNeedsLayout];
    [self.presentedViewController.view layoutIfNeeded];
}




- (void)layoutBackgroundView:(UIView *)containerView {
	[containerView addSubview:self.backgroundView];
    [self updateBackgroundColor];
	self.backgroundView.translatesAutoresizingMaskIntoConstraints = NO;

    NSArray *hCons = [NSLayoutConstraint constraintsWithVisualFormat:@"H:|[backgroundView]|" options:0 metrics:nil views:@{@"backgroundView": self.backgroundView}];
    NSArray *vCons = [NSLayoutConstraint constraintsWithVisualFormat:@"V:|[backgroundView]|" options:0 metrics:nil views:@{@"backgroundView": self.backgroundView}];
    [NSLayoutConstraint activateConstraints:hCons];
    [NSLayoutConstraint activateConstraints:vCons];
}

- (void)updateBackgroundColor {
    self.backgroundView.blurTintColor = [self.qyParm_presentable backgroundBlurColor];
}

- (void)layoutPresentedView:(UIView *)containerView {
	if (!self.qyParm_presentable)
		return;
    
    self.handler.qyParm_presentedView = self.qyParm_presentedView;
    
	[containerView addSubview:self.qyParm_presentedView];
	[containerView addGestureRecognizer:self.handler.panGestureRecognizer];

	if ([self.qyParm_presentable allowScreenEdgeInteractive]) {
		[containerView addGestureRecognizer:self.handler.qyParm_screenEdgeGestureRecognizer];
        [self.handler.qyParm_screenEdgeGestureRecognizer addTarget:self action:@selector(screenEdgeInteractiveAction:)];
	}

	if ([self.qyParm_presentable shouldRoundTopCorners]) {
		[self addRoundedCornersToView:self.qyParm_panContainerView.contentView];
	}

	if ([self.qyParm_presentable showDragIndicator]) {
		[self addDragIndicatorViewToView:self.qyParm_panContainerView];
	}
    
    [self addShadowToContainerView];

	[self setNeedsLayoutUpdate];
	[self adjustPanContainerBackgroundColor];
}

- (void)adjustPanContainerBackgroundColor {
	self.qyParm_panContainerView.contentView.backgroundColor = self.presentedViewController.view.backgroundColor ? : [self.qyParm_presentable panScrollable].backgroundColor;
}

- (void)addDragIndicatorViewToView:(UIView *)view {
    self.handler.qyParm_dragIndicatorView = self.qyParm_dragIndicatorView;
	[view addSubview:self.qyParm_dragIndicatorView];
	CGSize indicatorSize = [self.qyParm_dragIndicatorView indicatorSize];
	self.qyParm_dragIndicatorView.translatesAutoresizingMaskIntoConstraints = NO;
    NSLayoutConstraint *bottomCons = [NSLayoutConstraint constraintWithItem:self.qyParm_dragIndicatorView attribute:NSLayoutAttributeBottom relatedBy:NSLayoutRelationEqual toItem:self.qyParm_presentedView attribute:NSLayoutAttributeTop multiplier:1 constant:-kIndicatorYOffset];
    NSLayoutConstraint *centerXCons = [NSLayoutConstraint constraintWithItem:self.qyParm_dragIndicatorView attribute:NSLayoutAttributeCenterX relatedBy:NSLayoutRelationEqual toItem:self.qyParm_presentedView attribute:NSLayoutAttributeCenterX multiplier:1 constant:0];
    NSLayoutConstraint *widthCons = [NSLayoutConstraint constraintWithItem:self.qyParm_dragIndicatorView attribute:NSLayoutAttributeWidth relatedBy:NSLayoutRelationEqual toItem:nil attribute:NSLayoutAttributeNotAnAttribute multiplier:1 constant:indicatorSize.width];
    NSLayoutConstraint *heightCons = [NSLayoutConstraint constraintWithItem:self.qyParm_dragIndicatorView attribute:NSLayoutAttributeHeight relatedBy:NSLayoutRelationEqual toItem:nil attribute:NSLayoutAttributeNotAnAttribute multiplier:1 constant:indicatorSize.height];

    [view addConstraints:@[bottomCons, centerXCons, widthCons, heightCons]];

	[self.qyParm_dragIndicatorView setupSubviews];
	[self.qyParm_dragIndicatorView didChangeToState:HWIndicatorStateNormal];
}

- (void)addRoundedCornersToView:(UIView *)view {
	CGFloat radius = [self.qyParm_presentable cornerRadius];

	UIBezierPath *bezierPath = [UIBezierPath bezierPathWithRoundedRect:view.bounds byRoundingCorners:UIRectCornerTopRight | UIRectCornerTopLeft cornerRadii:CGSizeMake(radius, radius)];
	
	CAShapeLayer *qyParm_mask = [CAShapeLayer new];
	qyParm_mask.path = bezierPath.CGPath;
	view.layer.mask = qyParm_mask;

	view.layer.shouldRasterize = YES;
	view.layer.rasterizationScale = [UIScreen mainScreen].scale;
}

- (void)addShadowToContainerView {
    HWPanModalShadow shadow = [[self qyParm_presentable] contentShadow];
    if (shadow.shadowColor) {
        [self.qyParm_panContainerView updateShadow:shadow.shadowColor shadowRadius:shadow.shadowRadius shadowOffset:shadow.shadowOffset shadowOpacity:shadow.shadowOpacity];
    }
}

- (void)snapToYPos:(CGFloat)yPos animated:(BOOL)animated {

	if (animated) {
		[QYCLA_HWPanModalAnimator qyParm_animate:^{
			self.qyParm_isPresentedViewAnimating = YES;
			[self adjustToYPos:yPos];
		} config:self.qyParm_presentable completion:^(BOOL completion) {
			self.qyParm_isPresentedViewAnimating = NO;
		}];
	} else {
		[self adjustToYPos:yPos];
	}
}

- (void)adjustToYPos:(CGFloat)yPos {
    self.qyParm_presentedView.qyParm_hw_top = MAX(yPos, self.handler.qyParm_anchoredYPosition);
    
	if (self.qyParm_presentedView.frame.origin.y >= self.handler.qyParm_shortFormYPosition) {
        
        CGFloat yDistanceFromShortForm = self.qyParm_presentedView.frame.origin.y - self.handler.qyParm_shortFormYPosition;
        CGFloat bottomHeight = self.containerView.qyParm_hw_height - self.handler.qyParm_shortFormYPosition;
        CGFloat qyParm_percent = yDistanceFromShortForm / bottomHeight;
		self.backgroundView.qyParm_dimState = DimStatePercent;
		self.backgroundView.qyParm_percent = 1 - qyParm_percent;

		[self.qyParm_presentable panModalGestureRecognizer:self.handler.panGestureRecognizer dismissPercent:MIN(qyParm_percent, 1)];
        if (self.presentedViewController.isBeingDismissed) {
            [[self interactiveAnimator] updateInteractiveTransition:MIN(qyParm_percent, 1)];
        }
	} else {
		self.backgroundView.qyParm_dimState = DimStateMax;
	}
}




- (void)configureViewLayout {
    
    [self.handler configureViewLayout];
    self.containerView.userInteractionEnabled = [[self qyParm_presentable] isUserInteractionEnabled];
}


- (void)adjustPresentableYPos:(CGFloat)yPos {
	[self adjustToYPos:yPos];
}

- (void)dismiss:(BOOL)isInteractive mode:(PanModalInteractiveMode)mode {
	self.presentedViewController.hw_panModalPresentationDelegate.qyParm_interactive = isInteractive;
	self.presentedViewController.hw_panModalPresentationDelegate.qyParm_interactiveMode = mode;
	[self.qyParm_presentable panModalWillDismiss];
	[self.presentedViewController dismissViewControllerAnimated:YES completion:^{
		[self.qyParm_presentable panModalDidDismissed];
	}];
}

- (void)presentableTransitionToState:(PresentationState)state {
	[self transitionToState:state animated:YES];
}


- (void)finishInteractiveTransition {
	if (self.presentedViewController.isBeingDismissed) {
        self.containerView.userInteractionEnabled = NO;
		[[self interactiveAnimator] finishInteractiveTransition];

		if (self.presentedViewController.hw_panModalPresentationDelegate.qyParm_interactiveMode != PanModalInteractiveModeDragDown)
			return;

		if ([[self qyParm_presentable] presentingVCAnimationStyle] > PresentingViewControllerAnimationStyleNone) {
			[QYCLA_HWPanModalAnimator qyParm_animate:^{
				[self qyParm_presentedView].qyParm_hw_top = self.containerView.frame.size.height;
				self.qyParm_dragIndicatorView.alpha = 0;
				self.backgroundView.qyParm_dimState = DimStateOff;
			} config:[self qyParm_presentable] completion:^(BOOL completion) {

			}];
		}
	}
}

- (void)cancelInteractiveTransition {
	if (self.presentedViewController.isBeingDismissed) {
		[[self interactiveAnimator] cancelInteractiveTransition];
		self.presentedViewController.hw_panModalPresentationDelegate.qyParm_interactiveMode = PanModalInteractiveModeNone;
		self.presentedViewController.hw_panModalPresentationDelegate.qyParm_interactive = NO;
	}
}


- (CGSize)containerSize {
	return  self.containerView.bounds.size;
}

- (BOOL)isBeingDismissed {
	return self.presentedViewController.isBeingDismissed;
}

- (BOOL)isBeingPresented {
    return self.presentedViewController.isBeingPresented;
}

- (BOOL)isPresentedViewAnchored {
    if (!self.qyParm_isPresentedViewAnimating && self.handler.qyParm_extendsPanScrolling && CGRectGetMinY(self.qyParm_presentedView.frame) <= self.handler.qyParm_anchoredYPosition) {
        return YES;
    }
    return NO;
}

- (BOOL)isPresentedControllerInteractive {
    return self.presentedViewController.hw_panModalPresentationDelegate.qyParm_interactive;
}

- (BOOL)isFormPositionAnimating {
    return self.qyParm_isPresentedViewAnimating;
}


- (void)screenEdgeInteractiveAction:(UIPanGestureRecognizer *)recognizer {
    CGPoint translation = [recognizer translationInView:recognizer.view];
    CGFloat qyParm_percent = translation.x / CGRectGetWidth(recognizer.view.bounds);
    switch (recognizer.state) {
        case UIGestureRecognizerStateBegan: {
			[self dismiss:YES mode:PanModalInteractiveModeSideslip];
		}
            break;
        case UIGestureRecognizerStateCancelled:
        case UIGestureRecognizerStateEnded: {
            if (qyParm_percent > 0.5) {
                [self finishInteractiveTransition];
            } else {
                [self cancelInteractiveTransition];
            }

        }
            break;
        case UIGestureRecognizerStateChanged: {

            [[self interactiveAnimator] updateInteractiveTransition:qyParm_percent];
        }
            break;
        default:
            break;
    }
}

- (void)checkEdgeInteractive {
    self.handler.qyParm_screenEdgeGestureRecognizer.enabled = [[self qyParm_presentable] allowScreenEdgeInteractive];
}


- (id <HWPanModalPresentable>)qyParm_presentable {
	if ([self.presentedViewController conformsToProtocol:@protocol(HWPanModalPresentable)]) {
        return (id <HWPanModalPresentable>) self.presentedViewController;
	}
    return nil;
}

- (QYCLA_HWPanModalInteractiveAnimator *)interactiveAnimator {
	QYCLA_HWPanModalPresentationDelegate *presentationDelegate = self.presentedViewController.hw_panModalPresentationDelegate;
	return presentationDelegate.qyParm_interactiveDismissalAnimator;
}

- (QYCLA_HWDimmedView *)backgroundView {
	if (!_backgroundView) {
		if (self.qyParm_presentable) {
			_backgroundView = [[QYCLA_HWDimmedView alloc] initWithDimAlpha:[self.qyParm_presentable backgroundAlpha] qyParm_blurRadius:[self.qyParm_presentable backgroundBlurRadius]];
		} else {
			_backgroundView = [[QYCLA_HWDimmedView alloc] init];
		}
        
        if ([[self qyParm_presentable] allowsTouchEventsPassingThroughTransitionView]) {
            _backgroundView.userInteractionEnabled = NO;
        } else {
            __weak typeof(self) wkSelf = self;
            _backgroundView.qyParm_tapBlock = ^(UITapGestureRecognizer *recognizer) {
                if ([[wkSelf qyParm_presentable] allowsTapBackgroundToDismiss]) {
                    [wkSelf dismiss:NO mode:PanModalInteractiveModeNone];
                }
            };
        }

	}
    
    return _backgroundView;
}

- (QYCLA_HWPanContainerView *)qyParm_panContainerView {
	if (!_qyParm_panContainerView) {
		_qyParm_panContainerView = [[QYCLA_HWPanContainerView alloc] initWithPresentedView:self.presentedViewController.view frame:self.containerView.frame];
	}

	return _qyParm_panContainerView;
}

- (UIView<HWPanModalIndicatorProtocol> *)qyParm_dragIndicatorView {
    
	if (!_qyParm_dragIndicatorView) {
        if ([self qyParm_presentable] &&
			[[self qyParm_presentable] respondsToSelector:@selector(customIndicatorView)] &&
			[[self qyParm_presentable] customIndicatorView] != nil) {
            _qyParm_dragIndicatorView = [[self qyParm_presentable] customIndicatorView];
            _qyParm_dragIndicatorView.qyParm_hw_size = [[[self qyParm_presentable] customIndicatorView] indicatorSize];
        } else {
            _qyParm_dragIndicatorView = [QYCLA_HWPanIndicatorView new];
        }
	}
    
	return _qyParm_dragIndicatorView;
}


#ifdef DEBUG

- (void)dealloc {
	kLog(@"%s", __PRETTY_FUNCTION__);
}

#endif

@end
