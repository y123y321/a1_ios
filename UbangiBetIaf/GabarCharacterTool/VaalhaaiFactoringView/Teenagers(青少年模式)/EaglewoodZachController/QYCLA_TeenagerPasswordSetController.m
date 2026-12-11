
#import "QYCLA_TeenagerPasswordSetController.h"
#import "QYCLA_TeenagerPasswordConfirmController.h"

@interface QYCLA_TeenagerPasswordSetController ()

@end

@implementation QYCLA_TeenagerPasswordSetController

- (void)viewDidLoad {
    [super viewDidLoad];
    
  
}

- (void)qyFunc_config {

    self.titleLabel.text = @"设置独立密码";
    self.detailLabel.text = @"设置密码将用于关闭青少年模式的验证";
}

- (void)qyFunc_didCompleteInputPassword:(NSString *)password {
    [super qyFunc_didCompleteInputPassword:password];
    
    QYCLA_TeenagerPasswordConfirmController *confirm = [[QYCLA_TeenagerPasswordConfirmController alloc] init];
    confirm.qyParm_passWord = password;
    [self.navigationController pushViewController:confirm animated:YES];
    
    
}

@end
