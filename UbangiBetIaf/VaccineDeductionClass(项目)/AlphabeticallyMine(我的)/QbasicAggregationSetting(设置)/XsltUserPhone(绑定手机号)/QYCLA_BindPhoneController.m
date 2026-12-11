
#import "QYCLA_BindPhoneController.h"
#import "WHC_AutoLayout.h"
#import "UITextField+JKInputLimit.h"
#import "QYCLA_GradientButton.h"
#import "HWPanModal.h"
#import "QYCLA_TFCursorView.h"
#import "QYCLA_SelectSexVC.h"


@interface QYCLA_BindPhoneController ()<UITextFieldDelegate,HWPanModalPresentable>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;

@property (nonatomic, weak) UITextField *qyParm_accountTF;

@property (nonatomic, weak) UITextField *qyParm_passwordTF;

@property (nonatomic, weak) QYCLA_GradientButton *qyParm_bindButton;

@property (nonatomic, weak) UIButton *qyParm_codeButton;
@property (nonatomic, assign) NSInteger qyParm_leftTime;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, weak) UIButton *qyParm_jumpButton;


@property(nonatomic, weak) UIView *rightView;
@property(nonatomic, weak) QYCLA_TFCursorView *codeView;
@end

@implementation QYCLA_BindPhoneController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    if (self.isQuick) {
        [self qyFunc_setUpView2];
    }else{
        self.gk_navTitle = @"";
        [self qyFunc_setUpView];
    }
}





- (void)qyFunc_setUpView2 {
    UIButton *rightBtn = [UIButton new];
    [rightBtn setBackgroundImage:[kIMAGEMake(kHMD("colse_default")) kkkimageWithTintColor:[UIColor blackColor]] forState:UIControlStateNormal];

    [self.view addSubview:rightBtn];
    MJWeakSelf
    [rightBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf dismissViewControllerAnimated:true completion:^{
        }];
    }];
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    lab1.text = @"绑定手机号码";
    [self.view addSubview:lab1];
    lab1.tag = 23333;
    
    
    UITextField *qyParm_accountTF = [[UITextField alloc] init];
    qyParm_accountTF.delegate = self;
    qyParm_accountTF.font = kGlobelMediumFont(16);
    qyParm_accountTF.textColor = kTitleColor222;
    qyParm_accountTF.placeholder = @"请输入手机号码";
    qyParm_accountTF.keyboardType = UIKeyboardTypeNumberPad;
    qyParm_accountTF.clearButtonMode = UITextFieldViewModeWhileEditing;
    qyParm_accountTF.jk_maxLength = 11;
    [qyParm_accountTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    [self.view addSubview:qyParm_accountTF];
    self.qyParm_accountTF = qyParm_accountTF;
    qyParm_accountTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:@"请输入手机号码"];
    qyParm_accountTF.backgroundColor = kBackgroundColor;
    qyParm_accountTF.layer.cornerRadius = kScaleWidth(29);
    
    qyParm_accountTF.leftViewMode = UITextFieldViewModeAlways;
    qyParm_accountTF.leftView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(24), 20)];
    
    qyParm_accountTF.rightViewMode = UITextFieldViewModeAlways;
    qyParm_accountTF.rightView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(24), 20)];



        
    
    UIButton *qyParm_codeButton = [[UIButton alloc] init];
    qyParm_codeButton.enabled = NO;
    [qyParm_codeButton setTitle:@"获取验证码" forState:UIControlStateNormal];
    [qyParm_codeButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
    qyParm_codeButton.titleLabel.font = kGlobelMediumFont(14);
    [qyParm_codeButton addTarget:self action:@selector(qyFunc_getCode) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_codeButton];
    self.qyParm_codeButton = qyParm_codeButton;
    qyParm_codeButton.enabled = NO;

    [qyParm_codeButton setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kThemeColor;
        corner.radius = QQRadiusMakeSame(20);
    } size:CGSizeMake(kScaleWidth(240), 40)] forState:UIControlStateNormal];
    [qyParm_codeButton setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kThemeAlphaColor(0.3);
        corner.radius = QQRadiusMakeSame(20);
    } size:CGSizeMake(kScaleWidth(240), 40)] forState:UIControlStateDisabled];
    
    rightBtn.whc_RightSpace(kMargin16).whc_TopSpace(kMargin16 + kStatusBarHeight);
    
    lab1.whc_CenterX(0).whc_TopSpace(kMargin16 + kStatusBarHeight);
    qyParm_accountTF.whc_Size(kScaleWidth(295), kScaleWidth(58)).whc_CenterX(0).whc_TopSpace(kScaleWidth(90) + kStatusBarHeight);
    qyParm_codeButton.whc_RightSpace(kScaleWidth(68)).whc_TopSpace(kScaleWidth(188) + kStatusBarHeight).whc_Width(kScaleWidth(240));
    
    
    UIView *rightView = [[UIView alloc]initWithFrame:CGRectMake(kWidth, kScaleWidth(46) + kStatusBarHeight, kWidth, kScaleWidth(120))];
    UILabel *lab2333 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
    [rightView addSubview:lab2333];;
    lab2333.whc_CenterX(0).whc_TopSpace(0);
    
    [self.view addSubview:rightView];
    self.rightView = rightView;
    
    QYCLA_TFCursorView *code4View = [[QYCLA_TFCursorView alloc] initWithCount:6 margin:9];
    [rightView addSubview:code4View];
    self.codeView = code4View;

    code4View.enterEnd = ^(NSString * _Nonnull code) {
        [weakSelf bindrequest:code];
    };
    code4View.whc_Size(kWidth- kScaleWidth(40), kScaleWidth(60)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(24), lab2333);

}

- (void)qyFunc_setUpView {
    
    UIView *containerView = [[UIView alloc] init];
    [self.view addSubview:containerView];
    self.containerView = containerView;
    
    UIColor *tColor = kTitleColor222;
    UIFont *tFont = kGlobelRegularFont(14);

    CGFloat titleLabelX = kScaleWidth(40);
    CGFloat titleLabelY = kScaleWidth(15) + kNavigationBarHeight;
    CGFloat titleLabelW = self.view.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(25);
    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH)];
    titleLabel.text = @"绑定手机号";
    titleLabel.textColor = tColor;
    titleLabel.font = kGlobelMediumFont(22);
    [self.view addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *titleLabel2 = [[UILabel alloc] init];
    titleLabel2.text = @"为了您的账户安全，请绑定手机号";
    titleLabel2.textColor = kTitleColor999;
    titleLabel2.font = kGlobelRegularFont(14);
    [self.view addSubview:titleLabel2];
    titleLabel2.whc_LeftSpaceEqualView(titleLabel).whc_TopSpaceToView(10, titleLabel);

    containerView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(kScaleWidth(25), titleLabel2);

    UITextField *qyParm_accountTF = [[UITextField alloc] init];
    qyParm_accountTF.delegate = self;
    qyParm_accountTF.font = tFont;
    qyParm_accountTF.textColor = tColor;
    qyParm_accountTF.placeholder = @"请输入手机号";
    qyParm_accountTF.keyboardType = UIKeyboardTypeNumberPad;
    qyParm_accountTF.clearButtonMode = UITextFieldViewModeWhileEditing;
    qyParm_accountTF.jk_maxLength = 11;
    [qyParm_accountTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    [containerView addSubview:qyParm_accountTF];
    self.qyParm_accountTF = qyParm_accountTF;
    qyParm_accountTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kColor(0xcccccc)} text:@"请输入手机号"];
    UIView *accountLeftView = [[UIView alloc] init];
    accountLeftView.size = CGSizeMake(kScaleWidth(25), kScaleWidth(30));
    UIImageView *phone = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("login_phone_num_left")]];

    [accountLeftView addSubview:phone];
    phone.center = accountLeftView.center;
    qyParm_accountTF.leftView = accountLeftView;
    qyParm_accountTF.leftViewMode = UITextFieldViewModeAlways;
    
    CGFloat marg = kScaleWidth(40);
    qyParm_accountTF.whc_LeftSpace(marg).whc_RightSpace(marg).whc_TopSpace(kScaleWidth(30)).whc_Height(kScaleWidth(35));
    [qyParm_accountTF whc_AddBottomLine:1 lineColor:kLineColor];

    
    UITextField *qyParm_passwordTF = [[UITextField alloc] init];
    qyParm_passwordTF.delegate = self;
    qyParm_passwordTF.font = tFont;
    qyParm_passwordTF.textColor = tColor;
    qyParm_passwordTF.placeholder = @"请输入验证码";
    qyParm_passwordTF.jk_maxLength = 6;
    qyParm_passwordTF.keyboardType = UIKeyboardTypeNumberPad;
    [qyParm_passwordTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    [containerView addSubview:qyParm_passwordTF];
    self.qyParm_passwordTF = qyParm_passwordTF;
    qyParm_passwordTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kColor(0xcccccc)} text:@"请输入验证码"];
    UIView *pwdLeftView = [[UIView alloc] init];
    pwdLeftView.size = CGSizeMake(kScaleWidth(25), kScaleWidth(30));
    UIImageView *pwdlef = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("login_pwd_left")]];

    [pwdLeftView addSubview:pwdlef];
    pwdlef.center = pwdLeftView.center;
    qyParm_passwordTF.leftView = pwdLeftView;
    qyParm_passwordTF.leftViewMode = UITextFieldViewModeAlways;
    qyParm_passwordTF.whc_LeftSpace(marg).whc_RightSpace(marg).whc_TopSpaceToView(kScaleWidth(30), qyParm_accountTF).whc_HeightEqualView(qyParm_accountTF);
    [qyParm_passwordTF whc_AddBottomLine:1 lineColor:kLineColor];
    
    UIView *pwdRightView = [[UIView alloc] init];
    pwdRightView.size = CGSizeMake(kScaleWidth(65), kScaleWidth(30));
    qyParm_passwordTF.rightView = pwdRightView;
    qyParm_passwordTF.rightViewMode = UITextFieldViewModeAlways;
    
    
    UIButton *qyParm_codeButton = [[UIButton alloc] init];
    qyParm_codeButton.enabled = NO;
    [qyParm_codeButton setTitle:@"获取验证码" forState:UIControlStateNormal];
    [qyParm_codeButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    [qyParm_codeButton setTitleColor:kColor(0xCCCCCC) forState:UIControlStateDisabled];
    qyParm_codeButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_codeButton addTarget:self action:@selector(qyFunc_getCode) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_codeButton];
    self.qyParm_codeButton = qyParm_codeButton;
    qyParm_codeButton.whc_RightSpace(marg).whc_CenterYToView(0, qyParm_passwordTF).whc_Width(kScaleWidth(60)).whc_HeightEqualView(qyParm_passwordTF);
    
    
    QYCLA_GradientButton *qyParm_loginButton = [[QYCLA_GradientButton alloc] init];
    qyParm_loginButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_loginButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];

    [qyParm_loginButton setTitle:@"登录" forState:UIControlStateNormal];
    [qyParm_loginButton.titleLabel setFont:kGlobelRegularFont(16)];
    [qyParm_loginButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [qyParm_loginButton setBackgroundColor:kThemeColor];
    [qyParm_loginButton addTarget:self action:@selector(qyFunc_bindPhone) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_loginButton];
    self.qyParm_bindButton = qyParm_loginButton;
    qyParm_loginButton.whc_Size(kScaleWidth(240), kScaleWidth(40)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(40), qyParm_passwordTF);
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [qyParm_loginButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(20)];
    });


    
    if (self.qyParm_check_flg.isNotBlank) {
        [qyParm_loginButton setTitle:@"更换手机号" forState:UIControlStateNormal];
    } else {
        [qyParm_loginButton setTitle:@"绑定" forState:UIControlStateNormal];
    }
    
    return;;

    if (self.qyParm_isFromRegist == YES) {
        UIButton *qyParm_jumpButton = [[UIButton alloc] init];
        [qyParm_jumpButton setTitle:@"跳过，先不填写" forState:UIControlStateNormal];
        [qyParm_jumpButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        qyParm_jumpButton.titleLabel.font = kGlobelRegularFont(12);
        [qyParm_jumpButton addTarget:self action:@selector(qyFunc_jump) forControlEvents:UIControlEventTouchUpInside];
        [containerView addSubview:qyParm_jumpButton];
        self.qyParm_jumpButton = qyParm_jumpButton;
        
        qyParm_jumpButton.whc_TopSpaceToView(kScaleWidth(14), qyParm_loginButton).whc_WidthEqualView(qyParm_loginButton).whc_CenterXToView(0, qyParm_loginButton).whc_Height(kScaleWidth(14));
    }
}

- (void)qyFunc_bindPhone {
    if (!self.qyParm_accountTF.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入手机号"];
        return;
    }
    if (!self.qyParm_passwordTF.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入验证码"];
        return;
    }
    [self bindrequest:self.qyParm_passwordTF.text];
}

- (void)bindrequest:(NSString *)pwd {
    NSString *path;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("phone")] = self.qyParm_accountTF.text;

    parameters[kHMD("code")] = pwd;

    if (self.qyParm_check_flg.isNotBlank) {
        path = kHMD("user/bind/changePhone");
        parameters[kHMD("check_flg")] = self.qyParm_check_flg;
    } else {
        path = kHMD("user/bind/phone");
    }
    
    MJWeakSelf
    if (self.url.isNotBlank) {
        path = self.url;
        self.parms[kHMD("phone")] = parameters[kHMD("phone")];
        self.parms[kHMD("code")] = parameters[kHMD("code")];
    
        [[RequestManager shareInstance] qyFunc_requestWithPath:path pamameters:self.parms qySucHandler:^(id  _Nonnull responseObject) {
            NSDictionary *data = [responseObject valueForKey:@"d"];
            [weakSelf loginSuc:data];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        } showLoading:true];
        
        return;;
    }

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:path pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        [Toast showTipsViewWithString:@"手机绑定成功!"];
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_phone = self.qyParm_accountTF.text;
        qyParm_userModel.account_login_method_flg = @"Y";
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        [QYCLA_MGJRouter openURL:qyParm_MCOUserBindPhoneSuccessRouter];
        [self qyFunc_remove];

        if (self.qyParm_isFromRegist == YES) {
            [self qyFunc_jump];
        } else {
            if (self.isQuick) {
                [self dismissViewControllerAnimated:true completion:nil];
            }else{
                [self.navigationController popViewControllerAnimated:YES];
            }
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:YES];
}


- (void)qyFunc_jump {
    
    [QYCLA_YZEGlobalTool qyFunc_autoChooseRoot];
    
}

- (void)didMoveToParentViewController:(UIViewController *)parent {
    if (parent == nil) {
        
        if (self.qyParm_isFromRegist == YES) {
        }
    }
}

- (void)loginSuc:(NSDictionary *)data {
    
    QYCLA_UserModel *zyxqAttrb_userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
    [QYCLA_UserDefaults qyFunc_storeUserModel:zyxqAttrb_userModel];
    
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if ([zyxqAttrb_userModel.register_flg isEqualToString:@"Y"]) {
            [QYCLA_UserDefaults qyFunc_storeHomeGuidance:true];
        }
        [weakSelf qyFunc_autoChooseNextController];
        [weakSelf qyFunc_remove];
    });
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


- (void)qyFunc_getCode {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("phone")] = self.qyParm_accountTF.text;

    NSString *rul = kHMD("account/verifycode/bindPhone");
    if (self.url.isNotBlank) {
        rul = kHMD("account/verifycode/register");
    }

    [[RequestManager shareInstance] qyFunc_requestWithPath:rul pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
            self.qyParm_leftTime = 60;
            self.qyParm_codeButton.enabled = NO;
            
            [self.qyParm_codeButton setTitle:[NSString stringWithFormat:@"%ldS", self.qyParm_leftTime] forState:UIControlStateNormal];

            
            [self qyFunc_addTimer];
            
        if (self.isQuick) {
            
            self.qyParm_codeButton.titleLabel.font = kGlobelRegularFont(14);
            [self.qyParm_codeButton setBackgroundImage:[UIImage new] forState:UIControlStateNormal];
            [self.qyParm_codeButton setBackgroundImage:[UIImage new] forState:UIControlStateDisabled];
            self.qyParm_codeButton.whc_RightSpace(kScaleWidth(36)).whc_WidthAuto();
            [self.qyParm_codeButton setTitleColor:kThemeColor forState:UIControlStateNormal];
            [self.qyParm_codeButton setTitleColor:kColor(0xCCCCCC) forState:UIControlStateDisabled];
            [UIView animateWithDuration:0.3 animations:^{
                self.qyParm_accountTF.alpha = 0;
                UILabel *lab = [self.view viewWithTag:23333];
                lab.text = @"输入验证码";
                UILabel *lab2 = self.rightView.subviews[0];
                lab2.text = kstrForMat(@"短信已发送到 ", self.qyParm_accountTF.text);
                self.rightView.mj_x = 0;
            }];
            [self.codeView clickMaskView];
        }else{
            [self.qyParm_passwordTF becomeFirstResponder];
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:YES];
}

- (void)qyFunc_addTimer {
    if (!self.timer) {
        self.timer = [NSTimer timerWithTimeInterval:1 target:self selector:@selector(timeAction) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    }
}


- (void)timeAction {
    
    
    
    self.qyParm_leftTime--;
    [self.qyParm_codeButton setTitle:self.isQuick?[NSString stringWithFormat:@"重新获取 %ldS", self.qyParm_leftTime]:[NSString stringWithFormat:@"%ldS", self.qyParm_leftTime] forState:UIControlStateNormal];

    if (self.qyParm_leftTime <= 0) {
        self.qyParm_codeButton.enabled = YES;
        [self.qyParm_codeButton setTitle:@"重新获取" forState:UIControlStateNormal];
        [self qyFunc_removeTimer];
    } else {
        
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


- (void)textFieldDidChange:(UITextField *)textField {
    
    kLog(@"---%@", textField.text);
    
    if (textField == self.qyParm_accountTF) {
        
        if (textField.text.length > 0) {
            self.qyParm_codeButton.enabled = YES;
        } else {
            self.qyParm_codeButton.enabled = NO;
        }
        
    }
    
    
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
{
    
    if([string isEqualToString:@"\n"]){




        [textField resignFirstResponder];
        return NO;
    } else if ([string isEqualToString:@""]) {




        [self textFieldDidChange:textField];
        return YES;
    } else {
        return YES;
    }
    
}




- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(270));
}

- (BOOL)shouldAnimatePresentingVC{
    return YES;
}

- (BOOL)showDragIndicator {
    return NO;
}

- (BOOL)isPanScrollEnabled{
    return false;
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer{
    CGPoint loc = [panGestureRecognizer locationInView:self.view];
    return !CGRectContainsPoint(self.view.frame, loc);
}


@end
