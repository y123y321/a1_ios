
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIBarButtonItem (Global)

+ (UIBarButtonItem *)qyFunc_itemWithMargin1:(CGFloat)margin;

+ (UIBarButtonItem *)qyFunc_itemWithMargin:(CGFloat)margin;

+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action image:(NSString *)image;

+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action resourceImage:(NSString *)resourceImage;

+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action title:(NSString *)title;

+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor title:(NSString *)title;
+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor titleFont:(UIFont *)titleFont title:(NSString *)title;

@end

NS_ASSUME_NONNULL_END
