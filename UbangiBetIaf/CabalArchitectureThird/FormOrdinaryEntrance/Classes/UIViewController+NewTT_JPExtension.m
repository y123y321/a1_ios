
#import "UIViewController+NewTT_JPExtension.h"
#import <objc/runtime.h>

@implementation UIViewController (JPExtension)

static const char JP_ApearFrame = '\0';
- (void)setQyParm_jp_apearFrame:(CGRect)qyParm_jp_apearFrame {
    [self willChangeValueForKey:kHMD("jp_apearFrame")]; 

    objc_setAssociatedObject(self, &JP_ApearFrame, @(qyParm_jp_apearFrame), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [self didChangeValueForKey:kHMD("jp_apearFrame")];

}

- (CGRect)qyParm_jp_apearFrame {
    return [objc_getAssociatedObject(self, &JP_ApearFrame) CGRectValue];
}

@end
