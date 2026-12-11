
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_AmplitudeView : UIView

@property (nonatomic, assign) CGSize qyParm_amplitudeSize;
@property (nonatomic, assign) CGPoint qyParm_amplitudePosition;
@property (nonatomic, assign) CGPoint qyParm_amplitudeAnchorPoint;
@property (nonatomic, assign) NSInteger qyParm_amplitudeCount;
@property (nonatomic, assign) NSInteger qyParm_amplitudeInstanceWidth;
@property (nonatomic, assign) CGFloat qyParm_amplitudeCornerRadius;
@property (nonatomic, strong) UIColor *qyParm_amplitudeColor;
@property (nonatomic, strong) NSArray <UIColor *>*qyParm_amplitudeColors;

- (void)qyFunc_showAnimation;

- (void)qyFunc_removeAnimation;

@end

NS_ASSUME_NONNULL_END
