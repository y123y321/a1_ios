




#import "UITabBarItem+NewTT_PPBadgeView.h"
#import "UIView+NewTT_PPBadgeView.h"

@implementation UITabBarItem (PPBadgeView)

- (void)pp_addBadgeWithText:(NSString *)text
{
    [[self bottomView] pp_addBadgeWithText:text];
    [[self bottomView] pp_moveBadgeWithX:4 Y:3]; 
}

- (void)pp_addBadgeWithNumber:(NSInteger)number
{
    [[self bottomView] pp_addBadgeWithNumber:number];
    [[self bottomView] pp_moveBadgeWithX:4 Y:3];
}

- (void)pp_addDotWithColor:(UIColor *)color
{
    [[self bottomView] pp_addDotWithColor:color];
}

- (void)pp_setBadgeHeightPoints:(CGFloat)points
{
    [[self bottomView] pp_setBadgeHeightPoints:points];
}

- (void)pp_moveBadgeWithX:(CGFloat)x Y:(CGFloat)y
{
    [[self bottomView] pp_moveBadgeWithX:x Y:y];
}

- (void)pp_setBadgeLabelAttributes:(void(^)(QYCLA_PPBadgeLabel *qyParm_badgeLabel))attributes
{
    [[self bottomView] pp_setBadgeLabelAttributes:attributes];
}

- (void)pp_showBadge
{
    [[self bottomView] pp_showBadge];
}

- (void)pp_hiddenBadge
{
    [[self bottomView] pp_hiddenBadge];
}

- (void)pp_increase
{
    [[self bottomView] pp_increase];
}

- (void)pp_increaseBy:(NSInteger)number
{
    [[self bottomView] pp_increaseBy:number];
}

- (void)pp_decrease
{
    [[self bottomView] pp_decrease];
}

- (void)pp_decreaseBy:(NSInteger)number
{
    [[self bottomView] pp_decreaseBy:number];
}


- (UIView *)bottomView
{
    UIView *tabBarButton = [self valueForKey:kHMD("_view")];

    for (UIView *subView in tabBarButton.subviews) {
        if ([NSStringFromClass(subView.superclass) isEqualToString:kHMD("UIImageView")]) {

            return subView;
        }
    }
    return tabBarButton;
}

@end
