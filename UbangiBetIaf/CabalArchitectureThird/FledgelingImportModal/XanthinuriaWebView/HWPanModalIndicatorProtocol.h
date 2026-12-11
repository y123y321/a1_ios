
typedef NS_ENUM(NSUInteger, HWIndicatorState) {
    HWIndicatorStateNormal NS_SWIFT_NAME(normal),     
    HWIndicatorStatePullDown NS_SWIFT_NAME(pull),   
};

static CGFloat const kIndicatorYOffset = 5;

@protocol HWPanModalIndicatorProtocol <NSObject>




- (void)didChangeToState:(HWIndicatorState)state;




- (CGSize)indicatorSize;




- (void)setupSubviews;

@end

