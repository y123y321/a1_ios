
#import "UIView+RectCorner.h"


@implementation YZERectCorner


@end

@implementation YZEShadowRelation

@end

@implementation UIView (RectCorner)

- (instancetype)qyFunc_cornerAllCornersWithCornerRadius:(CGFloat)cornerRadius {
    
    return [self qyFunc_cornerByRoundingCorners:UIRectCornerAllCorners cornerRadius:cornerRadius];
}


- (instancetype)qyFunc_cornerByRoundingCorners:(UIRectCorner)corners cornerRadius:(CGFloat)cornerRadius{
    
    [self layoutIfNeeded];
    
    CAShapeLayer *qyParm_maskLayer;
    
    if (self.layer.mask != nil) {
        qyParm_maskLayer = self.layer.mask;
    } else {
        qyParm_maskLayer = [[CAShapeLayer alloc] init];
    }
    
    
    UIBezierPath *maskPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds byRoundingCorners:corners cornerRadii:CGSizeMake(cornerRadius, cornerRadius)];
    
    qyParm_maskLayer.frame = self.bounds;
    qyParm_maskLayer.path = maskPath.CGPath;
    self.layer.mask = qyParm_maskLayer;
    self.layer.contentsScale = [[UIScreen mainScreen] scale];
    
    
    
    return self;
}

- (instancetype)wqw_cornerAllCornersWithCornerRadius:(CGFloat)cornerRadius{
    
    CAShapeLayer *qyParm_maskLayer;
    
    if (self.layer.mask != nil) {
        qyParm_maskLayer = self.layer.mask;
    } else {
        qyParm_maskLayer = [[CAShapeLayer alloc] init];
    }
    
    
    UIBezierPath *maskPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds byRoundingCorners:UIRectCornerAllCorners cornerRadii:CGSizeMake(cornerRadius, cornerRadius)];
    
    qyParm_maskLayer.frame = self.bounds;
    qyParm_maskLayer.path = maskPath.CGPath;
    self.layer.mask = qyParm_maskLayer;
    self.layer.contentsScale = [[UIScreen mainScreen] scale];
    
    
    
    return self;
}




- (instancetype)qyFunc_cornerWithRectCorner:(void (^)(YZERectCorner * ))rectCorner {
    
    return [self qyFunc_cornerWithRectCorner:rectCorner shadow:nil];
}

- (instancetype)qyFunc_cornerWithRectCorner:(void (^)(YZERectCorner * ))rectCorner needUpdate:(BOOL)needUpdate {
    
    return [self qyFunc_cornerWithRectCorner:rectCorner shadow:nil needUpdate:needUpdate];
}

- (instancetype)qyFunc_cornerWithShadow:(void (^)(YZEShadowRelation * ))shadow {
    
    return [self qyFunc_cornerWithRectCorner:nil shadow:shadow];
}

- (instancetype)qyFunc_cornerWithShadow:(void (^)(YZEShadowRelation * ))shadow needUpdate:(BOOL)needUpdate{
    
    return [self qyFunc_cornerWithRectCorner:nil shadow:shadow needUpdate:needUpdate];
}

- (instancetype)qyFunc_cornerWithRectCorner:(void (^)(YZERectCorner * ))rectCorner shadow:(void (^)(YZEShadowRelation * ))shadow {
    
    
    return [self qyFunc_cornerWithRectCorner:rectCorner shadow:shadow needUpdate:NO];
    
}

- (instancetype)qyFunc_cornerWithRectCorner:(void (^)(YZERectCorner * ))rectCorner shadow:(void (^)(YZEShadowRelation * ))shadow needUpdate:(BOOL)needUpdate {
    
    CALayer *qyParm_firstLayer = self.layer.sublayers.firstObject;
    
    
    if (needUpdate == YES) {
        [qyParm_firstLayer removeFromSuperlayer];
    } else {
        if ([qyParm_firstLayer isKindOfClass:[CAShapeLayer class]]) {
            return self;
        }
    }
    
    
    YZERectCorner *corner = [[YZERectCorner alloc] init];
    
    if (rectCorner) {
        rectCorner(corner);
    }
    
    CGColorRef fill = corner.fillColor.CGColor;
    if (!fill || CGColorEqualToColor(fill, [UIColor clearColor].CGColor)) {
        if (!self.backgroundColor || CGColorEqualToColor(self.backgroundColor.CGColor, [UIColor clearColor].CGColor)) {
            if (!corner.borderColor || CGColorEqualToColor(corner.borderColor.CGColor, [UIColor clearColor].CGColor)) {
                
            }
        }
        fill = self.backgroundColor.CGColor;
        self.backgroundColor = [UIColor clearColor];
    }
    
    YZEShadowRelation *shadowRelation;
    
    if (shadow) {
        shadowRelation = [[YZEShadowRelation alloc] init];
        shadow(shadowRelation);
    }
    
    UIBezierPath *path = [UIBezierPath bezierPath];
    CGFloat height = self.bounds.size.height;
    CGFloat width = self.bounds.size.width;
    
    YZERectCornerRadius cornerRadius = corner.radius;
    
    CGFloat min = MIN(width, height);
    CGFloat radius = min * 0.5;
    if (cornerRadius.topLeft < 0) {
        cornerRadius.topLeft = 0;
    } else if (cornerRadius.topLeft > radius) {
        cornerRadius.topLeft = radius;
    }
    if (cornerRadius.topRight < 0) {
        cornerRadius.topRight = 0;
    } else if (cornerRadius.topRight > radius) {
        cornerRadius.topRight = radius;
    }
    if (cornerRadius.bottomLeft < 0) {
        cornerRadius.bottomLeft = 0;
    } else if (cornerRadius.bottomLeft > radius) {
        cornerRadius.bottomLeft = radius;
    }
    if (cornerRadius.bottomRight < 0) {
        cornerRadius.bottomRight = 0;
    } else if (cornerRadius.bottomRight > radius) {
        cornerRadius.bottomRight = radius;
    }
    [path moveToPoint:CGPointMake(width, height - cornerRadius.bottomRight)];
    [path addArcWithCenter:CGPointMake(width - cornerRadius.bottomRight, height - cornerRadius.bottomRight) radius:cornerRadius.bottomRight startAngle:0 endAngle:M_PI_2 clockwise:YES];
    
    [path addLineToPoint:CGPointMake(cornerRadius.bottomLeft, height)];
    [path addArcWithCenter:CGPointMake(cornerRadius.bottomLeft, height - cornerRadius.bottomLeft) radius:cornerRadius.bottomLeft startAngle:M_PI_2 endAngle:M_PI clockwise:YES];
    
    
    [path addLineToPoint:CGPointMake(0, cornerRadius.topLeft)];
    [path addArcWithCenter:CGPointMake(cornerRadius.topLeft, cornerRadius.topLeft) radius:cornerRadius.topLeft startAngle:M_PI endAngle:M_PI_2 * 3 clockwise:YES];
    
    [path addLineToPoint:CGPointMake(width - cornerRadius.topRight, 0)];
    [path addArcWithCenter:CGPointMake(width - cornerRadius.topRight, cornerRadius.topRight) radius:cornerRadius.topRight startAngle:M_PI_2 * 3 endAngle:M_PI * 2 clockwise:YES];
    
    
    
    CAShapeLayer *layer = [[CAShapeLayer alloc] init];
    
    
    if (shadowRelation) {
        layer.shadowColor = shadowRelation.shadowColor.CGColor;
        layer.shadowOpacity = shadowRelation.shadowOpacity;
        layer.shadowRadius = shadowRelation.shadowRadius;
        layer.shadowOffset = shadowRelation.shadowOffset;
        layer.cornerRadius = shadowRelation.cornerRadius;
        layer.shadowPath = path.CGPath;
    }
    
    layer.fillColor = fill;
    layer.strokeColor = corner.borderColor.CGColor;
    layer.lineWidth = corner.borderWidth;
    layer.path = path.CGPath;
    layer.frame = self.bounds;
    [self.layer insertSublayer:layer atIndex:0];
    
    
    return self;
}


-(void)qyFunc_shadowWithColor: (UIColor *)color
                offset: (CGSize)offset
               opacity: (CGFloat)opacity
                radius: (CGFloat)radius
{
    self.clipsToBounds = NO;
    self.layer.shadowColor = color.CGColor;
    self.layer.shadowOffset = offset;
    self.layer.shadowOpacity = opacity;
    self.layer.shadowRadius = radius;
}

@end
