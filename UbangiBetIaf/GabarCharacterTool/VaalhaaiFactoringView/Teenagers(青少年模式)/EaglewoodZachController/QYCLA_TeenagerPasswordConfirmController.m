
#import "QYCLA_TeenagerPasswordConfirmController.h"
#import "QYCLA_CloseTeanagerModeController.h"
#import "UIViewController+Extension.h"
#import "QYCLA_TeenagerPasswordManagerBaseController.h"
#import "QYCLA_OpenTeanagerModeController.h"
@interface QYCLA_TeenagerPasswordConfirmController ()

@end

@implementation QYCLA_TeenagerPasswordConfirmController

- (void)viewDidLoad {
    [super viewDidLoad];
    

}

- (void)qyFunc_config {
  
    self.titleLabel.text = @"确认密码";
    self.detailLabel.text = @"设置密码将用于关闭青少年模式的验证";
}


- (void)qyFunc_didCompleteInputPassword:(NSString *)password {
    
    if ([password isEqualToString:self.qyParm_passWord]) {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("open_flg")] = @"Y";




        parameters[kHMD("open_pass")] = password;

        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/updateTeenagersFlg") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

                
            QYCLA_CloseTeanagerModeController *close = [[QYCLA_CloseTeanagerModeController alloc] init];
            [self.navigationController pushViewController:close animated:YES];
            
            NSArray *totalViewControllers = self.navigationController.viewControllers;
            
            NSMutableArray *temple = [NSMutableArray arrayWithArray:totalViewControllers];
            
            for (UIViewController *vc in totalViewControllers) {
                
                if ([vc isKindOfClass:[QYCLA_TeenagerPasswordManagerBaseController class]]) {
                    
                    [temple removeObject:vc];
                }
                
                if ([vc isKindOfClass:[QYCLA_OpenTeanagerModeController class]]) {
                    [temple removeObject:vc];
                }
                
            }
            
           [self.navigationController setViewControllers:temple animated:NO];
          
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        } showLoading:YES];
        
    } else {
        
        [Toast showTipsViewWithString:@"与设置密码不一致，请重新输入"];
        
    }
}

@end
