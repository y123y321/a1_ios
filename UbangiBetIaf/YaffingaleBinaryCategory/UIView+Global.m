
#import "UIView+Global.h"

@implementation UIView (Global)

- (UIViewController *)getCurrentViewController{
    UIResponder *next = [self nextResponder];
    do {if ([next isKindOfClass:[UIViewController class]]) {
        return (UIViewController *)next;
    }
        next = [next nextResponder];
    } while (next !=nil);
    return nil;
}


//- (void)dealloc{
//    kLog(@"---%@销毁了", self);
////    [self dealloc];
//}

@end
