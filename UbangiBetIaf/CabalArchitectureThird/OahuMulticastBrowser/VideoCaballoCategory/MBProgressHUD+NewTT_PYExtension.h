

#if __has_include(<MBProgressHUD/QYCLA_MBProgressHUD.h>)
#import <MBProgressHUD/QYCLA_MBProgressHUD.h>
#else
#import "QYCLA_MBProgressHUD.h"
#endif

@interface QYCLA_MBProgressHUD (PY)



+ (void)qyParm_showSuccess:(NSString *)success toView:(UIView *)view;



+ (void)qyParm_showError:(NSString *)error toView:(UIView *)view;



+ (void)qyParm_showLoading:(NSString *)loading toView:(UIView *)view;
@end
