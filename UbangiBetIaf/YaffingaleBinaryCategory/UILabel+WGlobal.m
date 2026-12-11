
#import "UILabel+WGlobal.h"

@implementation UILabel (WGlobal)


+ (UILabel *)newLabByColor:(UIColor *)color font:(UIFont *)font{
    UILabel *lab = [UILabel new];
    lab.textColor = color;
    lab.font = font;
    return lab;
}

@end
