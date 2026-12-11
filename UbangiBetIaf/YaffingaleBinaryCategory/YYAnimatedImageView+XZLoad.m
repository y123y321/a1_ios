
#import "YYAnimatedImageView+XZLoad.h"

@implementation YYAnimatedImageView (XZLoad)

+ (void)load {
    Method displayLayerMethod = class_getInstanceMethod(self, @selector(displayLayer:));
    
    Method displayLayerNewMethod = class_getInstanceMethod(self, @selector(displayLayerNew:));
    
    method_exchangeImplementations(displayLayerMethod, displayLayerNewMethod);
}

- (void)displayLayerNew:(CALayer *)layer {
    
    Ivar qyParm_imgIvar = class_getInstanceVariable([self class], "_curFrame");
    UIImage *qyParm_img = object_getIvar(self, qyParm_imgIvar);
    if (qyParm_img) {
        layer.contents = (__bridge id)qyParm_img.CGImage;
    } else {
        if (@available(iOS 14.0, *)) {
            [super displayLayer:layer];
        }
    }
}

@end
