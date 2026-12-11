
#import "QYCLA_HWPanModalContainerView.h"
#import "QYCLA_HWPanModalContentView.h"
#import "QYCLA_HWPanModalPresentableHandler.h"
#import "QYCLA_HWDimmedView.h"
#import "QYCLA_HWPanContainerView.h"
#import "UIView+NewTT_HW_Frame.h"
#import "QYCLA_HWPanIndicatorView.h"
#import "QYCLA_HWPanModalAnimator.h"

@interface QYCLA_HWPanModalContainerView () <HWPanModalPresentableHandlerDelegate, HWPanModalPresentableHandlerDataSource>

@property (nonatomic, strong) QYCLA_HWPanModalContentView<HWPanModalPresentable> *contentView;
@property (nonatomic, strong) UIView *qyParm_presentingView;

@property (nonatomic, strong) QYCLA_HWPanModalPresentableHandler *handler;

@property (nonatomic, assign) BOOL qyParm_isPresentedViewAnimating;
@property (nonatomic, assign) PresentationState qyParm_currentPresentationState;
@property (nonatomic, assign) BOOL qyParm_isPresenting;
@property (nonatomic, assign) BOOL qyParm_isDismissing;

@property (nonatomic, strong) QYCLA_HWDimmedView *backgroundView;
@property (nonatomic, strong) QYCLA_HWPanContainerView *qyParm_panContainerView;
@property (nonatomic, strong) UIView<HWPanModalIndicatorProtocol> *qyParm_dragIndicatorView;

@property (nonatomic, copy) void(^qyParm_animationBlock)(void);

@property (nullable, nonatomic, strong) UISelectionFeedbackGenerator *qyParm_feedbackGenerator API_AVAILABLE(ios(10.0));

@end

@implementation QYCLA_HWPanModalContainerView

- (instancetype)initWithPresentingView:(UIView *)qyParm_presentingView contentView:(QYCLA_HWPanModalContentView<HWPanModalPresentable> *)contentView {
    self = [super init];
    if (self) {
        _qyParm_presentingView = qyParm_presentingView;
        _contentView = contentView;
    }

    return self;
}

- (void)show {
    [self prepare];
    [self presentAnimationWillBegin];
    [self beginPresentAnimation];
}

- (void)qyFunc_dismissAnimated:(BOOL)flag completion:(void (^)(void))completion {
    if (flag) {
        self.qyParm_animationBlock = completion;
        [self dismiss:NO mode:PanModalInteractiveModeNone];
    } else {

        [[self qyParm_presentable] panModalWillDismiss];
        [self removeFromSuperview];
        [[self qyParm_presentable] panModalDidDismissed];

        completion ? completion() : nil;
    }
}

- (void)prepare {
    [self.qyParm_presentingView addSubview:self];
    self.frame = self.qyParm_presentingView.bounds;

    _handler = [[QYCLA_HWPanModalPresentableHandler alloc] initWithPresentable:self.contentView];
    _handler.delegate = self;
    _handler.dataSource = self;

    if (@available(iOS 10.0, *)) {
        _qyParm_feedbackGenerator = [UISelectionFeedbackGenerator new];
        [_qyParm_feedbackGenerator prepare];
    } else {
    }
}

- (void)presentAnimationWillBegin {

    [self layoutBackgroundView];

    if ([[self qyParm_presentable] originPresentationState] == PresentationStateLong) {
        self.qyParm_currentPresentationState = PresentationStateLong;
    }
    
    [self addSubview:self.qyParm_panContainerView];
    [self layoutPresentedView];
    
    [self.handler configureScrollViewInsets];
}

- (void)beginPresentAnimation {
    self.qyParm_isPresenting = YES;
    CGFloat yPos = self.contentView.qyParm_shortFormYPos;
    if ([[self qyParm_presentable] originPresentationState] == PresentationStateLong) {
        yPos = self.contentView.qyParm_longFormYPos;
    }
    
    [self configureViewLayout];
    [self adjustPresentedViewFrame];

    self.qyParm_panContainerView.qyParm_hw_top = self.qyParm_hw_height;
    
    if ([[self qyParm_presentable] isHapticFeedbackEnabled]) {
        if (@available(iOS 10.0, *)) {
            [self.qyParm_feedbackGenerator selectionChanged];
        }
    }
    
    [QYCLA_HWPanModalAnimator qyParm_animate:^{
        self.qyParm_panContainerView.qyParm_hw_top = yPos;
        self.backgroundView.qyParm_dimState = DimStateMax;
    } config:[self qyParm_presentable] completion:^(BOOL completion) {
        self.qyParm_isPresenting = NO;
        
        if (@available(iOS 10.0, *)) {
            self.qyParm_feedbackGenerator = nil;
        }
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self configureViewLayout];
}


- (void)setNeedsLayoutUpdate {
    [self configureViewLayout];
    [self updateBackgroundColor];
    [self.handler observeScrollable];
    [self adjustPresentedViewFrame];
    [self.handler configureScrollViewInsets];
}

- (void)transitionToState:(PresentationState)state animated:(BOOL)animated {

    if (![self.qyParm_presentable shouldTransitionToState:state]) return;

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
    CGRect frame = self.frame;
    CGSize size = CGSizeMake(CGRectGetWidth(frame), CGRectGetHeight(frame) - self.handler.qyParm_anchoredYPosition);
    
    self.qyParm_panContainerView.qyParm_hw_size = frame.size;
    self.qyParm_panContainerView.contentView.frame = CGRectMake(0, 0, size.width, size.height);
    self.contentView.frame = self.qyParm_panContainerView.contentView.bounds;
    [self.contentView setNeedsLayout];
    [self.contentView layoutIfNeeded];
}

- (void)configureViewLayout {

    [self.handler configureViewLayout];
    self.userInteractionEnabled = [[self qyParm_presentable] isUserInteractionEnabled];
}

- (void)layoutBackgroundView {
    [self addSubview:self.backgroundView];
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

- (void)layoutPresentedView {
    if (!self.qyParm_presentable)
        return;

    self.handler.qyParm_presentedView = self.qyParm_panContainerView;
    
    if ([[self qyParm_presentable] allowsTouchEventsPassingThroughTransitionView]) {
        [self.qyParm_panContainerView addGestureRecognizer:self.handler.panGestureRecognizer];
    } else {
        [self addGestureRecognizer:self.handler.panGestureRecognizer];
    }

    if ([self.qyParm_presentable shouldRoundTopCorners]) {
        [self addRoundedCornersToView:self.qyParm_panContainerView.contentView];
    }

    if ([self.qyParm_presentable showDragIndicator]) {
        [self addDragIndicatorViewToView:self.qyParm_panContainerView];
    }

    [self setNeedsLayoutUpdate];
    [self adjustPanContainerBackgroundColor];
}

- (void)adjustPanContainerBackgroundColor {
    self.qyParm_panContainerView.contentView.backgroundColor = self.contentView.backgroundColor ? : [self.qyParm_presentable panScrollable].backgroundColor;
}

- (void)addDragIndicatorViewToView:(UIView *)view {
    self.handler.qyParm_dragIndicatorView = self.qyParm_dragIndicatorView;
    [view addSubview:self.qyParm_dragIndicatorView];
    CGSize indicatorSize = [self.qyParm_dragIndicatorView indicatorSize];
    self.qyParm_dragIndicatorView.translatesAutoresizingMaskIntoConstraints = NO;
    NSLayoutConstraint *bottomCons = [NSLayoutConstraint constraintWithItem:self.qyParm_dragIndicatorView attribute:NSLayoutAttributeBottom relatedBy:NSLayoutRelationEqual toItem:self.contentView attribute:NSLayoutAttributeTop multiplier:1 constant:-kIndicatorYOffset];
    NSLayoutConstraint *centerXCons = [NSLayoutConstraint constraintWithItem:self.qyParm_dragIndicatorView attribute:NSLayoutAttributeCenterX relatedBy:NSLayoutRelationEqual toItem:self.contentView attribute:NSLayoutAttributeCenterX multiplier:1 constant:0];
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
    self.qyParm_panContainerView.qyParm_hw_top = MAX(yPos, self.handler.qyParm_anchoredYPosition);

    if (self.qyParm_panContainerView.frame.origin.y >= self.handler.qyParm_shortFormYPosition) {

        CGFloat yDistanceFromShortForm = self.qyParm_panContainerView.frame.origin.y - self.handler.qyParm_shortFormYPosition;
        CGFloat bottomHeight = self.qyParm_hw_height - self.handler.qyParm_shortFormYPosition;
        CGFloat qyParm_percent = yDistanceFromShortForm / bottomHeight;
        self.backgroundView.qyParm_dimState = DimStatePercent;
        self.backgroundView.qyParm_percent = 1 - qyParm_percent;

        [self.qyParm_presentable panModalGestureRecognizer:self.handler.panGestureRecognizer dismissPercent:MIN(qyParm_percent, 1)];

    } else {
        self.backgroundView.qyParm_dimState = DimStateMax;
    }
}


- (void)adjustPresentableYPos:(CGFloat)yPos {
    [self adjustToYPos:yPos];
}

- (void)presentableTransitionToState:(PresentationState)state {
    [self transitionToState:state animated:YES];
}

- (void)dismiss:(BOOL)isInteractive mode:(PanModalInteractiveMode)mode {

    [[self qyParm_presentable] panModalWillDismiss];

    [QYCLA_HWPanModalAnimator qyParm_animate:^{
        self.qyParm_panContainerView.qyParm_hw_top = CGRectGetHeight(self.bounds);
        self.backgroundView.qyParm_dimState = DimStateOff;
        self.qyParm_dragIndicatorView.alpha = 0;
    } config:[self qyParm_presentable] completion:^(BOOL completion) {
        [self removeFromSuperview];
        [[self qyParm_presentable] panModalDidDismissed];
        self.qyParm_animationBlock ? self.qyParm_animationBlock() : nil;
    }];

}


- (CGSize)containerSize {
    return self.qyParm_presentingView.bounds.size;
}

- (BOOL)isBeingDismissed {
    return self.qyParm_isDismissing;
}

- (BOOL)isBeingPresented {
    return self.qyParm_isPresenting;
}
 
- (BOOL)isFormPositionAnimating {
    return self.qyParm_isPresentedViewAnimating;
}

- (BOOL)isPresentedViewAnchored {
    if (!self.qyParm_isPresentedViewAnimating && self.handler.qyParm_extendsPanScrolling && CGRectGetMinY(self.qyParm_panContainerView.frame) <= self.handler.qyParm_anchoredYPosition) {
        return YES;
    }
    return NO;
}


- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    
    if (!self.userInteractionEnabled || self.hidden || self.alpha < 0.01) {
        return nil;
    }

    if (![self pointInside:point withEvent:event]) {
        return nil;
    }
    
    BOOL eventThrough = [[self qyParm_presentable] allowsTouchEventsPassingThroughTransitionView];
    if (eventThrough) {
        CGPoint convertedPoint = [self.qyParm_panContainerView convertPoint:point fromView:self];
        if (CGRectGetWidth(self.qyParm_panContainerView.frame) >= convertedPoint.x &&
            convertedPoint.x > 0 &&
            CGRectGetHeight(self.qyParm_panContainerView.frame) >= convertedPoint.y &&
            convertedPoint.y > 0) {
            return [super hitTest:point withEvent:event];
        } else {
            return nil;
        }
    } else {
        return [super hitTest:point withEvent:event];
    }
}


- (id<HWPanModalPresentable>)qyParm_presentable {
    if ([self.contentView conformsToProtocol:@protocol(HWPanModalPresentable)]) {
        return self.contentView;
    }
    return nil;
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
        _qyParm_panContainerView = [[QYCLA_HWPanContainerView alloc] initWithPresentedView:self.contentView frame:self.bounds];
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

@end
