
#import "QYCLA_CloseTeanagerModeController.h"
#import "QYCLA_TeenagerPasswordCloseController.h"
@interface QYCLA_CloseTeanagerModeController ()

@end

@implementation QYCLA_CloseTeanagerModeController

- (void)viewDidLoad {
    [super viewDidLoad];
    
}

- (void)qyFunc_config {
    
    self.iconImageView.image = kIMAGEMake(@"teenager_top");

    
    self.titleLabel.text = @"青少年模式已开启";
    
    [self.qyParm_operationButtion setTitle:@"关闭青少年模式" forState:UIControlStateNormal];
    
}

- (void)qyFunc_operation {
    
    QYCLA_TeenagerPasswordCloseController *close = [[QYCLA_TeenagerPasswordCloseController alloc] init];
    [self.navigationController pushViewController:close animated:YES];
    
}

@end
