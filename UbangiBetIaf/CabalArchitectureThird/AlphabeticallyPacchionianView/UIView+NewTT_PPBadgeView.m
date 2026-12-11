




#import "UIView+NewTT_PPBadgeView.h"
#import "QYCLA_PPBadgeLabel.h"
#import <objc/runtime.h>

static NSString *const kBadgeLabel = @"kBadgeLabel";

@interface UIView ()

@property (nonatomic, strong) QYCLA_PPBadgeLabel *qyParm_badgeLabel;

@end

@implementation UIView (PPBadgeView)

- (void)pp_addBadgeWithText:(NSString *)text
{
    [self lazyLoadBadgeLabel];
    [self pp_showBadge];
    self.qyParm_badgeLabel.text = text;
}

- (void)pp_addBadgeWithNumber:(NSInteger)number
{
    if (number <= 0) {
        [self pp_addBadgeWithText:@"0"];

        [self pp_hiddenBadge];
        return;
    }
    [self pp_addBadgeWithText:[NSString stringWithFormat:kHMD("%ld"),number]];

}

- (void)pp_addDotWithColor:(UIColor *)color
{
    if (color == nil) {
        [self pp_hiddenBadge];
        return;
    }
    
    [self pp_addBadgeWithText:nil];
    [self pp_setBadgeHeightPoints:8];
    if (color) {
        self.qyParm_badgeLabel.backgroundColor = color;
    }
}

- (void)pp_moveBadgeWithX:(CGFloat)x Y:(CGFloat)y
{
    [self lazyLoadBadgeLabel];
    
    /**
     self.qyParm_badgeLabel.center = CGPointMake(self.qyParm_p_width+x, y);
     
     如果通过badge的center来调整其在父视图的位置, 在给badge赋值不同长度的内容时
     会导致badge会以中心点向两边调整其自身宽度,如果badge过长会遮挡部分父视图, 所以
     正确的方式是以badge的x坐标为起点,其宽度向x轴正方向增加/x轴负方向减少
     */
    self.qyParm_badgeLabel.qyParm_p_x = (self.qyParm_p_width - self.qyParm_badgeLabel.qyParm_p_height*0.5)/*badge的x坐标*/ + x;
    self.qyParm_badgeLabel.qyParm_p_y = -self.qyParm_badgeLabel.qyParm_p_height*0.5/*badge的y坐标*/ + y;
}

- (void)pp_setBadgeLabelAttributes:(void (^)(QYCLA_PPBadgeLabel *))qyParm_badgeLabel
{
    [self lazyLoadBadgeLabel];
    qyParm_badgeLabel ? qyParm_badgeLabel(self.qyParm_badgeLabel) : nil;
}

- (void)pp_setBadgeHeightPoints:(CGFloat)points
{
    CGFloat scale = points/self.qyParm_badgeLabel.qyParm_p_height;
    self.qyParm_badgeLabel.transform = CGAffineTransformScale(self.qyParm_badgeLabel.transform, scale, scale);
}

- (void)pp_showBadge
{
    self.qyParm_badgeLabel.hidden = NO;
}

- (void)pp_hiddenBadge
{
    self.qyParm_badgeLabel.hidden = YES;
}

- (void)pp_increase
{
    [self pp_increaseBy:1];
}

- (void)pp_increaseBy:(NSInteger)number
{
    NSInteger result = self.qyParm_badgeLabel.text.integerValue + number;
    if (result > 0) {
        [self pp_showBadge];
    }
    self.qyParm_badgeLabel.text = [NSString stringWithFormat:kHMD("%ld"),result];

}

- (void)pp_decrease
{
    [self pp_decreaseBy:1];
}

- (void)pp_decreaseBy:(NSInteger)number
{
    NSInteger result = self.qyParm_badgeLabel.text.integerValue - number;
    if (result <= 0) {
        [self pp_hiddenBadge];
        self.qyParm_badgeLabel.text = @"0";

        return;
    }
    self.qyParm_badgeLabel.text = [NSString stringWithFormat:kHMD("%ld"),result];

}

- (void)lazyLoadBadgeLabel
{
    if (!self.qyParm_badgeLabel) {
        self.qyParm_badgeLabel = [QYCLA_PPBadgeLabel defaultBadgeLabel];
        self.qyParm_badgeLabel.center = CGPointMake(self.qyParm_p_width, 0);
        [self addSubview:self.qyParm_badgeLabel];
        [self bringSubviewToFront:self.qyParm_badgeLabel];
    }
}

- (QYCLA_PPBadgeLabel *)qyParm_badgeLabel
{
    return objc_getAssociatedObject(self, &kBadgeLabel);
}

- (void)setQyParm_badgeLabel:(QYCLA_PPBadgeLabel *)qyParm_badgeLabel
{
    objc_setAssociatedObject(self, &kBadgeLabel, qyParm_badgeLabel, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@end


@implementation UIView (Frame)

- (CGFloat)qyParm_p_x
{
    return self.frame.origin.x;
}
- (void)setQyParm_p_x:(CGFloat)qyParm_p_x
{
    CGRect frame = self.frame;
    frame.origin.x = qyParm_p_x;
    self.frame = frame;
}

- (CGFloat)qyParm_p_y
{
    return self.frame.origin.y;
}
- (void)setQyParm_p_y:(CGFloat)qyParm_p_y
{
    CGRect frame = self.frame;
    frame.origin.y = qyParm_p_y;
    self.frame = frame;
}

- (CGFloat)qyParm_p_right
{
    return self.frame.origin.x + self.frame.size.width;
}
- (void)setQyParm_p_right:(CGFloat)qyParm_p_right
{
    CGRect frame = self.frame;
    frame.origin.x = qyParm_p_right - frame.size.width;
    self.frame = frame;
}

- (CGFloat)qyParm_p_bottom
{
    return self.frame.origin.y + self.frame.size.height;
}
- (void)setQyParm_p_bottom:(CGFloat)qyParm_p_bottom
{
    CGRect frame = self.frame;
    frame.origin.y = qyParm_p_bottom - frame.size.height;
    self.frame = frame;
}

- (CGFloat)qyParm_p_width
{
    return self.frame.size.width;
}
- (void)setQyParm_p_width:(CGFloat)qyParm_p_width
{
    CGRect frame = self.frame;
    frame.size.width = qyParm_p_width;
    self.frame = frame;
}

- (CGFloat)qyParm_p_height
{
    return self.frame.size.height;
}
- (void)setQyParm_p_height:(CGFloat)qyParm_p_height
{
    CGRect frame = self.frame;
    frame.size.height = qyParm_p_height;
    self.frame = frame;
}

- (CGFloat)qyParm_p_centerX
{
    return self.center.x;
}
- (void)setQyParm_p_centerX:(CGFloat)qyParm_p_centerX
{
    self.center = CGPointMake(qyParm_p_centerX, self.center.y);
}

- (CGFloat)qyParm_p_centerY
{
    return self.center.y;
}
- (void)setQyParm_p_centerY:(CGFloat)qyParm_p_centerY
{
    self.center = CGPointMake(self.center.x, qyParm_p_centerY);
}
@end
