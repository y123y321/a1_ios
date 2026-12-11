
typedef NS_ENUM(NSInteger, WTRippleType) {
    WTRippleTypeLine,
    WTRippleTypeRing,
    WTRippleTypeCircle,
    WTRippleTypeMixed,
};

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_RippleView : UIView
@property (nonatomic, assign) CGFloat qyParm_buttonWithAndHeight;
@property (nonatomic, assign) CGFloat qyParm_spreadWidth;
@property (nonatomic, copy) void (^qyParm_buttonClickBlock)(void);
@property (nonatomic, strong) UIColor *strokeColor;



- (void)showWithRippleType:(WTRippleType)type;

- (void)qyFunc_hideAnimation;



- (void)qyFunc_removeFromParentView;
@end

NS_ASSUME_NONNULL_END
