




#ifndef kSystemVersion
#define kSystemVersion [UIDevice currentDevice].systemVersion.doubleValue
#endif

#import <UIKit/UIKit.h>

@class QYCLA_PPBadgeLabel;
@interface UIView (PPBadgeView)




- (void)pp_addBadgeWithText:(NSString *)text;




- (void)pp_addBadgeWithNumber:(NSInteger)number;




- (void)pp_addDotWithColor:(UIColor *)color;




- (void)pp_setBadgeHeightPoints:(CGFloat)points;




- (void)pp_moveBadgeWithX:(CGFloat)x Y:(CGFloat)y;




- (void)pp_setBadgeLabelAttributes:(void(^)(QYCLA_PPBadgeLabel *qyParm_badgeLabel))attributes;

- (void)pp_showBadge;

- (void)pp_hiddenBadge;

- (void)pp_increase;
- (void)pp_increaseBy:(NSInteger)number;
- (void)pp_decrease;
- (void)pp_decreaseBy:(NSInteger)number;

@end


@interface UIView (Frame)
@property (nonatomic, assign) CGFloat qyParm_p_x;
@property (nonatomic, assign) CGFloat qyParm_p_y;
@property (nonatomic, assign) CGFloat qyParm_p_right;
@property (nonatomic, assign) CGFloat qyParm_p_bottom;
@property (nonatomic, assign) CGFloat qyParm_p_width;
@property (nonatomic, assign) CGFloat qyParm_p_height;
@property (nonatomic, assign) CGFloat qyParm_p_centerX;
@property (nonatomic, assign) CGFloat qyParm_p_centerY;
@end

