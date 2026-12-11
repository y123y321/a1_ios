//
//  UIColor+LSAdd.m
//  Saving
//
//  Created by Lee on 2021/8/2.
//

#import "UIColor+LSAdd.h"

@implementation UIColor (LSAdd)

// 默认alpha值为1
+ (UIColor *)ls_colorWithHexString:(NSString *)color
{
    return [self ls_colorWithHexString:color alpha:1.0f];
}


+ (UIColor *)ls_colorWithHexString:(NSString *)color alpha:(CGFloat)alpha
{
    //删除字符串中的空格
    NSString *cString = [[color stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] uppercaseString];
    // String should be 6 or 8 characters
    if ([cString length] < 6)
    {
        return [UIColor clearColor];
    }
    // strip 0X if it appears
    //如果是0x开头的，那么截取字符串，字符串从索引为2的位置开始，一直到末尾
    if ([cString hasPrefix:@"0X"])
    {
        cString = [cString substringFromIndex:2];
    }
    //如果是#开头的，那么截取字符串，字符串从索引为1的位置开始，一直到末尾
    if ([cString hasPrefix:@"#"])
    {
        cString = [cString substringFromIndex:1];
    }
    if ([cString length] != 6)
    {
        return [UIColor clearColor];
    }
    
    // Separate into r, g, b substrings
    NSRange range;
    range.location = 0;
    range.length = 2;
    //r
    NSString *rString = [cString substringWithRange:range];
    //g
    range.location = 2;
    NSString *gString = [cString substringWithRange:range];
    //b
    range.location = 4;
    NSString *bString = [cString substringWithRange:range];
    
    // Scan values
    unsigned int r, g, b;
    [[NSScanner scannerWithString:rString] scanHexInt:&r];
    [[NSScanner scannerWithString:gString] scanHexInt:&g];
    [[NSScanner scannerWithString:bString] scanHexInt:&b];
    return [UIColor colorWithRed:((float)r / 255.0f) green:((float)g / 255.0f) blue:((float)b / 255.0f) alpha:alpha];
}

@end

@implementation UIColor (Config)

+(UIColor *)ls_theme{
    return [self ls_themeAlpha:1.0];
}

+(UIColor *)ls_themeAlpha:(CGFloat)alpha{
    return [self ls_colorWithHexString:@"#7B71FF" alpha:alpha];
}

+(UIColor *)ls_orange{
    return [self ls_colorWithHexString:@"#F49E46" alpha:1.0];
}

+(UIColor *)ls_black{
    return [self ls_blackAlpha:1.0];
}

+(UIColor *)ls_blackAlpha:(CGFloat)alpha{
    return [self ls_colorWithHexString:@"#000000" alpha:alpha];
}

+(UIColor *)ls_gray{
    return [self ls_colorWithHexString:@"#959BAA"];
}

+ (UIColor *)ls_white{
    return [self ls_colorWithHexString:@"#FFFFFF"];
}

+(UIColor *)ls_whiteAlpha:(CGFloat)alpha{
    return [self ls_colorWithHexString:@"#FFFFFF" alpha:alpha];
}

+ (UIColor *)ls_blue{
    return [self ls_blueAlpha:1.0];
}

+(UIColor *)ls_blueAlpha:(CGFloat)alpha{
    return [self ls_colorWithHexString:@"#5490FF" alpha:alpha];
}

+ (UIColor *)ls_red{
    return [self ls_redAlpha:1.0];
}

+(UIColor *)ls_redAlpha:(CGFloat)alpha{
    return [self ls_colorWithHexString:@"#FC5151" alpha:alpha];
}

+ (UIColor *)ls_green{
    return [self ls_greenAlpha:1.0];
}

+(UIColor *)ls_greenAlpha:(CGFloat)alpha{
    return [self ls_colorWithHexString:@"#1AD874" alpha:alpha];
}

+(UIColor *)ls_pink{
    return [self ls_colorWithHexString:@"#FF81C6" alpha:1];
}

+(UIColor *)ls_lightBlue{
    return [self ls_colorWithHexString:@"#3ECFFF" alpha:1];
}

+(UIColor *)ls_yellow{
    return [self ls_colorWithHexString:@"#FFBD0E"];
}

+(UIColor *)ls_line{
    return [self ls_colorWithHexString:@"#F1F1F2"];
}

+(UIColor *)ls_lineDC{
    return [self ls_colorWithHexString:@"#DCDCDE"];
}

+(UIColor *)ls_lightBackground{
    return [self ls_colorWithHexString:@"#F6F7F9"];
}

+ (UIColor *)ls_background{
    return [self ls_colorWithHexString:@"#F8F8F8"];
}

+(UIColor *)ls_textDark{
    return [self ls_colorWithHexString:@"#333333"];
}
+(UIColor *)ls_textDark:(CGFloat)alpha{
    return [self ls_colorWithHexString:@"#333333" alpha:alpha];
}

+ (UIColor *)ls_textLight{
    return [self ls_colorWithHexString:@"#AAAAB7"];
}

+ (UIColor *)ls_textNormal{
    return [self ls_colorWithHexString:@"#818086"];
}
+ (UIColor *)ls_dot{
    return [self ls_colorWithHexString:@"#E7E8E9"];
}
@end

