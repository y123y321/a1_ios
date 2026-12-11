
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN




typedef NS_ENUM(NSInteger, IHGradientChangeDirection) {
    IHGradientChangeDirectionLevel,
    IHGradientChangeDirectionVertical,
    IHGradientChangeDirectionUpwardDiagonalLine,
    IHGradientChangeDirectionDownDiagonalLine,
};

@interface UIColor (CLHex)

+ (UIColor *)colorWithHex:(NSString *)hex;

+ (UIColor *)colorWithRGBHex:(UInt32)hex;

+ (UIColor *)jk_randomColor;





+ (instancetype)bm_colorGradientChangeWithSize:(CGSize)size
                                     direction:(IHGradientChangeDirection)direction
                                    startColor:(UIColor *)startcolor
                                      endColor:(UIColor *)endColor;

@end

NS_ASSUME_NONNULL_END
