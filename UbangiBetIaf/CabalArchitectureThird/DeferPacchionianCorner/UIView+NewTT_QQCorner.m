
#import "UIView+NewTT_QQCorner.h"
#import "CALayer+NewTT_QQCorner.h"
#import "QQCornerModel.h"

@implementation UIView (QQCorner)

- (void)updateCornerRadius:(void (^)(QQCorner *))handler {
    if (handler) {
        handler(self.layer.qyParm_qq_corner);
    }
    if (!self.layer.qyParm_qq_corner.fillColor || CGColorEqualToColor(self.layer.qyParm_qq_corner.fillColor.CGColor, [UIColor clearColor].CGColor)) {
        if (CGColorEqualToColor(self.backgroundColor.CGColor, [UIColor clearColor].CGColor)) {
            if (!self.layer.qyParm_qq_corner.borderColor || CGColorEqualToColor(self.layer.qyParm_qq_corner.borderColor.CGColor, [UIColor clearColor].CGColor)) {
                return;
            }
        }
        self.layer.qyParm_qq_corner.fillColor = self.backgroundColor;
        self.backgroundColor = [UIColor clearColor];
    }
    [self.layer updateCornerRadius:handler];
}

@end
