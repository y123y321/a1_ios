
#import "QYCLA_HWPanModalPresentableHandler.h"
#import "UIScrollView+NewTT_Helper.h"
#import "UIViewController+NewTT_LayoutHelper.h"
#import "UIView+NewTT_HW_Frame.h"
#import "QYCLA_KeyValueObserver.h"
#import "QYCLA_HWPanModalContentView.h"

static CGFloat const kSnapMovementSensitivity = 0.7;
static NSString *const kScrollViewKVOContentOffsetKey = @"contentOffset";

@interface QYCLA_HWPanModalPresentableHandler ()

@property (nonatomic, assign) CGFloat qyParm_shortFormYPosition;

@property (nonatomic, assign) CGFloat qyParm_longFormYPosition;

@property (nonatomic, assign) BOOL qyParm_extendsPanScrolling;

@property (nonatomic, assign) BOOL qyParm_anchorModalToLongForm;

@property (nonatomic, assign) CGFloat qyParm_anchoredYPosition;

@property (nonatomic, strong) id<HWPanModalPresentable> qyParm_presentable;

@property (nonatomic, copy) NSDictionary *qyParm_keyboardInfo;

@property (nonatomic, strong) UIPanGestureRecognizer *panGestureRecognizer;
@property (nonatomic, strong) UIPanGestureRecognizer *qyParm_screenEdgeGestureRecognizer;

@property (nonatomic, strong) id qyParm_observerToken;
@property (nonatomic, assign) CGFloat scrollViewYOffset;

@end

@implementation QYCLA_HWPanModalPresentableHandler

- (instancetype)initWithPresentable:(id <HWPanModalPresentable>)qyParm_presentable {
    self = [super init];
    if (self) {
        _qyParm_presentable = qyParm_presentable;
        _qyParm_extendsPanScrolling = YES;
        _qyParm_anchorModalToLongForm = YES;
        [self addKeyboardObserver];
    }

    return self;
}

+ (instancetype)handlerWithPresentable:(id <HWPanModalPresentable>)qyParm_presentable {
    return [[self alloc] initWithPresentable:qyParm_presentable];
}


- (void)didPanOnView:(UIPanGestureRecognizer *)panGestureRecognizer {

    if ([self shouldResponseToPanGestureRecognizer:panGestureRecognizer] && !self.qyParm_keyboardInfo) {

        switch (panGestureRecognizer.state) {

            case UIGestureRecognizerStateBegan:
            case UIGestureRecognizerStateChanged: {
                [self handlePanGestureBeginOrChanged:panGestureRecognizer];
            }
                break;
            case UIGestureRecognizerStateEnded:
            case UIGestureRecognizerStateCancelled:
            case UIGestureRecognizerStateFailed: {
                [self handlePanGestureEnded:panGestureRecognizer];
            }
                break;
            default: break;
        }
    } else {
        [self handlePanGestureDidNotResponse:panGestureRecognizer];
    }
}

- (BOOL)shouldResponseToPanGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    if ([self.qyParm_presentable shouldRespondToPanModalGestureRecognizer:panGestureRecognizer] ||
            !(panGestureRecognizer.state == UIGestureRecognizerStateBegan || panGestureRecognizer.state == UIGestureRecognizerStateCancelled)) {

        return ![self shouldFailPanGestureRecognizer:panGestureRecognizer];
    } else {
        panGestureRecognizer.enabled = NO;
        panGestureRecognizer.enabled = YES;
        return NO;
    }
}

- (BOOL)shouldFailPanGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {

    if ([self shouldPrioritizePanGestureRecognizer:panGestureRecognizer]) {
        [self.qyParm_presentable panScrollable].panGestureRecognizer.enabled = NO;
        [self.qyParm_presentable panScrollable].panGestureRecognizer.enabled = YES;
        return NO;
    }

    BOOL shouldFail = NO;
    UIScrollView *scrollView = [self.qyParm_presentable panScrollable];
    if (scrollView) {
        shouldFail = scrollView.contentOffset.y > -MAX(scrollView.contentInset.top, 0);

        if (self.isPresentedViewAnchored && shouldFail) {
            CGPoint location = [panGestureRecognizer locationInView:self.qyParm_presentedView];
            BOOL flag = CGRectContainsPoint(scrollView.frame, location) || scrollView.isScrolling;
            if (flag) {
                [self.qyParm_dragIndicatorView didChangeToState:HWIndicatorStateNormal];
            }
            return flag;
        } else {
            return NO;
        }

    } else {
        return NO;
    }

}

- (BOOL)shouldPrioritizePanGestureRecognizer:(UIPanGestureRecognizer *)recognizer {
    return recognizer.state == UIGestureRecognizerStateBegan && [[self qyParm_presentable] shouldPrioritizePanModalGestureRecognizer:recognizer];
}

- (void)respondToPanGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    [self.qyParm_presentable willRespondToPanModalGestureRecognizer:panGestureRecognizer];

    CGFloat yDisplacement = [panGestureRecognizer translationInView:self.qyParm_presentedView].y;

    if (self.qyParm_presentedView.frame.origin.y < self.qyParm_longFormYPosition) {
        yDisplacement = yDisplacement / 2;
    }

    id <HWPanModalPresentableHandlerDelegate> delegate = self.delegate;
    if ([delegate respondsToSelector:@selector(adjustPresentableYPos:)]) {
        [delegate adjustPresentableYPos:self.qyParm_presentedView.frame.origin.y + yDisplacement];
    }

    [panGestureRecognizer setTranslation:CGPointZero inView:self.qyParm_presentedView];
}

- (BOOL)isVelocityWithinSensitivityRange:(CGFloat)velocity {
    return (fabs(velocity) - (1000.00f * (1 - kSnapMovementSensitivity))) > 0;
}

- (CGFloat)nearestDistance:(CGFloat)position inDistances:(NSArray *)distances {

    if (distances.count <= 0) {
        return position;
    }

    NSMutableArray *tmpArr = [NSMutableArray arrayWithCapacity:distances.count];
    NSMutableDictionary *tmpDict = [NSMutableDictionary dictionaryWithCapacity:distances.count];

    [distances enumerateObjectsUsingBlock:^(id obj, NSUInteger idx, BOOL *stop) {
        NSNumber *number = obj;
        NSNumber *absValue = @(fabs(number.floatValue - position));
        [tmpArr addObject:absValue];
        tmpDict[absValue] = number;

    }];

    [tmpArr sortUsingSelector:@selector(compare:)];

    NSNumber *result = tmpDict[tmpArr.firstObject];
    return result.floatValue;
}

- (void)screenEdgeInteractiveAction:(UIPanGestureRecognizer *)gestureRecognizer {
}


- (void)handlePanGestureDidNotResponse:(UIPanGestureRecognizer *)panGestureRecognizer {
    switch (panGestureRecognizer.state) {
        case UIGestureRecognizerStateEnded:
        case UIGestureRecognizerStateCancelled:
        case UIGestureRecognizerStateFailed: {
            [self.qyParm_dragIndicatorView didChangeToState:HWIndicatorStateNormal];
            [self cancelInteractiveTransition];
        }
            break;
        default:
            break;
    }
    [panGestureRecognizer setTranslation:CGPointZero inView:panGestureRecognizer.view];
}

- (void)handlePanGestureBeginOrChanged:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint velocity = [panGestureRecognizer velocityInView:self.qyParm_presentedView];
    [self respondToPanGestureRecognizer:panGestureRecognizer];

    if (panGestureRecognizer.state == UIGestureRecognizerStateBegan) {
        if ([[self qyParm_presentable] presentingVCAnimationStyle] > PresentingViewControllerAnimationStyleNone &&
                velocity.y > 0 &&
                (self.qyParm_presentedView.frame.origin.y > self.qyParm_shortFormYPosition || HW_TWO_FLOAT_IS_EQUAL(self.qyParm_presentedView.frame.origin.y, self.qyParm_shortFormYPosition))) {
            [self dismissPresentable:YES mode:PanModalInteractiveModeDragDown];
        }
    }

    if (HW_TWO_FLOAT_IS_EQUAL(self.qyParm_presentedView.frame.origin.y, self.qyParm_anchoredYPosition) && self.qyParm_extendsPanScrolling) {
        [self.qyParm_presentable willTransitionToState:PresentationStateLong];
    }

    if (panGestureRecognizer.state == UIGestureRecognizerStateChanged) {
        if (velocity.y > 0) {
            [self.qyParm_dragIndicatorView didChangeToState:HWIndicatorStatePullDown];
        } else if (velocity.y < 0 && self.qyParm_presentedView.frame.origin.y <= self.qyParm_anchoredYPosition && !self.qyParm_extendsPanScrolling) {
            [self.qyParm_dragIndicatorView didChangeToState:HWIndicatorStateNormal];
        }
    }
}

- (void)handlePanGestureEnded:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint velocity = [panGestureRecognizer velocityInView:self.qyParm_presentedView];
    




    if ([self isVelocityWithinSensitivityRange:velocity.y]) {
        if (velocity.y < 0) {
            [self transitionToState:PresentationStateLong];
            [self cancelInteractiveTransition];
        } else if ((HW_TWO_FLOAT_IS_EQUAL([self nearestDistance:CGRectGetMinY(self.qyParm_presentedView.frame) inDistances:@[@(self.qyParm_longFormYPosition), @([self containerSize].height)]], self.qyParm_longFormYPosition) && CGRectGetMinY(self.qyParm_presentedView.frame) < self.qyParm_shortFormYPosition) ||
                ![self.qyParm_presentable allowsDragToDismiss]) {
            [self transitionToState:PresentationStateShort];
            [self cancelInteractiveTransition];
        } else {
            if ([self isBeingDismissed]) {
                [self finishInteractiveTransition];
            } else {
                [self dismissPresentable:NO mode:PanModalInteractiveModeNone];
            }
        }
    } else {
        CGFloat position = [self nearestDistance:CGRectGetMinY(self.qyParm_presentedView.frame) inDistances:@[@([self containerSize].height), @(self.qyParm_shortFormYPosition), @(self.qyParm_longFormYPosition)]];

        if (HW_TWO_FLOAT_IS_EQUAL(position, self.qyParm_longFormYPosition)) {
            [self transitionToState:PresentationStateLong];
            [self cancelInteractiveTransition];
        } else if (HW_TWO_FLOAT_IS_EQUAL(position, self.qyParm_shortFormYPosition) || ![self.qyParm_presentable allowsDragToDismiss]) {
            [self transitionToState:PresentationStateShort];
            [self cancelInteractiveTransition];
        } else {

            if ([self isBeingDismissed]) {
                [self finishInteractiveTransition];
            } else {
                [self dismissPresentable:NO mode:PanModalInteractiveModeNone];
            }
        }
    }
}


- (void)observeScrollable {
    UIScrollView *scrollView = [[self qyParm_presentable] panScrollable];
    if (!scrollView) {
        self.qyParm_observerToken = nil;
        return;
    }
    
    self.scrollViewYOffset = MAX(scrollView.contentOffset.y, -(MAX(scrollView.contentInset.top, 0)));
    self.qyParm_observerToken = [QYCLA_KeyValueObserver observeObject:scrollView keyPath:kScrollViewKVOContentOffsetKey target:self selector:@selector(didPanOnScrollViewChanged:) options:NSKeyValueObservingOptionOld];
}




- (void)trackScrolling:(UIScrollView *)scrollView {
    self.scrollViewYOffset = MAX(scrollView.contentOffset.y, -(MAX(scrollView.contentInset.top, 0)));
    scrollView.showsVerticalScrollIndicator = [[self qyParm_presentable] showsScrollableVerticalScrollIndicator];
}




- (void)haltScrolling:(UIScrollView *)scrollView {
    [scrollView setContentOffset:CGPointMake(0, self.scrollViewYOffset) animated:NO];
    scrollView.showsVerticalScrollIndicator = NO;
}

- (void)didPanOnScrollViewChanged:(NSDictionary<NSKeyValueChangeKey, id> *)change {

    UIScrollView *scrollView = [[self qyParm_presentable] panScrollable];
    if (!scrollView) return;
    
    if ((![self isBeingDismissed] && ![self isBeingPresented]) ||
        ([self isBeingDismissed] && [self isPresentedViewControllerInteractive])) {
        
        if (![self isPresentedViewAnchored] && scrollView.contentOffset.y > 0) {
            [self haltScrolling:scrollView];
        } else if ([scrollView isScrolling] || [self qyParm_isPresentedViewAnimating]) {

            if ([self isPresentedViewAnchored]) {
                [self trackScrolling:scrollView];
            } else {
                



                [self haltScrolling:scrollView];
            }
        } else {
            [self trackScrolling:scrollView];
        }

    } else {
        



         if ([self isBeingPresented]) {
             [self setScrollableContentOffset:scrollView.contentOffset animated:YES];
         }
    }
}


- (void)configureScrollViewInsets {

    if ([self.qyParm_presentable panScrollable] && ![self.qyParm_presentable panScrollable].isScrolling) {
        UIScrollView *scrollView = [self.qyParm_presentable panScrollable];
        scrollView.showsVerticalScrollIndicator = NO;
        scrollView.scrollEnabled = [self.qyParm_presentable isPanScrollEnabled];
        scrollView.scrollIndicatorInsets = [self.qyParm_presentable scrollIndicatorInsets];

        UIEdgeInsets insets1 = scrollView.contentInset;
        CGFloat bottomLayoutOffset = [UIApplication sharedApplication].keyWindow.rootViewController.bottomLayoutGuide.length;
        



        if (HW_FLOAT_IS_ZERO(insets1.bottom) || insets1.bottom < bottomLayoutOffset) {
            
            insets1.bottom = bottomLayoutOffset;
            scrollView.contentInset = insets1;
        }
        
        if (@available(iOS 11.0, *)) {
            scrollView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        } else {
        }
    }
}

- (void)setScrollableContentOffset:(CGPoint)offset animated:(BOOL)animated {
    if (![self.qyParm_presentable panScrollable]) return;

    UIScrollView *scrollView = [self.qyParm_presentable panScrollable];
    [self.qyParm_observerToken unObserver];

    [scrollView setContentOffset:offset animated:animated];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t) ((animated ? 0.30 : 0.1) * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{

        [self trackScrolling:scrollView];
        [self observeScrollable];
    });

}


- (void)configureViewLayout {

    if ([self.qyParm_presentable isKindOfClass:UIViewController.class]) {
        UIViewController<HWPanModalPresentable> *layoutPresentable = (UIViewController<HWPanModalPresentable> *) self.qyParm_presentable;
        self.qyParm_shortFormYPosition = layoutPresentable.qyParm_shortFormYPos;
        self.qyParm_longFormYPosition = layoutPresentable.qyParm_longFormYPos;
        self.qyParm_anchorModalToLongForm = [layoutPresentable qyParm_anchorModalToLongForm];
        self.qyParm_extendsPanScrolling = [layoutPresentable allowsExtendedPanScrolling];
    } else if ([self.qyParm_presentable isKindOfClass:QYCLA_HWPanModalContentView.class]) {
        QYCLA_HWPanModalContentView<HWPanModalPresentable> *layoutPresentable = (QYCLA_HWPanModalContentView<HWPanModalPresentable> *) self.qyParm_presentable;
        self.qyParm_shortFormYPosition = layoutPresentable.qyParm_shortFormYPos;
        self.qyParm_longFormYPosition = layoutPresentable.qyParm_longFormYPos;
        self.qyParm_anchorModalToLongForm = [layoutPresentable qyParm_anchorModalToLongForm];
        self.qyParm_extendsPanScrolling = [layoutPresentable allowsExtendedPanScrolling];
    }

}





- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer {
    if ([gestureRecognizer isKindOfClass:UIPanGestureRecognizer.class]) {
        return [otherGestureRecognizer isKindOfClass:UIPanGestureRecognizer.class];
    }
    return NO;
}




- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer {
    if (gestureRecognizer == self.qyParm_screenEdgeGestureRecognizer && [otherGestureRecognizer isKindOfClass:UIPanGestureRecognizer.class]) {
        return YES;
    }
    return NO;
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    if (gestureRecognizer == self.qyParm_screenEdgeGestureRecognizer) {
        CGPoint velocity = [self.qyParm_screenEdgeGestureRecognizer velocityInView:self.qyParm_screenEdgeGestureRecognizer.view];

        if (velocity.x <= 0 || HW_TWO_FLOAT_IS_EQUAL(velocity.x, 0)) {
            return NO;
        }

        CGPoint location = [self.qyParm_screenEdgeGestureRecognizer locationInView:self.qyParm_screenEdgeGestureRecognizer.view];
        CGFloat thresholdDistance = [[self qyParm_presentable] maxAllowedDistanceToLeftScreenEdgeForPanInteraction];
        if (thresholdDistance > 0 && location.x > thresholdDistance) {
            return NO;
        }

        if (velocity.x > 0 && HW_TWO_FLOAT_IS_EQUAL(velocity.y, 0)) {
            return YES;
        }

        if (velocity.x > 0 && velocity.x / fabs(velocity.y) > 2) {
            return YES;
        }
        return NO;
    }

    return YES;
}


- (void)addKeyboardObserver {
    if ([self.qyParm_presentable isAutoHandleKeyboardEnabled]) {
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillShow:) name:UIKeyboardWillShowNotification object:nil];
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillHide:) name:UIKeyboardWillHideNotification object:nil];
    }
}

- (void)removeKeyboardObserver {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)keyboardWillShow:(NSNotification *)notification {
    UIView<UIKeyInput> *currentInput = [self findCurrentTextInputInView:self.qyParm_presentedView];

    if (!currentInput)
        return;

    self.qyParm_keyboardInfo = notification.userInfo;
    [self updatePanContainerFrameForKeyboard];
}

- (void)keyboardWillHide:(NSNotification *)notification {
    self.qyParm_keyboardInfo = nil;

    NSTimeInterval duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];
    UIViewAnimationCurve curve = (UIViewAnimationCurve) [notification.userInfo[UIKeyboardAnimationCurveUserInfoKey] integerValue];

    [UIView beginAnimations:nil context:nil];
    [UIView setAnimationBeginsFromCurrentState:YES];
    [UIView setAnimationCurve:curve];
    [UIView setAnimationDuration:duration];

    self.qyParm_presentedView.transform = CGAffineTransformIdentity;

    [UIView commitAnimations];
}

- (void)updatePanContainerFrameForKeyboard {
    if (!self.qyParm_keyboardInfo)
        return;

    UIView<UIKeyInput> *textInput = [self findCurrentTextInputInView:self.qyParm_presentedView];
    if (!textInput)
        return;

    CGAffineTransform lastTransform = self.qyParm_presentedView.transform;
    self.qyParm_presentedView.transform = CGAffineTransformIdentity;

    CGFloat textViewBottomY = [textInput convertRect:textInput.bounds toView:self.qyParm_presentedView].origin.y + textInput.qyParm_hw_height;
    CGFloat keyboardHeight = [self.qyParm_keyboardInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue].size.height;

    CGFloat offsetY = 0;
    CGFloat top = [self.qyParm_presentable keyboardOffsetFromInputView];
    offsetY = self.qyParm_presentedView.qyParm_hw_height - (keyboardHeight + top + textViewBottomY + self.qyParm_presentedView.qyParm_hw_top);

    NSTimeInterval duration = [self.qyParm_keyboardInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];
    UIViewAnimationCurve curve = (UIViewAnimationCurve) [self.qyParm_keyboardInfo[UIKeyboardAnimationCurveUserInfoKey] intValue];

    self.qyParm_presentedView.transform = lastTransform;
    [UIView beginAnimations:nil context:NULL];
    [UIView setAnimationBeginsFromCurrentState:YES];
    [UIView setAnimationCurve:curve];
    [UIView setAnimationDuration:duration];

    self.qyParm_presentedView.transform = CGAffineTransformMakeTranslation(0, offsetY);

    [UIView commitAnimations];
}

- (UIView <UIKeyInput> *)findCurrentTextInputInView:(UIView *)view {
    if ([view conformsToProtocol:@protocol(UIKeyInput)] && view.isFirstResponder) {
        if ([view isKindOfClass:NSClassFromString(kHMD("UIWebBrowserView"))] || [view isKindOfClass:NSClassFromString(kHMD("WKContentView"))]) {

            return nil;
        }
        return (UIView <UIKeyInput> *) view;
    }

    for (UIView *subview in view.subviews) {
        UIView <UIKeyInput> *inputInView = [self findCurrentTextInputInView:subview];
        if (inputInView) {
            return inputInView;
        }
    }
    return nil;
}


- (void)transitionToState:(PresentationState)state {

    id <HWPanModalPresentableHandlerDelegate> delegate = self.delegate;
    if ([delegate respondsToSelector:@selector(presentableTransitionToState:)]) {
        [delegate presentableTransitionToState:state];
    }
}

- (void)cancelInteractiveTransition {
    id <HWPanModalPresentableHandlerDelegate> delegate = self.delegate;
    if ([delegate respondsToSelector:@selector(cancelInteractiveTransition)]) {
        [delegate cancelInteractiveTransition];
    }
}

- (void)finishInteractiveTransition {
    id <HWPanModalPresentableHandlerDelegate> delegate = self.delegate;
    if ([delegate respondsToSelector:@selector(finishInteractiveTransition)]) {
        [delegate finishInteractiveTransition];
    }
}

- (void)dismissPresentable:(BOOL)isInteractive mode:(PanModalInteractiveMode)mode {
    id <HWPanModalPresentableHandlerDelegate> delegate = self.delegate;
    if ([delegate respondsToSelector:@selector(dismiss:mode:)]) {
        [delegate dismiss:isInteractive mode:mode];
    }
}


- (BOOL)isPresentedViewAnchored {
    if (self.dataSource && [self.dataSource respondsToSelector:@selector(isPresentedViewAnchored)]) {
        return [self.dataSource isPresentedViewAnchored];
    }

    return NO;
}

- (BOOL)isBeingDismissed {
    if (self.dataSource && [self.dataSource respondsToSelector:@selector(isBeingDismissed)]) {
        return [self.dataSource isBeingDismissed];
    }
    return NO;
}

- (BOOL)isBeingPresented {
    if (self.dataSource && [self.dataSource respondsToSelector:@selector(isBeingPresented)]) {
        return [self.dataSource isBeingPresented];
    }
    return NO;
}

- (BOOL)isPresentedViewControllerInteractive {
    if (self.dataSource && [self.dataSource respondsToSelector:@selector(isPresentedControllerInteractive)]) {
        return [self.dataSource isPresentedControllerInteractive];
    }
    return NO;
}

- (BOOL)qyParm_isPresentedViewAnimating {
    if (self.dataSource && [self.dataSource respondsToSelector:@selector(isFormPositionAnimating)]) {
        [self.dataSource isFormPositionAnimating];
    }
    return NO;
}

- (CGSize)containerSize {
    if (self.dataSource && [self.dataSource respondsToSelector:@selector(containerSize)]) {
        return [self.dataSource containerSize];
    }

    return CGSizeZero;
}


- (UIPanGestureRecognizer *)panGestureRecognizer {
    if (!_panGestureRecognizer) {
        _panGestureRecognizer = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(didPanOnView:)];
        _panGestureRecognizer.minimumNumberOfTouches = 1;
        _panGestureRecognizer.maximumNumberOfTouches = 1;
        _panGestureRecognizer.delegate = self;
    }
    return _panGestureRecognizer;
}

- (UIPanGestureRecognizer *)qyParm_screenEdgeGestureRecognizer {
    if (!_qyParm_screenEdgeGestureRecognizer) {
        _qyParm_screenEdgeGestureRecognizer = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(screenEdgeInteractiveAction:)];
        _qyParm_screenEdgeGestureRecognizer.minimumNumberOfTouches = 1;
        _qyParm_screenEdgeGestureRecognizer.maximumNumberOfTouches = 1;
        _qyParm_screenEdgeGestureRecognizer.delegate = self;
    }

    return _qyParm_screenEdgeGestureRecognizer;
}

- (CGFloat)qyParm_anchoredYPosition {
    CGFloat defaultTopOffset = [self.qyParm_presentable topOffset];
    return self.qyParm_anchorModalToLongForm ? self.qyParm_longFormYPosition : defaultTopOffset;
}


- (void)dealloc {
    [self removeKeyboardObserver];
}

@end
