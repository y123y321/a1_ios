
#import "UIViewController+WQWBuriedPoint.h"
#import "HookTool.h"
#import "QYCLA_BuriedPointTool.h"


@implementation UIViewController (WQWBuriedPoint)


+(void)load
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        SEL originalAppearSelector = @selector(viewDidAppear:);
        SEL swizzingAppearSelector = @selector(user_viewDidAppear:);
        [HookTool swizzingForClass:[self class] originalSel:originalAppearSelector swizzingSel:swizzingAppearSelector];
        
        SEL originalDisappearSelector = @selector(viewDidDisappear:);
        SEL swizzingDisappearSelector = @selector(user_viewDidDisappear:);
        [HookTool swizzingForClass:[self class] originalSel:originalDisappearSelector swizzingSel:swizzingDisappearSelector];
    });
}
 
 
 
-(void)user_viewDidAppear:(BOOL)animated
{
    if ([self respondsToSelector:@selector(voicepp_pointUpLoadPage_id)]) {
        NSString *str = [self voicepp_pointUpLoadPage_id];
        [QYCLA_BuriedPointTool insertPointData:str isLeave:false];
    }
    [self user_viewDidAppear:animated];
}
 
 
-(void)user_viewDidDisappear:(BOOL)animated
{
    if ([self respondsToSelector:@selector(voicepp_pointUpLoadPage_id)]) {
        NSString *str = [self voicepp_pointUpLoadPage_id];
        [QYCLA_BuriedPointTool insertPointData:str isLeave:true];
    }
    [self user_viewDidDisappear:animated];
}




- (void)qyFunc_back {
    [self.navigationController popViewControllerAnimated:true];
}

//- (void)dealloc{
//    kLog(@"---%@销毁了", self);
////    [self dealloc];
//}

@end
