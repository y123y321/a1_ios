
#import "QYCLA_UpdatePwdVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_XZTimeCountdown.h"
#import "NSString+AES.h"
#import "UITextField+JKInputLimit.h"

@interface QYCLA_UpdatePwdVC ()<UITextFieldDelegate>

@end

@implementation QYCLA_UpdatePwdVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"设置密码";
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    
    [self setupData];
    if (!self.forgetPwd && ![[QYCLA_UserDefaults qyFunc_getUserModel].has_password isEqualToString:@"N"]) {

        self.gk_navRightBarButtonItem =[UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(fotge) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"忘记密码"];
    }
}

- (void)fotge {
    QYCLA_UpdatePwdVC *vc = [QYCLA_UpdatePwdVC new];
    vc.forgetPwd = true;
    [self.navigationController pushViewController:vc animated:true];
    
    NSMutableArray *marr = [[NSMutableArray alloc]initWithArray:self.navigationController.viewControllers];
        for (UIViewController *vc in marr) {
            if ([vc isKindOfClass:[QYCLA_UpdatePwdVC class]]) {
                QYCLA_UpdatePwdVC *vc1 = (QYCLA_UpdatePwdVC *)vc;
                if (!vc1.forgetPwd) {
                    [marr removeObject:vc1];
                }
                break;
            }
        }
    self.navigationController.viewControllers = marr;
}

- (void)setupData {
    NSMutableArray *arr1 = [NSMutableArray array];
    NSMutableArray *arr2 = [NSMutableArray array];
    if (self.forgetPwd) {
        [arr1 addObjectsFromArray:@[@"手机号",@"验证码",@"新密码",@"确认密码"]];
        [arr2 addObjectsFromArray:@[[QYCLA_UserDefaults qyFunc_getUserModel].user_phone,@"请输入验证码",@"6-20位数字/英文密码",@"请确认新密码"]];
    }else{
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].has_password isEqualToString:@"N"]) {

            [arr1 addObjectsFromArray:@[@"设置密码",@"确认密码",@"验证码"]];
            [arr2 addObjectsFromArray:@[@"6-20位数字/英文密码",@"确认密码",@"请输入验证码"]];
        }else{
            [arr1 addObjectsFromArray:@[@"原密码",@"新密码",@"确认密码"]];
            [arr2 addObjectsFromArray:@[@"请输入原密码",@"请输入新密码",@"请确认新密码"]];
        }
    }

    
    UIView *bgView = [UIView new];
    bgView.backgroundColor = kWhiteColor;
    bgView.layer.cornerRadius = 12;
    bgView.tag = 11;
    
    WHC_StackView *staView = [WHC_StackView new];
    [bgView addSubview:staView];
    staView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_HeightAuto();
    staView.whc_Orientation = Vertical;
    staView.whc_SubViewHeight = 68;
    staView.tag = 12;

    for (int i = 0; i < arr1.count; i++) {
        UIView *view = [self backView:arr1[i] :arr2[i]];
            [staView addSubview:view];
    }
    [staView whc_StartLayout];

    [self.view addSubview:bgView];
    bgView.whc_TopSpace(8 + kNavigationBarHeight).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_BottomSpaceEqualViewOffset(staView, -100);
    
    UIButton *but1 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"提交"];
    but1.backgroundColor = kThemeColor;
    but1.layer.cornerRadius = 20;
    [bgView addSubview:but1];
    but1.whc_CenterX(0).whc_BottomSpace(20).whc_Size(250, 40);
    [but1 addTarget:self action:@selector(touchPost:) forControlEvents:UIControlEventTouchUpInside];
}

- (UIView *)backView :(NSString *)text  :(NSString *)plearc {
    UIView *view = [UIView new];
    UILabel *lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab.text = text;
    lab.tag = 88;
    [view addSubview:lab];
    lab.whc_TopSpace(16).whc_BottomSpace(0).whc_LeftSpace(kMargin16);
    UILabel *line = [UILabel new];
    line.backgroundColor = kLineColor;
    [view addSubview:line];
    line.whc_BottomSpace(0).whc_LeftSpace(16).whc_RightSpace(kMargin16).whc_Height(1);
    
    UITextField *tex = [UITextField new];
    tex.placeholder = plearc;
    tex.font = kGlobelRegularFont(14);
    tex.textColor = kTitleColor222;
    [view addSubview:tex];
    tex.whc_LeftSpace(kScaleWidth(88)).whc_CenterYToView(0, lab).whc_RightSpace(kMargin16);
    tex.keyboardType = UIKeyboardTypeASCIICapable;
    tex.delegate = self;
    tex.tag = 99;
    if ([text isEqualToString:@"验证码"]) {
        UIButton *but1 = [UIButton newBtnByPram:kTitleColor222 font:kGlobelRegularFont(12) title:@"获取验证码"];
        [view addSubview:but1];
        but1.whc_CenterYToView(0, tex).whc_RightSpace(kMargin16);
        [but1 addTarget:self action:@selector(touchGetCode:) forControlEvents:UIControlEventTouchUpInside];
        
        tex.keyboardType = UIKeyboardTypeNumberPad;
        tex.whc_RightSpace(kScaleWidth(76));
    }else if ([text isEqualToString:@"手机号"]){
        tex.text = plearc;
        tex.enabled = false;
    }
    if ([text containsString:@"密码"]) {
        tex.secureTextEntry = true;
        tex.jk_maxLength = 20;
    }
    
    return view;
}

- (void)touchGetCode:(UIButton *)sender {
    MJWeakSelf
    [self gettCode:^{
        sender.userInteractionEnabled = false;
        [sender setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        [[QYCLA_XZTimeCountdown qyFunc_sharedTime]StarTime:60 qyParm_timeCallBack:^(NSString * _Nonnull time, NSInteger second) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [sender setTitle:kstrForMat(@(second).stringValue, @"s")  forState:UIControlStateNormal];

                if (second == 0) {
                    sender.userInteractionEnabled = true;
                    [sender setTitleColor:kTitleColor222 forState:UIControlStateNormal];
                    [sender setTitle:@"获取验证码" forState:UIControlStateNormal];
                }
            });
        }];
    }];
}


- (void)touchPost:(UIButton *)sender {
    UIView *view = [[self.view viewWithTag:11]viewWithTag:12];
    NSString *code = @"";

    NSString *oldPwd = @"";

    NSString *newPwd = @"";

    NSString *oldPwd2 = @"";

    for (UIView *view1 in view.subviews) {
        UILabel *lab = [view1 viewWithTag:88];
        UITextField *tex = [view1 viewWithTag:99];
        if ([lab.text isEqualToString:@"验证码"]) {
            code = tex.text;
            if (tex.text.length == 0) {
                [Toast showTipsViewWithString:@"请输入验证码"];
                return;
            }
            break;
        }
    }
    
    if (self.forgetPwd) {
        oldPwd = ((UITextField *)[view.subviews[2] viewWithTag:99]).text;
        newPwd = ((UITextField *)[view.subviews[3] viewWithTag:99]).text;
    }else{
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].has_password isEqualToString:@"N"]) {

            oldPwd = ((UITextField *)[view.subviews[0] viewWithTag:99]).text;
            newPwd = ((UITextField *)[view.subviews[1] viewWithTag:99]).text;
        }else{
            oldPwd = ((UITextField *)[view.subviews[1] viewWithTag:99]).text;
            newPwd = ((UITextField *)[view.subviews[2] viewWithTag:99]).text;
            oldPwd2 = ((UITextField *)[view.subviews[0] viewWithTag:99]).text;
            if (oldPwd2.length == 0) {
                [Toast showTipsViewWithString:@"请输入原密码"];
                return;
            }
            code = @"no";

        }
    }
    if (![oldPwd isEqualToString:newPwd]) {
        [Toast showTipsViewWithString:@"密码不一致"];
        return;
    }

    if (![newPwd qyFunc_checkPassword]) {
        [Toast showTipsViewWithString:@"请输入6-20位数字/英文密码"];
        return;
    }
    
    newPwd = [newPwd qyFunc_encryptWithAES2];
    NSMutableDictionary *dic = @{kHMD("new_password"):newPwd}.mutableCopy;
    if (oldPwd2.length > 0) {
        oldPwd2 = [oldPwd2 qyFunc_encryptWithAES2];
        [dic setObject:oldPwd2 forKey:kHMD("old_password")];
    }
    if (![code isEqualToString:@"no"]) {

        [dic setObject:code forKey:kHMD("code")];

    }
    [self settingPwd:dic];
}

- (void)settingPwd:(NSDictionary *)parms {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_settingPwdWithParameters:parms qySucHandler:^(id  _Nonnull responseObject) {
        [Toast showTipsViewWithString:@"设置成功"];
        [weakSelf.navigationController popViewControllerAnimated:true];
    }];
}



- (void)gettCode:(void (^)(void))succ {
    [QYCLA_CommonRequestManager qyFunc_getCodeByPwdWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        if (succ) {
            succ();
        }
    }];

}


- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [[QYCLA_XZTimeCountdown qyFunc_sharedTime] stop];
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
