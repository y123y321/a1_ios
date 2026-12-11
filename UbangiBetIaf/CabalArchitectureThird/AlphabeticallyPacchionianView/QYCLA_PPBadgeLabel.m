




#import "QYCLA_PPBadgeLabel.h"
#import "UIView+NewTT_PPBadgeView.h"

@interface QYCLA_PPBadgeLabel ()

@end

@implementation QYCLA_PPBadgeLabel

+ (instancetype)defaultBadgeLabel
{
    return [[QYCLA_PPBadgeLabel alloc] initWithFrame:CGRectMake(0, 0, 18, 18)];
}

- (instancetype)initWithFrame:(CGRect)frame
{
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI
{
    self.textColor = [UIColor whiteColor];
    self.font = [UIFont systemFontOfSize:13];
    self.textAlignment = NSTextAlignmentCenter;
    self.layer.cornerRadius = self.qyParm_p_height * 0.5;
    self.layer.masksToBounds = YES;
    
    self.backgroundColor = [UIColor colorWithRed:1.00 green:0.17 blue:0.15 alpha:1.00];
}

- (void)setText:(NSString *)text
{
    [super setText:text];
    
    CGFloat stringWidth = [self widthForString:text font:self.font height:self.qyParm_p_height];
    if (self.qyParm_p_height > stringWidth + self.qyParm_p_height*10/18) {
        self.qyParm_p_width = self.qyParm_p_height;
        return;
    }
    self.qyParm_p_width = self.qyParm_p_height*5/18/*left*/ + stringWidth + self.qyParm_p_height*5/18/*right*/;
}

- (CGFloat)widthForString:(NSString *)string font:(UIFont *)font height:(CGFloat)height
{
    CGRect rect = [string boundingRectWithSize:CGSizeMake(CGFLOAT_MAX,height) options:NSStringDrawingUsesLineFragmentOrigin|NSStringDrawingUsesFontLeading attributes:@{NSFontAttributeName:font} context:nil];
    return rect.size.width;
}

@end
