
#define BUTTON_WIDTH_HEIGHT  kScaleWidth(35)
#define BUTTON_PADDING       kScaleWidth(57)

#import "QYCLA_LoginController.h"
#import "NSMutableAttributedString+Global.h"
#import <ShareSDKExtension/ShareSDK+Extension.h>
#import "QYCLA_YZEKeyChain.h"
#import <NTESQuickPass/NTESQuickPass.h>
#import "AppDelegate.h"

#import "QYCLA_TabBarController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "WHC_AutoLayout.h"
#import "AppDelegate+Root.h"
#import "QYCLA_SPButton.h"
#import "UITextField+JKInputLimit.h"
#import <AFNetworking.h>
#import "QYCLA_SelectSexVC.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_WQWPwdLoginVC.h"
#import "QYCLA_FeedbackController.h"
#import "QYCLA_WQWEnterCodeVC.h"
#import <LEEAlert.h>
#import <AdServices/AdServices.h>
#import "QYCLA_BindPhoneController.h"
#import "QYCLA_LoginThreeBindPhoneVC.h"
#import "AppDelegate+Logout.h"
#import "QYCLA_LoginSelectVC.h"

@interface QYCLA_LoginController ()<UITextFieldDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_subtitleLabel;

@property (nonatomic, weak) UITextField *qyParm_accountTF;

@property (nonatomic, weak) UITextField *qyParm_passwordTF;
@property (nonatomic, strong) NSMutableArray *qyParm_buttonArray;
@property (nonatomic, strong) NSMutableArray *qyParm_platformArray;

@property (nonatomic, weak) UIView *qyParm_lineView;
@property (nonatomic, weak) UILabel *qyParm_thirdTypeLabel;

@property (nonatomic, weak) UIButton *qyParm_loginButton;  
@property (nonatomic, weak) UIButton *qyParm_quickButton;  
@property (nonatomic, weak) UIButton *qyParm_codeButton;

@property (nonatomic, weak) UIButton *qyParm_gygBtn;
@property (nonatomic, weak) UIButton *qyParm_protocolButton;
@property (nonatomic, assign) NSInteger qyParm_leftTime;
@property (nonatomic, strong) NSTimer *timer;


@property (copy, nonatomic) NSString *token;

@property (copy, nonatomic) NSString *accessToken;


@property (assign, nonatomic) BOOL qyParm_isQuick;

@property (assign, nonatomic) BOOL qyParm_clickOther;

@end



@implementation QYCLA_LoginController


- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    
}

-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    if (self.qyParm_protocolButton){
        self.qyParm_protocolButton.selected = [[NSUserDefaults standardUserDefaults] boolForKey:kHMD("qyFunc_pricst")];
   
    }
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;

    if (self.changeAccount){
        self.gk_navTitle = @"";
        self.gk_backStyle = GKNavigationBarBackStyleBlack;
        self.gk_navBackgroundColor = [UIColor clearColor];
    }else{
        self.gk_navigationBar.hidden = YES;
    }
    [UIApplication sharedApplication].applicationIconBadgeNumber = 0;

    [QYCLA_YZEGlobalTool qyFunc_removeWindowView];
    
    [self qyFunc_setUpView];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self.view endEditing:true];
}
- (void)dealloc {
    kLog(@"---%@登录页销毁了", self);
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self qyFunc_removeTimer];
}

- (void)loginAction{
    
    if (self.qyParm_protocolButton.selected == NO){
        [Toast showTipsViewWithString:@"请同意用户协议和隐私政策"];
        return;
    }
    
    if ([NSString isBlankString:self.qyParm_accountTF.text]) {
        [self.qyParm_accountTF becomeFirstResponder];
        [Toast showTipsViewWithString:@"请输入手机号"];
        return;
    }
    
    
    if (![NSString validatePhone:self.qyParm_accountTF.text]){
        [Toast showTipsViewWithString:@"手机号格式不正确"];
        return;
    }
    
    if ([NSString isBlankString:self.qyParm_passwordTF.text]){
        [Toast showTipsViewWithString:@"验证码不能为空"];
        return;
    }
    
    if(self.qyParm_passwordTF.text.length > 0 && self.qyParm_accountTF.text.length > 0){
        [self qyFunc_touchLogin:self.qyParm_passwordTF.text :self.qyParm_accountTF.text];
    }
}
//账号登录的接口
-(void)loginPassword{
    QYCLA_WQWPwdLoginVC * vc = [[QYCLA_WQWPwdLoginVC alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)qyFunc_getCode2:(BOOL)change {
    

}

- (void)qyFunc_getCode {
    if (!self.qyParm_protocolButton.selected){
        [Toast showTipsViewWithString:@"请先阅读并勾选同意后进行登录"];
        return;;
     
    }
    
    if (self.qyParm_accountTF.text.length <= 0) {
        [self.qyParm_accountTF becomeFirstResponder];
        [Toast showTipsViewWithString:@"请输入手机号"];
        return;
    }
    
    if (![NSString validatePhone:self.qyParm_accountTF.text]){
        [Toast showTipsViewWithString:@"手机号格式不正确"];
        return;
    }
    [self.view endEditing:YES];
        
    MJWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("phone")] = self.qyParm_accountTF.text;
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

- (void)qyFunc_remove {
    [self qyFunc_removeTimer];
    
}


- (void)qyFunc_touchLogin:(NSString *)code :(NSString *)phone{
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("phone")] = phone;
    parameters[kHMD("code")] = code;
    parameters[kHMD("device_no")] = [QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier];
    [self qyFunc_loginWithParameters:parameters path:qyParm_MCOPhoneLogin];
}




- (void)qyFunc_loginWithParameters2:(NSMutableDictionary *)parameters{
    kWeakObj(self);

    NSString* deviceId = [QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier];
    parameters[kHMD("shumei_device_id")] =deviceId;
    NSString *url =@"account/login/thirdPartyLogin";
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        kStrongObj(self);

        NSString *str = [NSString stringWithFormat:@"%@",[data objectForKey:@"user_phone"]];
        if (str.isNotBlank && ![str isEqualToString:@"0"]) {
            [self loginSuc:data];
        }else{
            /// 苹果登录
            NSString *str2 = [NSString stringWithFormat:@"%@",[data objectForKey:@"is_examine_flg"]];
            if ([str2 isEqualToString:@"Y"] && [parameters[@"category"] isEqualToString:@"apple"]) {
                [self qyFunc_loginWithParameters:parameters path:qyParm_MCOPhoneLogin];
                return;;
            }
            
            QYCLA_LoginThreeBindPhoneVC *bind = [[QYCLA_LoginThreeBindPhoneVC alloc] init];
            bind.url = url;
            bind.parms = parameters;
            [self.navigationController pushViewController:bind animated:YES];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
  
}

//多账户登录
- (void)qyFunc_loginWithParameters:(NSMutableDictionary *)parameters path:(NSString *)path {
    NSString* deviceId = [QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier];
    parameters[kHMD("shumei_device_id")] =deviceId;
    parameters[kHMD("more_account")] = @"Y";
 
    parameters[kHMD("invite_code")] = @"";
    parameters[kHMD("public_ua")] = [[NSUserDefaults standardUserDefaults] objectForKey:kHMD("qyFunc_kTTWebViewDefaultWebUserAgent")];;
    parameters[kHMD("public_model")] = [QYCLA_YZEGlobalTool getPlatform];

    [[RequestManager shareInstance] qyFunc_requestWithPath:path pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        if ([data objectForKey:kHMD("account_list")]) {
            NSArray *arr1 = [data objectForKey:kHMD("account_list")];
            if (arr1.count > 0) {
                
                QYCLA_LoginSelectVC *vc = [QYCLA_LoginSelectVC new];
                vc.dataArray = arr1;
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
                return;;
            }
        }
        
        //退出IM消息推送
        if (self.changeAccount){
            [(AppDelegate *)[UIApplication sharedApplication].delegate quiteIM];
        }
        
        [self loginSuc:data];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        if ([responseObject[@"c"] intValue] == 10008) {
            NSString *message = [NSString stringWithFormat:@"%@", [responseObject valueForKey:@"m"]];
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:message leftTitle:@"联系客服" leftAction:^{
                
                NSString *url = [QYCLA_UserDefaults qyFunc_getConfigModel].customer_service_url;

                [QYCLA_YZEGlobalTool qyFunc_pushWebVC:url];
                
            } rightRititle:@"确定" rightAction:^{
                
            }];
        }

    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];

 
}

- (void)loginSuc:(NSDictionary *)data {
    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
    [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
    
    if ([qyParm_userModel.register_flg isEqualToString:@"Y"]) {

        [QYCLA_UserDefaults qyFunc_storeHomeGuidance:true];
    }

 
    [self qyFunc_autoChooseNextController];
    [self qyFunc_remove];
 
}


- (void)qyFunc_autoChooseNextController {
    
    [QYCLA_CommonRequestManager qyFunc_getConfigInfoWithSuccessHandler:^{
        
    }];
    

    if ([QYCLA_UserDefaults qyFunc_getUserModel].gender_type == YZEUserGenderUnset) {

        QYCLA_SelectSexVC *gender = [[QYCLA_SelectSexVC alloc] init];
        [self.navigationController pushViewController:gender animated:YES];
        
    } else {
        
        [QYCLA_YZEGlobalTool qyFunc_autoChooseRoot];
    }
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
{
    
    if([string isEqualToString:@"\n"]){

        [textField resignFirstResponder];
        return NO;
    } else {
        return YES;
    }
  
}

- (NSMutableArray *)qyParm_buttonArray {
    
    if (!_qyParm_buttonArray) {
        _qyParm_buttonArray = [NSMutableArray array];
    }
    return _qyParm_buttonArray;
}

- (NSMutableArray *)qyParm_platformArray {
    
    if (!_qyParm_platformArray) {
        _qyParm_platformArray = [NSMutableArray array];
    }
    return _qyParm_platformArray;
    
}


- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
}


- (void)qyFunc_setUpView {
    
    UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"login_top_bg"]];
    img.contentMode = UIViewContentModeScaleToFill;
    [self.view addSubview:img];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self.view);
        make.height.offset(kScaleWidth(220));
    }];
    
    
    UILabel *loginLab = [[UILabel alloc] init];
    loginLab.text = @"手机号登录";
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
    self.qyParm_accountTF = tex;
    
    
    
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
    
    UIButton *codeButton = [[UIButton alloc] initWithFrame:CGRectZero];
    [codeButton setTitle:@"发送验证码" forState:UIControlStateNormal];
    [codeButton addTarget:self action:@selector(qyFunc_getCode) forControlEvents:UIControlEventTouchUpInside];
    [codeButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
    codeButton.titleLabel.font = kGlobelMediumFont(11);
    codeButton.backgroundColor = kThemeColor;
    codeButton.tag = 100;

    [texView02 addSubview:codeButton];
    self.qyParm_codeButton = codeButton;
    [codeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(77));
        make.right.equalTo(texView02).offset(-kScaleWidth(10));
        make.height.offset(kScaleWidth(28));
        make.centerY.offset(0);
    }];
    
    kCornerViewBorderRadius(codeButton, kScaleWidth(14), 0, UIColor.clearColor);
    
    UITextField *tex2 = [UITextField new];
    tex2.placeholder = @"请输入验证码";
    tex2.font = kGlobelRegularFont(14);
    tex2.textColor = kColor(0x181818);
    tex2.backgroundColor = kWhiteColor;
    tex2.delegate = self;
    tex2.jk_maxLength = 6;
    tex2.keyboardType = UIKeyboardTypeNumberPad;
    [texView02 addSubview:tex2];
    self.qyParm_passwordTF = tex2;
    [tex2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(21));
        make.right.equalTo(codeButton.mas_left).offset(kScaleWidth(-10));
        make.top.bottom.equalTo(texView02);
    }];
   
    QYCLA_GradientButton *qyParm_loginButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_loginButton setTitle:@"验证码登录" forState:UIControlStateNormal];
    [qyParm_loginButton.titleLabel setFont:kGlobelMediumFont(14)];
    [qyParm_loginButton setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    
    qyParm_loginButton.layer.cornerRadius = kScaleWidth(24);
    qyParm_loginButton.layer.masksToBounds = true;
    qyParm_loginButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_loginButton.qyParm_gradientColorArrays = @[kThemeColor2,kThemeColor3];
    
    [qyParm_loginButton addTarget:self action:@selector(loginAction) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_loginButton setTitleEdgeInsets:UIEdgeInsetsMake(-kScaleWidth(4), 0, 0, 0)];
    [self.view addSubview:qyParm_loginButton];
    self.qyParm_loginButton = qyParm_loginButton;
    [qyParm_loginButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
        make.top.equalTo(texView02.mas_bottom).offset(kScaleWidth(24));
    }];
    
    
    QYCLA_GradientButton *accountButton = [[QYCLA_GradientButton alloc] init];
    [accountButton setTitle:@"密码登录" forState:UIControlStateNormal];
    [accountButton.titleLabel setFont:kGlobelMediumFont(14)];
    [accountButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    [accountButton addTarget:self action:@selector(loginPassword) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:accountButton];
    [accountButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(28));
        make.right.offset(-kScaleWidth(28));
        make.height.offset(kScaleWidth(48));
        make.top.equalTo(qyParm_loginButton.mas_bottom).offset(kScaleWidth(8));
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
    
   
#ifdef DEBUG // 处于开发阶段
    
    QYCLA_GradientButton *envimentButton = [[QYCLA_GradientButton alloc] init];
    BOOL qyParm_isDev = [YZEJPushEnvironment isEqualToString:@"dev"] ? YES : NO;
    NSString *text = qyParm_isDev ? @"当前测试服" : @"当前正式服";
    [envimentButton setTitle:text forState:UIControlStateNormal];
    [envimentButton.titleLabel setFont:kGlobelMediumFont(15)];
    [envimentButton setTitleColor:UIColor.redColor forState:UIControlStateNormal];
    [envimentButton addTarget:self action:@selector(pushToEnviment) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:envimentButton];
    [envimentButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(12));
        make.height.offset(kScaleWidth(44));
        make.width.offset(kScaleWidth(80));
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
    }];
    
#else // 处于发布阶段
#endif

   
}
-(void)pushToEnviment{
    BOOL qyParm_isDev = [YZEJPushEnvironment isEqualToString:@"dev"] ? YES : NO;
    NSString *dev;
    if (qyParm_isDev) {
        [[NSUserDefaults standardUserDefaults] setObject:@"product" forKey:@"YZEJPushEnvironment"];
        dev = @"正式服";
    } else {
        [[NSUserDefaults standardUserDefaults] setObject:@"dev" forKey:@"YZEJPushEnvironment"];
        dev = @"测试服";
    }
    LEEAlert.alert.config.LeeContent(kstrForMat(@"请确认您下次的环境是\n", dev))
    .LeeAction (@"确认", ^{
        exit(1);
    })
    .LeeShow();
}



- (void)touchSelcPri:(UIButton *)sender {
    self.qyParm_protocolButton.selected = !self.qyParm_protocolButton.selected;

    [[NSUserDefaults standardUserDefaults] setBool:self.qyParm_protocolButton.selected forKey:kHMD("qyFunc_pricst")];
    [[NSUserDefaults standardUserDefaults] synchronize];


}





@end
