
#import "QYCLA_TeenagerPasswordCloseController.h"
#import "QYCLA_OpenTeanagerModeController.h"
#import "QYCLA_CloseTeanagerModeController.h"

@interface QYCLA_TeenagerPasswordCloseController ()
@property (nonatomic, weak) UIButton *qyParm_contactLabel;
@end

@implementation QYCLA_TeenagerPasswordCloseController

- (void)viewDidLoad {
    [super viewDidLoad];
    
}

- (void)qyFunc_config {
  
    self.titleLabel.text = @"输入密码";
    self.detailLabel.text = @"输入密码正确后，将关闭青少年模式";
    
    
    UIButton *qyParm_contactLabel = [[UIButton alloc] init];
    [qyParm_contactLabel setTitle:[NSString stringWithFormat:@"忘记密码？联系%@小秘书 (微信号 %@)",kPRODUCTNAME, [QYCLA_UserDefaults qyFunc_getConfigModel].service_wechat] forState:UIControlStateNormal];
    [qyParm_contactLabel setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    qyParm_contactLabel.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_contactLabel addTarget:self action:@selector(qyFunc_contact) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_contactLabel];
    self.qyParm_contactLabel = qyParm_contactLabel;
}

- (void)qyFunc_contact {
    
    UIPasteboard * pastboard = [UIPasteboard generalPasteboard];
    pastboard.string = [QYCLA_UserDefaults qyFunc_getConfigModel].service_wechat;
    [Toast showTipsViewWithString:@"小秘书微信复制成功"];
}

- (void)qyFunc_didCompleteInputPassword:(NSString *)password {
    

        
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("open_flg")] = @"N";




    parameters[kHMD("open_pass")] = password;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/updateTeenagersFlg") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            
        QYCLA_OpenTeanagerModeController *open = [[QYCLA_OpenTeanagerModeController alloc] init];
        [self.navigationController pushViewController:open animated:YES];
        
        NSArray *totalViewControllers = self.navigationController.viewControllers;
        
        NSMutableArray *temple = [NSMutableArray arrayWithArray:totalViewControllers];
        
        for (UIViewController *vc in totalViewControllers) {
            
            if ([vc isKindOfClass:[QYCLA_TeenagerPasswordManagerBaseController class]]) {
                
                [temple removeObject:vc];
            }
            
            if ([vc isKindOfClass:[QYCLA_CloseTeanagerModeController class]]) {
                [temple removeObject:vc];
            }
            
        }
        
       [self.navigationController setViewControllers:temple animated:NO];
      
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
        
    
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat contactLabelX = 0;
    CGFloat contactLabelY = self.qyParm_passwordView.bottom + kScaleWidth(10);
    CGFloat contactLabelW = self.view.width - contactLabelX * 2;
    CGFloat contactLabelH = kScaleWidth(23);
    self.qyParm_contactLabel.frame = CGRectMake(contactLabelX, contactLabelY, contactLabelW, contactLabelH);
    
}

@end
