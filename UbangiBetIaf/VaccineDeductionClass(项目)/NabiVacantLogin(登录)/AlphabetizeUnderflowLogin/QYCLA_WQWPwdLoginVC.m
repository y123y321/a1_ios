#import "QYCLA_LoginController.h"

#import "QYCLA_WQWPwdLoginVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_FeedbackController.h"
#import "UITextField+JKInputLimit.h"
#import "QYCLA_LoginThreeBindPhoneVC.h"
#import "ForgetPassViewController.h"
#import "AppDelegate+Logout.h"
#import "QYCLA_LoginSelectVC.h"

@interface QYCLA_WQWPwdLoginVC ()<UITextFieldDelegate>
@property(nonatomic, weak) UITextField *phoneTextField;
@property(nonatomic, weak) UITextField *pwdTextField;
@property (nonatomic, weak) UIButton *qyParm_protocolButton;

@end

@implementation QYCLA_WQWPwdLoginVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"";
    self.gk_navBackgroundColor = [UIColor clearColor];
    [self setupUI];

}

- (void)setupUI {
    
    UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_top_bg"]];
    img.contentMode = UIViewContentModeScaleToFill;
    [self.view addSubview:img];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self.view);
        make.height.offset(kScaleWidth(220));
    }];
    
    UILabel *loginLab = [[UILabel alloc] init];
    loginLab.text = @"密码登录";
    loginLab.textColor = kColor(0x181818);
    loginLab.font = kGlobelMediumFont(28);
    [self.view addSubview:loginLab];
    [loginLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.height.offset(kScaleWidth(30));
        make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(kScaleWidth(14));
    }];
    
    UILabel *desLab = [[UILabel alloc] init];
    desLab.text = @"未注册用户验证后将自动创建账户";
    desLab.textColor = kColor(0x888888);
    desLab.font = kGlobelRegularFont(12);
    [self.view addSubview:desLab];
    [desLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.height.offset(kScaleWidth(20));
        make.top.equalTo(loginLab.mas_bottom).offset(kScaleWidth(4));
    }];
    
    UIView * texView = [[UIView alloc] init];
    texView.layer.cornerRadius = kScaleWidth(24);
    texView.layer.masksToBounds = YES;
    texView.backgroundColor = kWhiteColor;
    [self.view addSubview:texView];
    
    [texView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
        make.top.equalTo(desLab.mas_bottom).offset(kScaleWidth(100));
    }];
    
    UILabel *num = [[UILabel alloc] init];
    num.text = @"+86";
    num.textColor = kColor(0x181818);
    num.font = kGlobelMediumFont(16);
    [texView addSubview:num];
    [num mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(21));
        make.top.bottom.offset(0);
        make.width.offset(kScaleWidth(30));
    }];
    
    
    UITextField *tex = [UITextField new];
    tex.placeholder = @"请输入手机号";
    tex.font = kGlobelRegularFont(14);
    tex.textColor = kColor(0x181818);
    tex.backgroundColor = kWhiteColor;
    tex.delegate = self;
    tex.jk_maxLength = 11;
    tex.leftViewMode = UITextFieldViewModeAlways;
    tex.keyboardType = UIKeyboardTypeNumberPad;
    [texView addSubview:tex];
    [tex mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.right.bottom.equalTo(texView);
        make.left.equalTo(num.mas_right).offset(kScaleWidth(32));
    }];
    self.phoneTextField = tex;
    
    
    UIView * texView02 = [[UIView alloc] init];
    texView02.layer.cornerRadius = kScaleWidth(24);
    texView02.layer.masksToBounds = YES;
    texView02.backgroundColor = kWhiteColor;
    [self.view addSubview:texView02];
    
    [texView02 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
        make.top.equalTo(texView.mas_bottom).offset(kScaleWidth(12));
    }];
    
    QYCLA_GradientButton *eyesButton = [[QYCLA_GradientButton alloc] init];
    [eyesButton setImage:[UIImage imageNamed:@"login_eyes_open"] forState:UIControlStateNormal];
    [eyesButton setImage:[UIImage imageNamed:@"login_eyes_close"] forState:UIControlStateSelected];
    [eyesButton addTarget:self action:@selector(eyesClick:) forControlEvents:UIControlEventTouchUpInside];
    eyesButton.selected = true;
    [texView02 addSubview:eyesButton];

    [eyesButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.width.offset(kScaleWidth(40));
        make.centerY.equalTo(texView02);
        make.right.offset(-kScaleWidth(12));
    }];
    
    UITextField *tex2 = [UITextField new];
    tex2.placeholder = @"请输入密码";
    tex2.font = kGlobelRegularFont(14);
    tex2.textColor = kColor(0x181818);
    tex2.backgroundColor = kWhiteColor;
    tex2.delegate = self;
    tex2.jk_maxLength = 32;
    tex2.keyboardType = UIKeyboardTypeDefault;
    tex2.clearButtonMode = UITextFieldViewModeWhileEditing;
    tex2.secureTextEntry = true;
    
    [texView02 addSubview:tex2];
    self.pwdTextField = tex2;
    [tex2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(texView02).offset(kScaleWidth(21));
        make.right.equalTo(eyesButton.mas_left).offset(kScaleWidth(-4));
        make.top.bottom.equalTo(texView02);
    }];
    
    QYCLA_GradientButton *forgetButton = [[QYCLA_GradientButton alloc] init];
    [forgetButton setTitle:@"忘记密码?" forState:UIControlStateNormal];
    [forgetButton.titleLabel setFont:kGlobelMediumFont(14)];
    [forgetButton setTitleColor:kColor(0x181818) forState:UIControlStateNormal];
    [forgetButton addTarget:self action:@selector(forgetPassword) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:forgetButton];
    [forgetButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(texView02).offset(-kScaleWidth(4));
        make.height.offset(kScaleWidth(30));
        make.top.equalTo(texView02.mas_bottom).offset(kScaleWidth(4));
    }];
    
   
    QYCLA_GradientButton *qyParm_loginButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_loginButton setTitle:@"登录" forState:UIControlStateNormal];
    [qyParm_loginButton.titleLabel setFont:kGlobelMediumFont(14)];
    [qyParm_loginButton setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    
    qyParm_loginButton.layer.cornerRadius = kScaleWidth(24);
    qyParm_loginButton.layer.masksToBounds = true;
    qyParm_loginButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_loginButton.qyParm_gradientColorArrays = @[kThemeColor2,kThemeColor3];
    
    [qyParm_loginButton addTarget:self action:@selector(qyFunc_getCode) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_loginButton setTitleEdgeInsets:UIEdgeInsetsMake(-kScaleWidth(4), 0, 0, 0)];
    [self.view addSubview:qyParm_loginButton];
    [qyParm_loginButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
        make.top.equalTo(texView02.mas_bottom).offset(kScaleWidth(50));
    }];
    
    
    QYCLA_GradientButton *accountButton = [[QYCLA_GradientButton alloc] init];
    [accountButton setTitle:@"验证码登录" forState:UIControlStateNormal];
    [accountButton.titleLabel setFont:kGlobelMediumFont(14)];
    [accountButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    [accountButton addTarget:self action:@selector(loginPassword) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:accountButton];
    [accountButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
        make.top.equalTo(qyParm_loginButton.mas_bottom).offset(kScaleWidth(10));
    }];
    
    YYLabel *qyParm_protocolButton = [[YYLabel alloc] init];
    [self.view addSubview:qyParm_protocolButton];
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(self.view.width, MAXFLOAT)] text:[QYCLA_YZEGlobalTool qyFunc_backPrivacyUrlAttr]];
    qyParm_protocolButton.textLayout = layout;
    qyParm_protocolButton.whc_BottomSpace(kSafeAreaBottomHeight+kScaleWidth(18)).whc_CenterX(15);
    
    UIButton *addButton = [[UIButton alloc] init];
    [addButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("login_circle_selete_btn")]  forState:UIControlStateSelected];
    [addButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("login_circle_btn")]  forState:UIControlStateNormal];
    [self.view addSubview:addButton];
    [addButton addTarget:self action:@selector(touchSelcPri:) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_protocolButton = addButton;
    
    addButton.whc_SizeWH(15).whc_CenterYToView(0, qyParm_protocolButton).whc_RightSpaceToView(5, qyParm_protocolButton);
    addButton.selected = [[NSUserDefaults standardUserDefaults] boolForKey:kHMD("qyFunc_pricst")];
    [addButton setEnlargeEdgeWithTop:20 right:20 bottom:20 left:20];
    
   

}
-(void)eyesClick:(UIButton *)button{
    button.selected = !button.selected;
    self.pwdTextField.secureTextEntry = !self.pwdTextField.secureTextEntry;
}
- (void)touchSelcPri:(UIButton *)sender {
    self.qyParm_protocolButton.selected = !self.qyParm_protocolButton.selected;
   
    [[NSUserDefaults standardUserDefaults] setBool:self.qyParm_protocolButton.selected forKey:kHMD("qyFunc_pricst")];
    [[NSUserDefaults standardUserDefaults] synchronize];
}
-(void)loginPassword{
    [self.navigationController popViewControllerAnimated:YES];
}
-(void)forgetPassword{
    ForgetPassViewController * vc= [[ForgetPassViewController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)qyFunc_getCode {
    NSString *str1 = self.phoneTextField.text;
    NSString *str2 = self.pwdTextField.text;
    
    if (!self.qyParm_protocolButton.selected){
        [Toast showTipsViewWithString:@"请先阅读并勾选同意后进行登录"];
        return;;
     
    }
    
    if (!str1.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入账号"];
        return;
    }
    if (!str2.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入密码"];
        return;
    }
    if (![str2 qyFunc_checkPassword]) {
        [Toast showTipsViewWithString:@"请输入6-20位数字/英文密码"];
        return;
    }

    NSMutableDictionary *parameters = @{kHMD("phone"):str1,kHMD("password"):str2}.mutableCopy;
    NSString* deviceId = [QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier];
    parameters[kHMD("shumei_device_id")] =deviceId;
    parameters[kHMD("more_account")] = @"Y";
    parameters[kHMD("push_platform")] = @"jpush";
    NSString *url = kHMD("account/login/phonePwd");
    
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        if ([data objectForKey:kHMD("account_list")]) {
            NSArray *arr1 = [data objectForKey:kHMD("account_list")];
            if (arr1.count > 0) {
                QYCLA_LoginSelectVC *vc = [QYCLA_LoginSelectVC new];
                vc.dataArray = arr1;
                vc.changeAccount = self.changeAccount;
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
                return;;
            }
        }
        
        if ([data[@"key_id"] length] != 32) {
            if ([data[@"error_code"] integerValue] == 10082) {
                QYCLA_LoginController *login = [[QYCLA_LoginController alloc] init];
                login.changeAccount = self.changeAccount;
                [self.navigationController pushViewController:login animated:YES];
                [Toast showTipsViewWithString:@"请使用短信验证码验证新设备"];
            } else {
                [Toast showTipsViewWithString:@"登录未完成，请重新登录"];
            }
            return;
        }

        //退出IM消息推送
        if (self.changeAccount){
            [(AppDelegate *)[UIApplication sharedApplication].delegate quiteIM];
        }
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        [QYCLA_CommonRequestManager qyFunc_getConfigInfoWithSuccessHandler:^{
            
        }];
        [QYCLA_YZEGlobalTool qyFunc_autoChooseRoot];

    } otherCodeHandler:^(id  _Nonnull responseObject) {
        NSInteger code = [[responseObject valueForKey:@"c"] integerValue];
        if (code == 10080) {
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"该账号未注册,是否先注册" leftTitle:@"取消" rightRititle:@"去注册" rightAction:^{
                [self forgetPassword];
            }];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];

}


- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
{
    NSString *tem = [[string componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]]componentsJoinedByString:@""];

    if (![string isEqualToString:tem]) {
        return NO;
    }
    return YES;
}


@end

