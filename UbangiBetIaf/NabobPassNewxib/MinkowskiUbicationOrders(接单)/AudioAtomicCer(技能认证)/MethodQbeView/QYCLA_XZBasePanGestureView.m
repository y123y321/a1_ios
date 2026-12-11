
#import "QYCLA_XZBasePanGestureView.h"


@interface QYCLA_XZBasePanGestureView ()

@end

@implementation QYCLA_XZBasePanGestureView



- (PanModalHeight)shortFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(220));
}

- (PresentationState)originPresentationState {
    return PresentationStateShort;
}

- (BOOL)shouldRoundTopCorners {
    return YES;
}
- (CGFloat)topOffset {
    return kHeight - kScaleWidth(220 + 30);
}

- (BOOL)isHapticFeedbackEnabled {
    return YES;
}

- (CGFloat)springDamping {
    return 0.618;
}




@end
