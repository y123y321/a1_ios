//
//  UIColor+LSAdd.h
//  Saving
//
//  Created by Lee on 2021/8/2.
//

#import <UIKit/UIKit.h>


NS_ASSUME_NONNULL_BEGIN

@interface UIColor (LSAdd)

/// 默认alpha值为1
+ (UIColor *)ls_colorWithHexString:(NSString *)color;

+ (UIColor *)ls_colorWithHexString:(NSString *)color alpha:(CGFloat)alpha;

@end

@interface UIColor (Config)

/// 主题色
+(UIColor *)ls_theme;

+(UIColor *)ls_themeAlpha:(CGFloat)alpha;

+(UIColor *)ls_orange;

+(UIColor *)ls_black;

+(UIColor *)ls_blackAlpha:(CGFloat)alpha;

+(UIColor *)ls_gray;

+(UIColor *)ls_white;

+(UIColor *)ls_whiteAlpha:(CGFloat)alpha;

+(UIColor *)ls_blue;

+(UIColor *)ls_blueAlpha:(CGFloat)alpha;

+(UIColor *)ls_red;

+(UIColor *)ls_redAlpha:(CGFloat)alpha;

+(UIColor *)ls_green;

+(UIColor *)ls_greenAlpha:(CGFloat)alpha;

+(UIColor *)ls_pink;

+(UIColor *)ls_lightBlue;

+(UIColor *)ls_yellow;

+(UIColor *)ls_line;

+(UIColor *)ls_lineDC;

+(UIColor *)ls_lightBackground;

+(UIColor *)ls_background;

+(UIColor *)ls_textDark;

+(UIColor *)ls_textDark:(CGFloat)alpha;

+(UIColor *)ls_textLight;

+ (UIColor *)ls_textNormal;

+ (UIColor *)ls_dot;

@end

NS_ASSUME_NONNULL_END
