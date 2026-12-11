
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "HWPanModalHeight.h"
#import "HWPresentingVCAnimatedTransitioning.h"
#import "HWPanModalIndicatorProtocol.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, PresentationState) {
	PresentationStateShort NS_SWIFT_NAME(short),
	PresentationStateLong NS_SWIFT_NAME(long),
};

typedef NS_ENUM(NSInteger, PresentingViewControllerAnimationStyle) {
    PresentingViewControllerAnimationStyleNone NS_SWIFT_NAME(none),
    PresentingViewControllerAnimationStylePageSheet NS_SWIFT_NAME(pageSheet),
    PresentingViewControllerAnimationStyleShoppingCart NS_SWIFT_NAME(shoppingCart),
    PresentingViewControllerAnimationStyleCustom NS_SWIFT_NAME(custom),
};




@protocol HWPanModalPresentable <NSObject>





- (nullable UIScrollView *)panScrollable;




- (BOOL)isPanScrollEnabled;




- (UIEdgeInsets)scrollIndicatorInsets;




- (BOOL)showsScrollableVerticalScrollIndicator;




- (BOOL)allowsExtendedPanScrolling;





- (CGFloat)topOffset;




- (PanModalHeight)shortFormHeight;




- (PanModalHeight)longFormHeight;




- (PresentationState)originPresentationState;





- (CGFloat)springDamping;




- (NSTimeInterval)transitionDuration;




- (NSTimeInterval)dismissalDuration;




- (UIViewAnimationOptions)transitionAnimationOptions;





- (CGFloat)backgroundAlpha;




- (CGFloat)backgroundBlurRadius;




- (nonnull UIColor *)backgroundBlurColor;





- (BOOL)qyParm_anchorModalToLongForm;




- (BOOL)allowsTapBackgroundToDismiss;





- (BOOL)allowsDragToDismiss;




- (BOOL)isUserInteractionEnabled;




- (BOOL)isHapticFeedbackEnabled;




- (BOOL)allowsTouchEventsPassingThroughTransitionView;





- (BOOL)allowScreenEdgeInteractive;




- (CGFloat)maxAllowedDistanceToLeftScreenEdgeForPanInteraction;





- (PresentingViewControllerAnimationStyle)presentingVCAnimationStyle;




- (nullable id<HWPresentingViewControllerAnimatedTransitioning>)customPresentingVCAnimation;





- (BOOL)shouldRoundTopCorners;




- (CGFloat)cornerRadius;




- (HWPanModalShadow)contentShadow;





- (BOOL)showDragIndicator;




- (__kindof UIView<HWPanModalIndicatorProtocol> * _Nullable)customIndicatorView;





- (BOOL)isAutoHandleKeyboardEnabled;




- (CGFloat)keyboardOffsetFromInputView;






- (BOOL)shouldRespondToPanModalGestureRecognizer:(nonnull UIPanGestureRecognizer *)panGestureRecognizer;




- (void)willRespondToPanModalGestureRecognizer:(nonnull UIPanGestureRecognizer *)panGestureRecognizer;




- (BOOL)shouldPrioritizePanModalGestureRecognizer:(nonnull UIPanGestureRecognizer *)panGestureRecognizer;




- (void)panModalGestureRecognizer:(nonnull UIPanGestureRecognizer *)panGestureRecognizer dismissPercent:(CGFloat)qyParm_percent;




- (BOOL)shouldTransitionToState:(PresentationState)state;




- (void)willTransitionToState:(PresentationState)state;




- (void)panModalWillDismiss;




- (void)panModalDidDismissed;





- (BOOL)shouldAnimatePresentingVC DEPRECATED_MSG_ATTRIBUTE("This qyParm_api has been marked as DEPRECATED on version 0.3.6, please use `- (PresentingViewControllerAnimationStyle)presentingVCAnimationStyle` replaced.");

@end

NS_ASSUME_NONNULL_END

