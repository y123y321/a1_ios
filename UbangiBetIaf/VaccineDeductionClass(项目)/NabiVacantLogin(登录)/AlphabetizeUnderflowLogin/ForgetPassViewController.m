//
//  ForgetPassViewController.m
//  QYPUCT
//
//  Created by panda on 6/9/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "ForgetPassViewController.h"
#import "QYCLA_GradientButton.h"
#import "UITextField+JKInputLimit.h"
#import "AppDelegate+Logout.h"
#import "QYCLA_LoginSelectVC.h"

@interface ForgetPassViewController ()<UITextFieldDelegate>
@property(nonatomic, weak) UITextField *phoneTextField;
@property(nonatomic, weak) UITextField *passwordTextField;
@property(nonatomic, weak) UITextField *codeTextField;
@property(nonatomic, strong) UIButton *qyParm_codeButton;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, assign) NSInteger qyParm_leftTime;

@end

@implementation ForgetPassViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"";
    self.gk_navBackgroundColor = [UIColor clearColor];
    [self setupView];
}
-(void)setupView{
    
    UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_top_bg"]];
    img.contentMode = UIViewContentModeScaleToFill;
    [self.view addSubview:img];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self.view);
        make.height.offset(kScaleWidth(220));
    }];
    
    
    UILabel *loginLab = [[UILabel alloc] init];
    loginLab.text = @"重置密码";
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
    
    
    //新密码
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
    tex2.placeholder = @"请输入6-20位密码";
    tex2.font = kGlobelRegularFont(14);
    tex2.textColor = kColor(0x181818);
    tex2.backgroundColor = kWhiteColor;
    tex2.delegate = self;
    tex2.jk_maxLength = 32;
    tex2.keyboardType = UIKeyboardTypeDefault;
    tex2.secureTextEntry = true;
    [texView02 addSubview:tex2];
    self.passwordTextField = tex2;
    
    [tex2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(21));
        make.right.equalTo(eyesButton.mas_left).offset(kScaleWidth(-4));
        make.top.bottom.equalTo(texView02);
    }];
    
    
    UIView * texView03 = [[UIView alloc] init];
    texView03.layer.cornerRadius = kScaleWidth(24);
    texView03.layer.masksToBounds = YES;
    texView03.backgroundColor = kWhiteColor;
    [self.view addSubview:texView03];
    
    [texView03 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
        make.top.equalTo(texView02.mas_bottom).offset(kScaleWidth(12));
    }];
    
    UIButton *codeButton = [[UIButton alloc] initWithFrame:CGRectZero];
    [codeButton setTitle:@"获取验证码" forState:UIControlStateNormal];
    [codeButton addTarget:self action:@selector(qyFunc_getCode) forControlEvents:UIControlEventTouchUpInside];
    [codeButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
    codeButton.titleLabel.font = kGlobelMediumFont(11);
    codeButton.backgroundColor = kThemeColor;
    codeButton.tag = 100;

    [texView03 addSubview:codeButton];
    self.qyParm_codeButton = codeButton;
    [codeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(77));
        make.right.equalTo(texView02).offset(-kScaleWidth(10));
        make.height.offset(kScaleWidth(28));
        make.centerY.offset(0);
    }];
    kCornerViewBorderRadius(codeButton, kScaleWidth(14), 0, UIColor.clearColor);

    UITextField *tex3 = [UITextField new];
    tex3.placeholder = @"请输入验证码";
    tex3.font = kGlobelRegularFont(14);
    tex3.textColor = kColor(0x181818);
    tex3.backgroundColor = kWhiteColor;
    tex3.delegate = self;
    tex3.jk_maxLength = 6;
    tex3.keyboardType = UIKeyboardTypeNumberPad;
    [texView03 addSubview:tex3];
    self.codeTextField = tex3;
    
    [tex3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(21));
        make.right.equalTo(codeButton.mas_left).offset(kScaleWidth(-10));
        make.top.bottom.equalTo(texView03);
    }];
    
   
    QYCLA_GradientButton *qyParm_loginButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_loginButton setTitle:@"确定修改并登录" forState:UIControlStateNormal];
    [qyParm_loginButton.titleLabel setFont:kGlobelMediumFont(14)];
    [qyParm_loginButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
    
    qyParm_loginButton.backgroundColor  = kColor(0xA085FF);
    qyParm_loginButton.layer.cornerRadius = kScaleWidth(24);
    qyParm_loginButton.layer.masksToBounds = true;
    qyParm_loginButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_loginButton.qyParm_gradientColorArrays = @[kThemeColor2,kThemeColor3];
    
    [qyParm_loginButton addTarget:self action:@selector(loginAction) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_loginButton setTitleEdgeInsets:UIEdgeInsetsMake(-kScaleWidth(4), 0, 0, 0)];
    [self.view addSubview:qyParm_loginButton];
    [qyParm_loginButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
        make.top.equalTo(texView03.mas_bottom).offset(kScaleWidth(24));
    }];
}
-(void)eyesClick:(UIButton *)button{
    button.selected = !button.selected;
    self.passwordTextField.secureTextEntry = !self.passwordTextField.secureTextEntry;
}

- (void)qyFunc_getCode {
    if (self.phoneTextField.text.length <= 0) {
        [self.phoneTextField becomeFirstResponder];
        [Toast showTipsViewWithString:@"请输入手机号"];
        return;
    }
    
    if (![NSString validatePhone:self.phoneTextField.text]){
        [Toast showTipsViewWithString:@"手机号格式不正确"];
        return;
    }
    [self.view endEditing:YES];
    
    MJWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("phone")] = self.phoneTextField.text;
    [QYCLA_CommonRequestManager qyFunc_getLoginCodeWithParameters:parameters qySucHandler:^(NSArray * _Nonnull responseObject) {
        [weakSelf qyFunc_addTimer];
    }];
}

- (void)qyFunc_addTimer {
    if (!self.timer) {
        self.qyParm_leftTime = 60;
        self.qyParm_codeButton.userInteractionEnabled = NO;
        self.timer = [NSTimer timerWithTimeInterval:1 target:self selector:@selector(timeAction) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    }
}

- (void)timeAction {
    self.qyParm_leftTime--;
    [self.qyParm_codeButton setTitle:[NSString stringWithFormat:@"%ldS", self.qyParm_leftTime] forState:UIControlStateNormal];
    if (self.qyParm_leftTime <= 0) {
        self.qyParm_codeButton.userInteractionEnabled = YES;
        [self.qyParm_codeButton setTitle:@"获取验证码" forState:UIControlStateNormal];
        [self qyFunc_removeTimer];
    }
}

- (void)qyFunc_removeTimer {
    if (self.timer) {
        [self.timer invalidate];
        self.timer = nil;
    }
}

-(void)loginAction{
    if ([NSString isBlankString:self.phoneTextField.text]) {
        [self.phoneTextField becomeFirstResponder];
        [Toast showTipsViewWithString:@"请输入手机号"];
        return;
    }
    if (![NSString validatePhone:self.phoneTextField.text]){
        [Toast showTipsViewWithString:@"手机号格式不正确"];
        return;
    }
    if ([NSString isBlankString:self.passwordTextField.text]){
        [Toast showTipsViewWithString:@"新密码不能为空"];
        return;
    }
    if ([NSString isBlankString:self.codeTextField.text]){
        [Toast showTipsViewWithString:@"验证码不能为空"];
        return;
    }
    
 
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("phone")] = self.phoneTextField.text;
    parameters[kHMD("password")] = self.passwordTextField.text;
    parameters[kHMD("code")] = self.codeTextField.text;
    parameters[kHMD("more_account")] = @"Y";

    NSString* deviceId = [QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier];
    parameters[kHMD("shumei_device_id")] =deviceId;
    parameters[kHMD("push_platform")] = @"jpush";
    NSString *url = kHMD("account/login/phoneCodePwd");
    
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
            [Toast showTipsViewWithString:@"登录未完成，请重新获取验证码"];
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
                [weakSelf.navigationController popViewControllerAnimated:true];
            }];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
}

-(void)dealloc{
    [self qyFunc_removeTimer];
}
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
{
    NSString *tem = [[string componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]] componentsJoinedByString:@""];

    if (![string isEqualToString:tem]) {
        return NO;
    }
    return YES;
}
@end

