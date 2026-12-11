
#import "UIButton+Global.h"

static char qyParm_topNameKey;

static char qyParm_rightNameKey;

static char bottomNameKey;

static char qyParm_leftNameKey;


@implementation UIButton (Global)

+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action imageName:(NSString *)imageName {
    
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    [btn addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    
    UIImage *image = [QYCLA_Image qyFunc_imageNamed:imageName];
    image = [image imageWithRenderingMode:(UIImageRenderingModeAlwaysOriginal)];
    [btn setImage:image forState:UIControlStateNormal];
    [btn setImage:image forState:UIControlStateHighlighted];
    
    if (image.size.width < 30) {
        btn.size = CGSizeMake(30, 44);
    } else {
        btn.size = CGSizeMake(image.size.width, 44);
    }
    
    return btn;
}

+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action title:(NSString *)title {
    return [self qyFunc_navigationbarButtonWithTarget:target action:action titleColor:kTitleColor222 titleFont:kGlobelMediumFont(17) title:title];
}

+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor title:(NSString *)title {
     return [self qyFunc_navigationbarButtonWithTarget:target action:action titleColor:titleColor titleFont:kGlobelMediumFont(17) title:title];
}

+ (instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor titleFont:(UIFont *)titleFont title:(NSString *)title {
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    if (action != nil) {
        [btn addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    }
    CGSize size = [title qyFunc_sizeWithFont:titleFont maxH:44];
    btn.size = CGSizeMake(size.width+kScaleWidth(10), 44);
    [btn setTitleEdgeInsets:UIEdgeInsetsMake(0, 0, 0, 5)];
    btn.backgroundColor = [UIColor clearColor];
    btn.titleLabel.font = titleFont;
    [btn setTitleColor:titleColor forState:UIControlStateNormal];
    [btn setTitle:title forState:UIControlStateNormal];
    return btn;
}
+(instancetype)qyFunc_navigationbarButtonWithTarget:(id)target action:(SEL)action titleColor:(UIColor *)titleColor backgroundColor:(UIColor *)backgroundColor titleFont:(UIFont *)titleFont title:(NSString *)title{
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    if (action != nil) {
        [btn addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    }
    CGSize size = [title qyFunc_sizeWithFont:titleFont maxH:44];
    btn.size = CGSizeMake(size.width+kScaleWidth(10), 44);
    [btn setTitleEdgeInsets:UIEdgeInsetsMake(0, 0, 0, 0)];
    btn.backgroundColor = backgroundColor;
    btn.titleLabel.font = titleFont;
    [btn setTitleColor:titleColor forState:UIControlStateNormal];
    [btn setTitle:title forState:UIControlStateNormal];
    return btn;
}


- (void)setEnlargeEdgeWithTop:(CGFloat) top right:(CGFloat) right bottom:(CGFloat) bottom left:(CGFloat) left

{
    
    objc_setAssociatedObject(self, &qyParm_topNameKey, [NSNumber numberWithFloat:top], OBJC_ASSOCIATION_COPY_NONATOMIC);
    
    objc_setAssociatedObject(self, &qyParm_rightNameKey, [NSNumber numberWithFloat:right], OBJC_ASSOCIATION_COPY_NONATOMIC);
    
    objc_setAssociatedObject(self, &bottomNameKey, [NSNumber numberWithFloat:bottom], OBJC_ASSOCIATION_COPY_NONATOMIC);
    
    objc_setAssociatedObject(self, &qyParm_leftNameKey, [NSNumber numberWithFloat:left], OBJC_ASSOCIATION_COPY_NONATOMIC);
    
}


- (CGRect)enlargedRect

{
    
    NSNumber* topEdge = objc_getAssociatedObject(self, &qyParm_topNameKey);
    
    NSNumber* rightEdge = objc_getAssociatedObject(self, &qyParm_rightNameKey);
    
    NSNumber* bottomEdge = objc_getAssociatedObject(self, &bottomNameKey);
    
    NSNumber* leftEdge = objc_getAssociatedObject(self, &qyParm_leftNameKey);
    
    if (topEdge && rightEdge && bottomEdge && leftEdge)
        
    {
        
        return CGRectMake(self.bounds.origin.x - leftEdge.floatValue,
                          
                          self.bounds.origin.y - topEdge.floatValue,
                          
                          self.bounds.size.width + leftEdge.floatValue + rightEdge.floatValue,
                          
                          self.bounds.size.height + topEdge.floatValue + bottomEdge.floatValue);
        
    }
    
    else
        
    {
        
        return self.bounds;
        
    }
    
}



- (UIView*)hitTest:(CGPoint) point withEvent:(UIEvent*) event

{
    
    CGRect rect = [self enlargedRect];
    
    if (CGRectEqualToRect(rect, self.bounds))
        
    {
        
        return [super hitTest:point withEvent:event];
        
    }
    
    return CGRectContainsPoint(rect, point) ? self : nil;
    
}


- (void)qyFunc_setImageWithUrl:(NSString *)url {
    [self sd_setImageWithURL:[NSURL URLWithString:url] forState:UIControlStateNormal];
}



+ (UIButton *)newBtnByPram:(UIColor*)color font:(UIFont*)font title:(NSString *)str{
    UIButton *lab = [UIButton new];
    [lab setTitleColor:color forState:UIControlStateNormal];
    [lab.titleLabel setFont:font];
    [lab setTitle:str forState:UIControlStateNormal];
    return lab;
}

@end
