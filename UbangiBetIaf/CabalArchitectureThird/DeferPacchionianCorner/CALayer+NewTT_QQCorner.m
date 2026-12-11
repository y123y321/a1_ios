
#import "CALayer+NewTT_QQCorner.h"
#import "QQCornerModel.h"
#import <objc/runtime.h>

@implementation CALayer (QQCorner)

static const char *qq_layer_key = "qq_layer_key";
static const char *qq_corner_key = "qq_corner_key";

- (CAShapeLayer *)qq_layer {
    CAShapeLayer *layer = objc_getAssociatedObject(self, &qq_layer_key);
    if (!layer) {
        layer = [CAShapeLayer layer];
        layer.frame = self.bounds;
        [self insertSublayer:layer atIndex:0];
        self.qq_layer = layer;
    }
    return layer;
}

- (void)setQq_layer:(CAShapeLayer *)qq_layer {
    objc_setAssociatedObject(self, &qq_layer_key, qq_layer, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (QQCorner *)qyParm_qq_corner {
    QQCorner *corner = objc_getAssociatedObject(self, &qq_corner_key);
    if (!corner) {
        corner = [[QQCorner alloc] init];
        self.qyParm_qq_corner = corner;
    }
    return corner;
}

- (void)setQyParm_qq_corner:(QQCorner *)qyParm_qq_corner {
    objc_setAssociatedObject(self, &qq_corner_key, qyParm_qq_corner, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)updateCornerRadius:(void (^)(QQCorner *))handler {
    if (handler) {
        handler(self.qyParm_qq_corner);
    }
    CGColorRef fill = self.qyParm_qq_corner.fillColor.CGColor;
    if (!fill || CGColorEqualToColor(fill, [UIColor clearColor].CGColor)) {
        if (!self.backgroundColor || CGColorEqualToColor(self.backgroundColor, [UIColor clearColor].CGColor)) {
            if (!self.qyParm_qq_corner.borderColor || CGColorEqualToColor(self.qyParm_qq_corner.borderColor.CGColor, [UIColor clearColor].CGColor)) {
                return;
            }
        }
        fill = self.backgroundColor;
        self.backgroundColor = [UIColor clearColor].CGColor;
    }
    
    QQRadius radius = self.qyParm_qq_corner.radius;
    if (radius.upLeft < 0) {
        radius.upLeft = 0;
    }
    if (radius.upRight < 0) {
        radius.upRight = 0;
    }
    if (radius.downLeft < 0) {
        radius.downLeft = 0;
    }
    if (radius.downRight < 0) {
        radius.downRight = 0;
    }
    if (self.qyParm_qq_corner.borderWidth < 0) {
        self.qyParm_qq_corner.borderWidth = 0;
    }
    
    CGRect qq_frame = self.bounds;
    qq_frame.origin.x = self.qyParm_qq_corner.borderWidth * 0.5;
    qq_frame.origin.y = self.qyParm_qq_corner.borderWidth * 0.5;
    qq_frame.size.width -= self.qyParm_qq_corner.borderWidth;
    qq_frame.size.height -= self.qyParm_qq_corner.borderWidth;
    self.qq_layer.frame = qq_frame;
    
    UIBezierPath *path = [UIBezierPath bezierPath];
    CGFloat height = qq_frame.size.height;
    CGFloat width = qq_frame.size.width;
    [path moveToPoint:CGPointMake(radius.upLeft, 0)];
    [path addQuadCurveToPoint:CGPointMake(0, radius.upLeft) controlPoint:CGPointZero];
    [path addLineToPoint:CGPointMake(0, height - radius.downLeft)];
    [path addQuadCurveToPoint:CGPointMake(radius.downLeft, height) controlPoint:CGPointMake(0, height)];
    [path addLineToPoint:CGPointMake(width - radius.downRight, height)];
    [path addQuadCurveToPoint:CGPointMake(width, height - radius.downRight) controlPoint:CGPointMake(width, height)];
    [path addLineToPoint:CGPointMake(width, radius.upRight)];
    [path addQuadCurveToPoint:CGPointMake(width - radius.upRight, 0) controlPoint:CGPointMake(width, 0)];
    [path closePath];
    [path addClip];
    
    self.qq_layer.fillColor = fill;
    self.qq_layer.strokeColor = self.qyParm_qq_corner.borderColor.CGColor;
    self.qq_layer.lineWidth = self.qyParm_qq_corner.borderWidth;
    self.qq_layer.path = path.CGPath;
}

@end
