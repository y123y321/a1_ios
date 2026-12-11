
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIButton (Global)

+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action imageName:(NSString *)imageName;


+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action title:(NSString *)title;

+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor title:(NSString *)title;
+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor titleFont:(UIFont *)titleFont title:(NSString *)title;

+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor backgroundColor:(UIColor *)backgroundColor titleFont:(UIFont *)titleFont title:(NSString *)title;

- (void)setEnlargeEdgeWithTop:(CGFloat) top right:(CGFloat) right bottom:(CGFloat) bottom left:(CGFloat) left;

- (void)qyFunc_setImageWithUrl:(NSString *)url;

+ (UIButton *)newBtnByPram:(UIColor*)color font:(UIFont*)font title:(NSString *)str;

@end

NS_ASSUME_NONNULL_END
