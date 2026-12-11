




#import <UIKit/UIKit.h>

@class QYCLA_PPBadgeLabel;
@interface UIBarButtonItem (PPBadgeView)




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
