//
//  QYCLA_LoginThreeBindPhoneVC.m
//  QYPUCT
//
//  Created by wqw on 2022/5/9.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_LoginThreeBindPhoneVC.h"
#import "WHC_AutoLayout.h"
#import "AppDelegate.h"
#import "UITextField+JKInputLimit.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_WQWEnterCodeVC.h"
#import "QYCLA_SelectSexVC.h"

@interface QYCLA_LoginThreeBindPhoneVC ()<UITextFieldDelegate>
@property (nonatomic, weak) UITextField *qyParm_accountTF;

@end

@implementation QYCLA_LoginThreeBindPhoneVC

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self.view endEditing:true];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kWhiteColor;
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    [self qyFunc_setUpView];
}

- (void)qyFunc_setUpView {
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("login_bgn1")];

    [self.view addSubview:img1];
    img1.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_HeightWidthRatio(0.84);
    
    UIView *containerView = [[UIView alloc] init];
    [self.view addSubview:containerView];
    containerView.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kNavigationBarHeight+kScaleWidth(88)).whc_Height(kScaleWidth(350));
    
    UIColor *tColor = kTitleColor222;
    UIFont *tFont = kGlobelRegularFont(13.5);

    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(24)];
    lab1.text = @"绑定手机号";
    [containerView addSubview:lab1];

    UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
    lab2.text = @"新用户需要绑定手机号才能使用";
    [containerView addSubview:lab2];

    
    
    UITextField *tex = [UITextField new];
    tex.placeholder = @"请输入手机号码";
    tex.font = kGlobelMediumFont(16);
    tex.textColor = kTitleColor222;
    tex.backgroundColor = kBackgroundColor;
    [containerView addSubview:tex];
    tex.layer.cornerRadius = kScaleWidth(29);
    tex.delegate = self;
    tex.jk_maxLength = 11;
    tex.leftViewMode = UITextFieldViewModeAlways;
    tex.keyboardType = UIKeyboardTypeNumberPad;
    tex.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(24), 40)];
    tex.leftViewMode = UITextFieldViewModeAlways;
    tex.rightView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(24), 40)];
    tex.rightViewMode = UITextFieldViewModeAlways;
    self.qyParm_accountTF = tex;

    QYCLA_GradientButton *qyParm_loginButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_loginButton setTitle:@"获取验证码" forState:UIControlStateNormal];
    [qyParm_loginButton.titleLabel setFont:kGlobelRegularFont(16)];
    [qyParm_loginButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    qyParm_loginButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_loginButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_loginButton addTarget:self action:@selector(qyFunc_getCode) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_loginButton];
    kCornerViewBorderRadius(qyParm_loginButton, kScaleWidth(20), 0, [UIColor clearColor]);
    
    
    lab1.whc_TopSpace(0).whc_CenterX(0);
    lab2.whc_TopSpaceToView(kScaleWidth(12), lab1).whc_CenterX(0);
    tex.whc_TopSpaceToView(kScaleWidth(24), lab2).whc_CenterX(0).whc_Size(kScaleWidth(295), kScaleWidth(58));
    
    qyParm_loginButton.whc_Size(kScaleWidth(240), kScaleWidth(40)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(60), tex);
}

- (void)qyFunc_getCode2:(BOOL)change {
    
    MJWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("phone")] = self.qyParm_accountTF.text;
    
    
    NSString *rul = kHMD("account/verifycode/register");
  

    [[RequestManager shareInstance] qyFunc_requestWithPath:rul pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        QYCLA_WQWEnterCodeVC *vc = [QYCLA_WQWEnterCodeVC new];
        vc.loginByCode = ^(NSString * _Nonnull code ,NSString * _Nonnull phone) {
            [weakSelf qyFunc_touchLogin:code :phone];
        };
        vc.changeDevice = change;
        vc.phone = weakSelf.qyParm_accountTF.text;
        [weakSelf.navigationController pushViewController:vc animated:true];
        weakSelf.qyParm_accountTF.text = @"";
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)qyFunc_getCode {
    if (self.qyParm_accountTF.text.length <= 0) {
        [self.qyParm_accountTF becomeFirstResponder];
        [Toast showTipsViewWithString:@"请输入手机号"];
        return;
    }
    [self.view endEditing:YES];

    [self qyFunc_getCode2:false];
}


- (void)qyFunc_touchLogin:(NSString *)pwd :(NSString *)phone{
    
    
    MJWeakSelf
    self.parms[kHMD("phone")] = phone;
    self.parms[kHMD("code")] = pwd;
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:self.url pamameters:self.parms qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        [weakSelf loginSuc:data];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
        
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








- (void)textFieldDidChange:(UITextField *)textField {
    
    kLog(@"---%@", textField.text);
    
    if (textField == self.qyParm_accountTF) {
        
//        if (textField.text.length > 0) {
//            self.qyParm_codeButton.enabled = YES;
//        } else {
//            self.qyParm_codeButton.enabled = NO;
//        }
        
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




@end
