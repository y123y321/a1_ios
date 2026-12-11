//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "MBProgressHUD+NewTT_PYExtension.h"

@implementation QYCLA_MBProgressHUD (PY)
+ (void)py_show:(NSString *)text icon:(NSString *)icon view:(UIView *)view
{
    if (view == nil) {
        view = [[UIApplication sharedApplication].windows lastObject];
    }
    QYCLA_MBProgressHUD *hud = [QYCLA_MBProgressHUD showHUDAddedTo:view animated:YES];
    hud.labelText = text;
    hud.customView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:[NSString stringWithFormat:@"QYCLA_MBProgressHUD.bundle/%@", icon]]];
    hud.mode = MBProgressHUDModeCustomView;
    
    hud.qyParm_removeFromSuperViewOnHide = YES;
    
    [hud hide:YES afterDelay:0.7];
}

+ (void)qyParm_showError:(NSString *)error toView:(UIView *)view{
    [self py_show:error icon:kHMD("error.png") view:view];

}

+ (void)qyParm_showSuccess:(NSString *)success toView:(UIView *)view
{
    [self py_show:success icon:kHMD("success.png") view:view];

}

+ (void)qyParm_showLoading:(NSString *)loading toView:(UIView *)view
{
    if (view == nil) {
        view = [[UIApplication sharedApplication].windows lastObject];
    }
    QYCLA_MBProgressHUD *hud = [QYCLA_MBProgressHUD showHUDAddedTo:view animated:NO];
    hud.qyParm_removeFromSuperViewOnHide = YES;
    hud.userInteractionEnabled = NO;
}


@end
