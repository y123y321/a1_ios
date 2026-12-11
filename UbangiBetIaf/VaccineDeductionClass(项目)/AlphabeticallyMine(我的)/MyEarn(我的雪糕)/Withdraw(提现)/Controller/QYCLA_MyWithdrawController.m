
#import "QYCLA_MyWithdrawController.h"
#import "QYCLA_MyWithdrawView.h"
#import "QYCLA_MyWithdrawInfoView.h"
#import "QYCLA_MyWithdrawSpecificationView.h"
#import "KPLBACAS_CZHAlertView.h"
#import "UIViewController+SWEET_NewTT_Extension.h"
#import "QYCLA_WithdrawRecordController.h"
@interface QYCLA_MyWithdrawController ()
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) QYCLA_MyWithdrawView *ttvoice_sweet_newtt_withdrawView;
@property (nonatomic, weak) QYCLA_MyWithdrawInfoView *ttvoice_sweet_newtt_infoView;
@property (nonatomic, weak) QYCLA_MyWithdrawSpecificationView *ttvoice_sweet_newtt_specificationView;
@property (nonatomic, weak) UIButton *ttvoice_sweet_newtt_withdrawButton;
@end

@implementation QYCLA_MyWithdrawController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.navigationItem.title = @"提现";
    self.view.backgroundColor = YZEGlobalBackgroundColor;
    
    [self ttvoiceFc_setUpView];
    
    [self yze_addObserver];
    
    
    
}




- (void)yze_addObserver {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
}





- (void)ttvoiceFc_setUpView {
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    scrollView.backgroundColor = [UIColor clearColor];
    [scrollView ttvoiceFc_contentInsetAdjustmentBehavior];
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    
    QYCLA_MyWithdrawView *ttvoice_sweet_newtt_withdrawView = [[QYCLA_MyWithdrawView alloc] init];
    
    if (self.type == YZEMyWithdrawGift) {
        [ttvoice_sweet_newtt_withdrawView ttvoiceFc_updateCanWithdraw:[QYCLA_UserDefaults ttvoiceFc_getUserModel].user_dot];
    } else if (self.type == YZEMyWithdrawShare) {
        [ttvoice_sweet_newtt_withdrawView ttvoiceFc_updateCanWithdraw:[QYCLA_UserDefaults ttvoiceFc_getUserModel].user_cash];
    }
    [scrollView addSubview:ttvoice_sweet_newtt_withdrawView];
    self.ttvoice_sweet_newtt_withdrawView = ttvoice_sweet_newtt_withdrawView;
    
    
    QYCLA_MyWithdrawInfoView *ttvoice_sweet_newtt_infoView = [[QYCLA_MyWithdrawInfoView alloc] init];
    [scrollView addSubview:ttvoice_sweet_newtt_infoView];
    self.ttvoice_sweet_newtt_infoView = ttvoice_sweet_newtt_infoView;
    
    QYCLA_MyWithdrawSpecificationView *ttvoice_sweet_newtt_specificationView = [[QYCLA_MyWithdrawSpecificationView alloc] init];
    [scrollView addSubview:ttvoice_sweet_newtt_specificationView];
    self.ttvoice_sweet_newtt_specificationView = ttvoice_sweet_newtt_specificationView;
    
    
    UIButton *ttvoice_sweet_newtt_withdrawButton = [[UIButton alloc] init];
    ttvoice_sweet_newtt_withdrawButton.backgroundColor = YZEGlobalPurpleColor;
    ttvoice_sweet_newtt_withdrawButton.titleLabel.font = YZEGlobleRegularFont(14);
    [ttvoice_sweet_newtt_withdrawButton setTitle:@"确认提现" forState:UIControlStateNormal];
    [ttvoice_sweet_newtt_withdrawButton setTitleColor:YZEColor(0xffffff) forState:UIControlStateNormal];
    [ttvoice_sweet_newtt_withdrawButton addTarget:self action:@selector(yze_touchWithdraw) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:ttvoice_sweet_newtt_withdrawButton];
    self.ttvoice_sweet_newtt_withdrawButton = ttvoice_sweet_newtt_withdrawButton;
    
}



- (void)yze_touchWithdraw {
    
    
    if (!self.ttvoice_sweet_newtt_withdrawView.ttvoice_sweet_newtt_withdrawTF.text.isNotBlank) {
        [self.ttvoice_sweet_newtt_withdrawView.ttvoice_sweet_newtt_withdrawTF becomeFirstResponder];
        [QYCLA_Toast showTipsViewWithString:@"请输入提现金额"];
        return;
    }
    
    if ([self.ttvoice_sweet_newtt_withdrawView.ttvoice_sweet_newtt_withdrawTF.text floatValue] < [[QYCLA_UserDefaults ttvoiceFc_getConfigModel].withdraw_min_money floatValue]) {
        [self.ttvoice_sweet_newtt_withdrawView.ttvoice_sweet_newtt_withdrawTF becomeFirstResponder];
        [QYCLA_Toast showTipsViewWithString:@"输入的提现金额小于最低提现金额"];
        return;
    }
    
    if (!self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_accountTF.text.isNotBlank) {
        [self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_accountTF becomeFirstResponder];
        return;
    }
    
    if (!self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_nameTF.text.isNotBlank) {
        [self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_nameTF becomeFirstResponder];
        return;
    }
    
    if (!self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_codeTF.text.isNotBlank) {
        [self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_codeTF becomeFirstResponder];
        [QYCLA_Toast showTipsViewWithString:@"请填写手机验证码"];
        return;
    }
    NSString *category;
    if (self.type == YZEMyWithdrawGift) {
        category = NewTiantong(((char []) {206, 197, 222, 0}));

    } else if (self.type == YZEMyWithdrawShare) {
        category = NewTiantong(((char []) {201, 203, 217, 194, 0}));

    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[NewTiantong(((char []) {201, 203, 222, 207, 205, 197, 216, 211, 0}))] = category;

    parameters[NewTiantong(((char []) {201, 203, 217, 194, 0}))] = self.ttvoice_sweet_newtt_withdrawView.ttvoice_sweet_newtt_withdrawTF.text;

    
    [[QYCLA_RequestManager shareInstance] ttvoiceFc_requestWithPath:NewTiantong(((char []) {223, 217, 207, 216, 133, 221, 195, 222, 194, 206, 216, 203, 221, 133, 201, 203, 198, 201, 223, 198, 203, 222, 207, 249, 207, 216, 220, 195, 201, 207, 233, 194, 203, 216, 205, 207, 0})) pamameters:parameters sweet_newtt_successHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *service_charge = [NSString stringWithFormat:@"%@", [data valueForKey:@"service_charge"]];
        NSString *notice = [NSString stringWithFormat:@"%@", [data valueForKey:@"notice"]];
        
        KPLBACAS_CZHAlertView *ttvoice_newtt_alertView = [KPLBACAS_CZHAlertView ttvoiceFc_alertViewWithTitle:[NSString stringWithFormat:@"确认提现？\n本次提现手续费￥%@", service_charge] message:notice preferredStyle:CZHAlertViewStyleAlert newtt_animationStyle:CZHAlertViewAnimationStyleTransparent];
        
        ttvoice_newtt_alertView.messageColor = YZEGlobalPurpleColor;
        
        CZHAlertItem *cancel = [CZHAlertItem ttvoiceFc_itemWithTitle:@"取消" style:CZHAlertItemStyleCancel handler:nil];
        
        CZHAlertItem *ttvoice_sweet_newtt_sure = [CZHAlertItem ttvoiceFc_itemWithTitle:@"确认" titleColor:YZEGlobalPurpleColor style:CZHAlertItemStyleDefault handler:^(CZHAlertItem *item) {
            
            [self yze_withdraw];
            
        }];
        
        [ttvoice_newtt_alertView ttvoiceFc_addAlertItem:cancel];
        [ttvoice_newtt_alertView ttvoiceFc_addAlertItem:ttvoice_sweet_newtt_sure];
        [ttvoice_newtt_alertView ttvoiceFc_showView];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } sweet_newtt_failureHandler:^(NSError * _Nonnull error) {
        
    } ttvoice_endRefresh:^{
        
    } showLoading:YES];
    
   
}

- (void)yze_withdraw {
    
    
    NSString *category;
    if (self.type == YZEMyWithdrawGift) {
        category = NewTiantong(((char []) {206, 197, 222, 0}));

    } else if (self.type == YZEMyWithdrawShare) {
        category = NewTiantong(((char []) {201, 203, 217, 194, 0}));

    }

    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[NewTiantong(((char []) {201, 203, 222, 207, 205, 197, 216, 211, 0}))] = category;

    parameters[NewTiantong(((char []) {201, 203, 217, 194, 0}))] = self.ttvoice_sweet_newtt_withdrawView.ttvoice_sweet_newtt_withdrawTF.text;

    parameters[NewTiantong(((char []) {201, 203, 217, 194, 0}))] = self.ttvoice_sweet_newtt_withdrawView.ttvoice_sweet_newtt_withdrawTF.text;

    parameters[NewTiantong(((char []) {201, 197, 206, 207, 0}))] = self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_codeTF.text;

    parameters[NewTiantong(((char []) {203, 201, 201, 197, 223, 196, 222, 0}))] = self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_accountTF.text;

    parameters[NewTiantong(((char []) {196, 203, 199, 207, 0}))] = self.ttvoice_sweet_newtt_infoView.ttvoice_sweet_newtt_nameTF.text;

    
    
    
    [[QYCLA_RequestManager shareInstance] ttvoiceFc_requestWithPath:NewTiantong(((char []) {223, 217, 207, 216, 133, 221, 195, 222, 194, 206, 216, 203, 221, 133, 203, 206, 206, 0})) pamameters:parameters sweet_newtt_successHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *user_cash = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_cash"]];
        NSString *user_dot = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_dot"]];
        NSString *user_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_coin"]];
        
        QYCLA_UserModel *ttvoice_sweet_newtt_userModel = [QYCLA_UserDefaults ttvoiceFc_getUserModel];
        ttvoice_sweet_newtt_userModel.user_dot = user_dot;
        ttvoice_sweet_newtt_userModel.user_cash = user_cash;
        ttvoice_sweet_newtt_userModel.user_coin = user_coin;
        [QYCLA_UserDefaults ttvoiceFc_storeUserModel:ttvoice_sweet_newtt_userModel];
        
        if (self.ttvoice_sweet_newtt_withdrawSuccessHandler) {
            self.ttvoice_sweet_newtt_withdrawSuccessHandler();
        }
        
        if (self.type == YZEMyWithdrawGift) {
            [self.ttvoice_sweet_newtt_withdrawView ttvoiceFc_updateCanWithdraw:user_dot];
        } else if (self.type == YZEMyWithdrawShare) {
            [self.ttvoice_sweet_newtt_withdrawView ttvoiceFc_updateCanWithdraw:user_cash];
        }
        
        
        QYCLA_WithdrawRecordController *record = [[QYCLA_WithdrawRecordController alloc] init];
        [self.navigationController pushViewController:record animated:YES];
        
        
        [self ttvoiceFc_removeViewControllerFromNavigationController:@[self]];
        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        
    } sweet_newtt_failureHandler:^(NSError * _Nonnull error) {
        
    } ttvoice_endRefresh:^{
        
    } showLoading:YES];
    
}


- (void)keyboardWillChangeFrame:(NSNotification *)notification {
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGFloat ttvoice_sweet_newtt_keyboardY = keyboardFrame.origin.y;
    CGFloat keyboardH = keyboardFrame.size.height;
    
    UIWindow *keyWindow = [[UIApplication sharedApplication] keyWindow];
    UIView *firstResponder = [keyWindow performSelector:@selector(firstResponder)];
    
    
    CGRect rect = [firstResponder convertRect:firstResponder.frame toView:self.view];

    
    [UIView animateWithDuration:duration animations:^{
        
        if (ttvoice_sweet_newtt_keyboardY == YZEScreenHeight) {
            self.scrollView.top = 0;
            
        } else {
            
            if (firstResponder == self.ttvoice_sweet_newtt_withdrawView.ttvoice_sweet_newtt_withdrawTF) {
                self.scrollView.top = 0;
            } else {
                
                if (self.view.height - CGRectGetMaxY(rect) - YZE_ScaleWidth(30) > keyboardH) {
                    self.scrollView.top = 0;
                } else {
                    self.scrollView.top = self.view.height - CGRectGetMaxY(rect)  -  keyboardH - YZE_ScaleWidth(30);
                }
            }
        }
    }];
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    self.scrollView.frame = self.view.bounds;
    
    
    
    
    CGFloat withdrawViewX = 0;
    CGFloat withdrawViewY = 0;
    CGFloat withdrawViewW = self.scrollView.width - withdrawViewX * 2;
    CGFloat withdrawViewH = YZE_ScaleWidth(154);
    self.ttvoice_sweet_newtt_withdrawView.frame = CGRectMake(withdrawViewX, withdrawViewY, withdrawViewW, withdrawViewH);
    
    CGFloat infoViewX = withdrawViewX;
    CGFloat infoViewY = self.ttvoice_sweet_newtt_withdrawView.bottom + YZE_ScaleWidth(10);
    CGFloat infoViewW = withdrawViewW;
    CGFloat infoViewH = YZE_ScaleWidth(156);
    self.ttvoice_sweet_newtt_infoView.frame = CGRectMake(infoViewX, infoViewY, infoViewW, infoViewH);
    
    CGFloat specificationViewX = withdrawViewX;
    CGFloat specificationViewY = self.ttvoice_sweet_newtt_infoView.bottom;
    CGFloat specificationViewW = withdrawViewW;
    CGFloat specificationViewH = YZE_ScaleWidth(200);
    self.ttvoice_sweet_newtt_specificationView.frame = CGRectMake(specificationViewX, specificationViewY, specificationViewW, specificationViewH);
    
    CGFloat withdrawButtonX = YZEGlobalMargin16;
    CGFloat withdrawButtonH = YZE_ScaleWidth(35);
    CGFloat withdrawButtonY = self.view.height - withdrawButtonH - YZE_ScaleWidth(50) - YZESafeAreaBottomHeight;
    CGFloat withdrawButtonW = self.scrollView.width - withdrawButtonX * 2;
    self.ttvoice_sweet_newtt_withdrawButton.frame = CGRectMake(withdrawButtonX, withdrawButtonY, withdrawButtonW, withdrawButtonH);
    [self.ttvoice_sweet_newtt_withdrawButton ttvoiceFc_cornerAllCornersWithCornerRadius:self.ttvoice_sweet_newtt_withdrawButton.height * 0.5];
    
    self.scrollView.contentSize = CGSizeMake(0, self.ttvoice_sweet_newtt_specificationView.bottom);
    
}

- (void)dealloc {
 
    [[NSNotificationCenter defaultCenter] removeObserver:self];
 
    [self.ttvoice_sweet_newtt_infoView ttvoiceFc_remove];
    
}

@end
