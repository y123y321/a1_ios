
#import <UIKit/UIKit.h>
#import "QQCornerModel.h"

@interface UIImage (QQCorner)




- (UIImage *)imageByAddingCornerRadius:(QQRadius)radius;




+ (UIImage *)imageWithColor:(UIColor *)color;




+ (UIImage *)imageWithColor:(UIColor *)color size:(CGSize)size cornerRadius:(QQRadius)radius;




+ (UIImage *)imageWithLayer:(CALayer *)layer cornerRadius:(QQRadius)radius;




+ (UIImage *)imageWithGradualChangingColor:(void(^)(QQGradualChangingColor *graColor))handler size:(CGSize)size cornerRadius:(QQRadius)radius;




+ (UIImage *)imageWithQQCorner:(void(^)(QQCorner *corner))handler size:(CGSize)size;



- (UIImage*)imageChangeColor:(UIColor*)color;

- (UIImage*)imageChangeOrientation;

- (UIImage *)kkkimageWithTintColor:(UIColor *)tintColor;

- (UIImage *)qyFunc_defaultCapInsetsResizableImage;

- (UIImage*)setImageFrame:(CGRect)rect;


+ (UIImage *)backGradualImageBySize:(CGSize)size;


@end
