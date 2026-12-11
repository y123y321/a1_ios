
#import "UIBarButtonItem+Global.h"

@implementation UIBarButtonItem (Global)

+ (UIBarButtonItem *)qyFunc_itemWithMargin1:(CGFloat)margin {
    
    UIBarButtonItem *spaceItem = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemFixedSpace target:nil action:nil];
    spaceItem.width = margin;
    
    return spaceItem;
}

+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action resourceImage:(NSString *)resourceImage
{
    UIButton *btn = [UIButton qyFunc_navigationbarButtonWithTarget:target action:action imageName:resourceImage];
    
    return [[UIBarButtonItem alloc] initWithCustomView:btn];
}

+ (UIBarButtonItem *)qyFunc_itemWithMargin:(CGFloat)margin
{
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    [btn addTarget:nil action:nil forControlEvents:UIControlEventTouchUpInside];
    btn.size = CGSizeMake(margin, 44);
    
    return [[UIBarButtonItem alloc] initWithCustomView:btn];
}

+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action image:(NSString *)image
{
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    [btn addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    
    UIImage *currentImage = [UIImage imageNamed:image];
    
    [btn setImage:currentImage forState:UIControlStateNormal];
    [btn setImage:currentImage forState:UIControlStateHighlighted];
    
    if (currentImage.size.width < 30) {
        btn.size = CGSizeMake(30, 44);
    } else {
        btn.size = CGSizeMake(currentImage.size.width, 44);
    }
    
    
    return [[UIBarButtonItem alloc] initWithCustomView:btn];
}


+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action title:(NSString *)title {
    
    return [UIBarButtonItem qyFunc_itemWithTarget:target action:action titleColor:kTitleColor222 titleFont:kGlobelMediumFont(17) title:title];
}

+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor title:(NSString *)title{
    return [UIBarButtonItem qyFunc_itemWithTarget:target action:action titleColor:titleColor titleFont:kGlobelMediumFont(17) title:title ];
    
}



+ (UIBarButtonItem *)qyFunc_itemWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor titleFont:(UIFont *)titleFont title:(NSString *)title  {
    UIButton *btn = [UIButton qyFunc_navigationbarButtonWithTarget:target action:action titleColor:titleColor titleFont:titleFont title:title];
    return [[UIBarButtonItem alloc] initWithCustomView:btn];
}


@end
