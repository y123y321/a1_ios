
#import "QYCLA_OpenTeanagerModeController.h"
#import "QYCLA_TeenagerPasswordSetController.h"
@interface QYCLA_OpenTeanagerModeController ()

@end

@implementation QYCLA_OpenTeanagerModeController

- (void)viewDidLoad {
    [super viewDidLoad];
    
}

- (void)qyFunc_config {
    
    self.iconImageView.image = kIMAGEMake(@"teenager_top");

    self.titleLabel.text = @"青少年模式未开启";
    
    [self.qyParm_operationButtion setTitle:@"开启青少年模式" forState:UIControlStateNormal];
    
}


- (void)qyFunc_operation {
    
    QYCLA_TeenagerPasswordSetController *base = [[QYCLA_TeenagerPasswordSetController alloc] init];
    [self.navigationController pushViewController:base animated:YES];
    
}

@end
