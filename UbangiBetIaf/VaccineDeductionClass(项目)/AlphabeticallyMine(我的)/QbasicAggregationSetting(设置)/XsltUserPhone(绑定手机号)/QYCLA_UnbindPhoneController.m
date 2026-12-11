
#import "QYCLA_UnbindPhoneController.h"
#import "QYCLA_BindPhoneController.h"
#import "UIViewController+Extension.h"
@interface QYCLA_UnbindPhoneController ()
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_phoneLabel;
@property (nonatomic, weak) UIButton *qyParm_exchangePhoneButton;
@property (nonatomic, weak) UIView *qyParm_codeView;
@property (nonatomic, weak) UITextField *qyParm_codeTF;
@property (nonatomic, weak) UIButton *qyParm_codeButton;
@property (nonatomic, weak) UIButton *qyParm_nextStepButton;
@property (nonatomic, assign) NSInteger qyParm_leftTime;
@property (nonatomic, strong) NSTimer *timer;

@end

@implementation QYCLA_UnbindPhoneController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.gk_navTitle = @"已绑定手机号";


    [self qyFunc_setUpView];
    
    [self qyFunc_addObserver];
}

- (void)qyFunc_addObserver {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
}



- (void)keyboardWillChangeFrame:(NSNotification *)notification {
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGFloat qyParm_keyboardY = keyboardFrame.origin.y;
    
    
    [UIView animateWithDuration:duration animations:^{
        
        if (qyParm_keyboardY == kHeight) {
            self.containerView.top = 0;
            
        } else {
            self.containerView.top = qyParm_keyboardY - self.qyParm_nextStepButton.bottom - kScaleWidth(10) - kNavigationBarHeight;
        }
    }];
    
}



- (void)qyFunc_setUpView {
    
    UIView *containerView = [[UIView alloc] init];
    [self.view addSubview:containerView];
    self.containerView = containerView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"你已绑定手机号";
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor999;
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_phoneLabel = [[UILabel alloc] init];
    qyParm_phoneLabel.text = [[QYCLA_UserDefaults qyFunc_getUserModel].user_phone qyFunc_replaceWithAsteriskFromIndex:4 toIndex:4];
    qyParm_phoneLabel.font = kGlobelRegularFont(33);
    qyParm_phoneLabel.textColor = kTitleColor222;
    qyParm_phoneLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:qyParm_phoneLabel];
    self.qyParm_phoneLabel = qyParm_phoneLabel;
    
    
    UIView *qyParm_codeView = [[UIView alloc] init];
    qyParm_codeView.alpha = 0;
    qyParm_codeView.backgroundColor = kRGBColor(0x000000, 0.05);
    [containerView addSubview:qyParm_codeView];
    self.qyParm_codeView = qyParm_codeView;
    
    
    UITextField *qyParm_codeTF = [[UITextField alloc] init];
    qyParm_codeTF.font = kGlobelRegularFont(16);
    qyParm_codeTF.textColor = kTitleColor222;
    qyParm_codeTF.keyboardType = UIKeyboardTypeNumberPad;
    [qyParm_codeView addSubview:qyParm_codeTF];
    self.qyParm_codeTF = qyParm_codeTF;
    qyParm_codeTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kColor(0xcccccc)} text:@"请输入验证码"];
    

    
    UIButton *qyParm_codeButton = [[UIButton alloc] init];
    [qyParm_codeButton setTitle:@"获取验证码" forState:UIControlStateNormal];
    [qyParm_codeButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    qyParm_codeButton.titleLabel.font = kGlobelRegularFont(16);
    [qyParm_codeButton addTarget:self action:@selector(qyFunc_getCode) forControlEvents:UIControlEventTouchUpInside];
    
    [qyParm_codeView addSubview:qyParm_codeButton];
    self.qyParm_codeButton = qyParm_codeButton;
    
    
    UIButton *qyParm_exchangePhoneButton = [[UIButton alloc] init];
    qyParm_exchangePhoneButton.alpha = 1;

    [qyParm_exchangePhoneButton setBackgroundColor:kThemeColor];
    [qyParm_exchangePhoneButton setTitle:@"更换手机号" forState:UIControlStateNormal];
    [qyParm_exchangePhoneButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_exchangePhoneButton.titleLabel.font = kGlobelRegularFont(16);
    [qyParm_exchangePhoneButton addTarget:self action:@selector(qyFunc_exchangePhone) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_exchangePhoneButton];
    self.qyParm_exchangePhoneButton = qyParm_exchangePhoneButton;
    
    UIButton *qyParm_nextStepButton = [[UIButton alloc] init];
    qyParm_nextStepButton.alpha = 0;

    [qyParm_nextStepButton setBackgroundColor:kThemeColor];
    [qyParm_nextStepButton setTitle:@"下一步" forState:UIControlStateNormal];
    [qyParm_nextStepButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_nextStepButton.titleLabel.font = kGlobelRegularFont(16);
    [qyParm_nextStepButton addTarget:self action:@selector(qyFunc_nextStep) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_nextStepButton];
    self.qyParm_nextStepButton = qyParm_nextStepButton;
    
}



- (void)qyFunc_exchangePhone {
    
    self.gk_navTitle = @"验证手机号";
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.qyParm_codeView.alpha = 1;
        self.qyParm_nextStepButton.alpha = 1;
        self.qyParm_exchangePhoneButton.alpha = 0;
        
    }];
    
}

- (void)qyFunc_getCode {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("account/verifycode/changePhone") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        weakSelf.qyParm_leftTime = 60;
        weakSelf.qyParm_codeButton.enabled = NO;
        
        [weakSelf.qyParm_codeButton setTitle:[NSString stringWithFormat:@"%ldS", weakSelf.qyParm_leftTime] forState:UIControlStateNormal];

        
        [weakSelf qyFunc_addTimer];
        
        [weakSelf.qyParm_codeTF becomeFirstResponder];
        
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
    [self.qyParm_codeButton setTitle:[NSString stringWithFormat:@"%ldS", self.qyParm_leftTime] forState:UIControlStateNormal];

    if (self.qyParm_leftTime <= 0) {
        self.qyParm_codeButton.enabled = YES;
        [self.qyParm_codeButton setTitle:@"获取验证码" forState:UIControlStateNormal];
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

- (void)qyFunc_nextStep {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("code")] = self.qyParm_codeTF.text;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/bind/judgeChangePhone") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];;




        
        NSString *qyParm_check_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"check_flg"]];
        
        
        QYCLA_BindPhoneController *bind = [[QYCLA_BindPhoneController alloc] init];
        bind.qyParm_check_flg = qyParm_check_flg;
        [self.navigationController pushViewController:bind animated:YES];
        
        [self qyFunc_remove];
        
        [self qyFunc_removeViewControllerFromNavigationController:@[self]];
        
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
        
    } showLoading:YES];
    
}


- (void)didMoveToParentViewController:(UIViewController *)parent {
    if (parent == nil) {
        [self qyFunc_remove];
    }
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.containerView.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kHeight - kNavigationBarHeight);
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(99);
    CGFloat titleLabelW = self.view.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(15);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat phoneLabelX = titleLabelX;
    CGFloat phoneLabelY = self.titleLabel.bottom + kScaleWidth(27);
    CGFloat phoneLabelW = titleLabelW;
    CGFloat phoneLabelH = kScaleWidth(29);
    self.qyParm_phoneLabel.frame = CGRectMake(phoneLabelX, phoneLabelY, phoneLabelW, phoneLabelH);
    
    CGFloat codeViewX = kScaleWidth(45);
    CGFloat codeViewY = self.qyParm_phoneLabel.bottom + kScaleWidth(54);
    CGFloat codeViewW = self.containerView.width - codeViewX * 2;
    CGFloat codeViewH = kScaleWidth(50);
    self.qyParm_codeView.frame = CGRectMake(codeViewX, codeViewY, codeViewW, codeViewH);
    [self.qyParm_codeView qyFunc_cornerAllCornersWithCornerRadius:codeViewH * 0.5];
    
    CGFloat codeButtonW = kScaleWidth(120);
    CGFloat codeButtonX = self.qyParm_codeView.width - codeButtonW;
    CGFloat codeButtonY = 0;
    CGFloat codeButtonH = codeViewH - codeButtonY * 2;
    self.qyParm_codeButton.frame = CGRectMake(codeButtonX, codeButtonY, codeButtonW, codeButtonH);
    
    CGFloat codeTFX = kScaleWidth(33);
    CGFloat codeTFY = 0;
    CGFloat codeTFW = codeViewW - codeButtonW - codeTFX;
    CGFloat codeTFH = codeViewH - codeTFY * 2;
    self.qyParm_codeTF.frame = CGRectMake(codeTFX, codeTFY, codeTFW, codeTFH);
    
    
    CGFloat exchangePhoneButtonW = kScaleWidth(238);
    CGFloat exchangePhoneButtonH = kScaleWidth(44);
    CGFloat exchangePhoneButtonX = (self.containerView.width - exchangePhoneButtonW) * 0.5;
    CGFloat exchangePhoneButtonY = self.qyParm_codeView.bottom + kScaleWidth(40);;
    self.qyParm_exchangePhoneButton.frame = CGRectMake(exchangePhoneButtonX, exchangePhoneButtonY, exchangePhoneButtonW, exchangePhoneButtonH);
    
    [self.qyParm_exchangePhoneButton qyFunc_cornerAllCornersWithCornerRadius:exchangePhoneButtonH/2];
    
    self.qyParm_nextStepButton.frame = self.qyParm_exchangePhoneButton.frame;
    [self.qyParm_nextStepButton qyFunc_cornerAllCornersWithCornerRadius:exchangePhoneButtonH/2];
}

@end
