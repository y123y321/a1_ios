
#import "QYCLA_ExchangeHammerView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_ExchangeHammerView ()<UITextFieldDelegate, UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *qyParm_priceImageView;
@property(nonatomic, copy) NSString *qyParm_priceL;
@property (nonatomic, weak) CALayer *qyParm_firstLine;
@property (nonatomic, weak) UILabel *qyParm_countTitleLabel;
@property (nonatomic, weak) UIButton *qyParm_decreaseButton;
@property (nonatomic, weak) UIButton *qyParm_increaseButton;
@property (nonatomic, weak) UITextField *qyParm_countTF;
@property (nonatomic, weak) CALayer *qyParm_secondLine;
@property (nonatomic, weak) UIImageView *qyParm_totalCoinImageView;
@property (nonatomic, weak) UILabel *qyParm_totalCoinLabel;
@property (nonatomic, weak) UIButton *qyParm_exchangeButton;
@end

static NSString * const qyParm_DEFAULT_COUNT = @"10";
static NSInteger const qyParm_MAX_HAMMER_COUNT = 1000;
static NSInteger const qyParm_PER_HAMMER_COUNT = 10;
@implementation QYCLA_ExchangeHammerView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [IQKeyboardManager sharedManager].enableAutoToolbar = YES;
        [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = YES;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
        
        
        [self qyFunc_addGesture];
    }
    return self;
}

- (void)qyFunc_addGesture{
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        [self endEditing:true];

        return NO;
    }
    
    return YES;
}




- (void)keyboardWillChangeFrame:(NSNotification *)notification {
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGFloat qyParm_keyboardY = keyboardFrame.origin.y;
    
    
    [UIView animateWithDuration:duration animations:^{
        
        if (qyParm_keyboardY == kHeight) {
            self.containerView.bottom = self.height;
        } else {
            self.containerView.top = qyParm_keyboardY - self.containerView.height;
        }
    }];
    
}


- (void)qyFunc_setUpView {
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.whc_Width(kScaleWidth(260)).whc_Height(kScaleWidth(270)).whc_Center(0, 0);
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerAllCorners cornerRadius:kScaleWidth(18)];

    
    UILabel *qyParm_hammerLabel = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    qyParm_hammerLabel.text = @"购买";
    [containerView addSubview:qyParm_hammerLabel];
    qyParm_hammerLabel.whc_CenterX(0).whc_TopSpace(kMargin16);
    
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    
    qyParm_closeButton.whc_SizeWH(kScaleWidth(33)).whc_CenterYToView(0, qyParm_hammerLabel).whc_RightSpace(kMargin16);;

    
    
    UIColor *color1 = kTitleColor666;
    UILabel *left1 = [UILabel newLabByColor:color1 font:kGlobelRegularFont(14)];
    left1.text = @"数量";
    UILabel *left2 = [UILabel newLabByColor:color1 font:kGlobelRegularFont(14)];
    left2.text = @"价格";

    

    
    UIButton *qyParm_increaseButton = [[UIButton alloc] init];
    [qyParm_increaseButton setTitle:@"+" forState:UIControlStateNormal];




    [qyParm_increaseButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    [qyParm_increaseButton setTitleColor:kThemeAlphaColor(0.5) forState:UIControlStateDisabled];
    qyParm_increaseButton.titleLabel.font = kGlobelMediumFont(16);
    [qyParm_increaseButton addTarget:self action:@selector(qyFunc_increaseHammer) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_increaseButton];
    self.qyParm_increaseButton = qyParm_increaseButton;
    
    UITextField *qyParm_countTF = [[UITextField alloc] init];
    qyParm_countTF.textAlignment = NSTextAlignmentCenter;
    qyParm_countTF.keyboardType = UIKeyboardTypeNumberPad;
    qyParm_countTF.backgroundColor = kThemeAlphaColor(0.1);
    qyParm_countTF.text = qyParm_DEFAULT_COUNT;
    qyParm_countTF.textColor = kThemeColor;
    qyParm_countTF.font = kGlobelMediumFont(12);
    qyParm_countTF.delegate = self;
    [qyParm_countTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    [containerView addSubview:qyParm_countTF];
    self.qyParm_countTF = qyParm_countTF;
    
    
    UIButton *qyParm_decreaseButton = [[UIButton alloc] init];
    [qyParm_decreaseButton setTitle:@"-" forState:UIControlStateNormal];




    [qyParm_decreaseButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    [qyParm_decreaseButton setTitleColor:kThemeAlphaColor(0.5) forState:UIControlStateDisabled];
    qyParm_decreaseButton.titleLabel.font = kGlobelMediumFont(16);
    [qyParm_decreaseButton addTarget:self action:@selector(qyFunc_decreaseHammer) forControlEvents:UIControlEventTouchUpInside];
    qyParm_decreaseButton.enabled = NO;
    [containerView addSubview:qyParm_decreaseButton];
    self.qyParm_decreaseButton = qyParm_decreaseButton;
    
    
    
    
    UILabel *coinLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    coinLab.text = @"0";

    self.qyParm_totalCoinLabel = coinLab;

    UIImageView *coinimg = [[UIImageView alloc]initWithImage:kLitCoinImage];
    self.qyParm_totalCoinImageView = coinimg;


    
    
    UIButton *qyParm_exchangeButton = [[UIButton alloc] init];
    [qyParm_exchangeButton setTitle:@"购买" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_exchangeButton.titleLabel.font = kGlobelMediumFont(14);
    [qyParm_exchangeButton addTarget:self action:@selector(qyFunc_exchangeHammer) forControlEvents:UIControlEventTouchUpInside];
    qyParm_exchangeButton.backgroundColor = kThemeColor;
    [containerView addSubview:qyParm_exchangeButton];
    self.qyParm_exchangeButton = qyParm_exchangeButton;
    qyParm_exchangeButton.layer.cornerRadius = 20;
    
    [self.containerView addSubview:left1];
    [self.containerView addSubview:left2];
    [self.containerView addSubview:coinLab];
    [self.containerView addSubview:coinimg];
    left1.whc_LeftSpace(kScaleWidth(40)).whc_TopSpace(kScaleWidth(65));
    left2.whc_LeftSpaceEqualView(left1).whc_TopSpaceToView(kScaleWidth(35), left1);
    coinLab.whc_RightSpace(kScaleWidth(40)).whc_CenterYToView(0, left2);
    coinimg.whc_RightSpaceToView(4, coinLab).whc_CenterYToView(0, coinLab).whc_SizeWH(kScaleWidth(18));
    qyParm_exchangeButton.whc_Size(kScaleWidth(210), 40).whc_CenterX(0).whc_TopSpace(kScaleWidth(175));

    
    CGFloat countTitleLabelY = kScaleWidth(65);
    CGFloat countTitleLabelH = kScaleWidth(25);
    
    
    CGFloat increaseButtonW = kScaleWidth(38);
    CGFloat increaseButtonX = self.containerView.width - increaseButtonW - kScaleWidth(20);
    CGFloat increaseButtonY = countTitleLabelY;
    CGFloat increaseButtonH = countTitleLabelH;
    self.qyParm_increaseButton.frame = CGRectMake(increaseButtonX, increaseButtonY, increaseButtonW, increaseButtonH);
    
    
    CGFloat countTFW = kScaleWidth(52);
    CGFloat countTFH = kScaleWidth(27);
    CGFloat countTFX = self.qyParm_increaseButton.left - countTFW;
    CGFloat countTFY = increaseButtonY + (increaseButtonH - countTFH) * 0.5;
    self.qyParm_countTF.frame = CGRectMake(countTFX, countTFY, countTFW, countTFH);
    [self.qyParm_countTF qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(3)];
    
    
    CGFloat decreaseButtonW = increaseButtonW;
    CGFloat decreaseButtonX = self.qyParm_countTF.left - decreaseButtonW;
    CGFloat decreaseButtonY = increaseButtonY;
    CGFloat decreaseButtonH = increaseButtonH;
    self.qyParm_decreaseButton.frame = CGRectMake(decreaseButtonX, decreaseButtonY, decreaseButtonW, decreaseButtonH);
    
    
    
    

    
    
    UILabel *userCoinLab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    userCoinLab.text = [NSString stringWithFormat:@"%@余额：%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
    userCoinLab.tag = 999;
    UIButton *buttt1 = [UIButton newBtnByPram:kThemeColor font:kGlobelRegularFont(12) title:@"充值"];
    [buttt1 addTarget:self action:@selector(clickRech) forControlEvents:UIControlEventTouchUpInside];
    [self.containerView addSubview:userCoinLab];
    [self.containerView addSubview:buttt1];
    userCoinLab.whc_CenterX(-10).whc_TopSpaceToView(kScaleWidth(20), qyParm_exchangeButton);
    buttt1.whc_LeftSpaceToView(3, userCoinLab).whc_CenterYToView(0, userCoinLab);

}
- (void)clickRech {
    UILabel *userCoinLab = [self.containerView viewWithTag:999];
    [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
        userCoinLab.text = [NSString stringWithFormat:@"%@余额：%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
    }];
}

- (void)qyFunc_increaseHammer {
    
    NSInteger currentCount = [self.qyParm_countTF.text integerValue];

    if (currentCount >= qyParm_MAX_HAMMER_COUNT) {
        return;
    }
    
    currentCount+= qyParm_PER_HAMMER_COUNT;

    self.qyParm_countTF.text = [NSString stringWithFormat:kHMD("%ld"), currentCount];


    [self qyFunc_exchangeCoin];
    
    if (currentCount > qyParm_PER_HAMMER_COUNT) {
        self.qyParm_decreaseButton.enabled = YES;
    }
    
    if (currentCount >= qyParm_MAX_HAMMER_COUNT) {
        self.qyParm_increaseButton.enabled = NO;
    }
}

- (void)qyFunc_decreaseHammer {
    
    NSInteger currentCount = [self.qyParm_countTF.text integerValue];

    if (currentCount <= qyParm_PER_HAMMER_COUNT) {
        return;
    }
    
    currentCount -= qyParm_PER_HAMMER_COUNT;
    
    self.qyParm_countTF.text = [NSString stringWithFormat:kHMD("%ld"), currentCount];


    [self qyFunc_exchangeCoin];
    
    if (currentCount <= qyParm_PER_HAMMER_COUNT) {
        self.qyParm_decreaseButton.enabled = NO;
    }
    
    if (currentCount < qyParm_MAX_HAMMER_COUNT) {
        self.qyParm_increaseButton.enabled = YES;
    }
    
}

- (void)qyFunc_exchangeHammer {
    
    [self.qyParm_countTF resignFirstResponder];
    if (self.qyParm_totalCoinLabel.text.integerValue >[QYCLA_UserDefaults qyFunc_getUserModel].user_coin.integerValue) {
        MJWeakSelf
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"余额不足,请充值" message:@"" cancelHandler:^{
        } sureHandler:^{
            [weakSelf clickRech];
        }];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("number")] = self.qyParm_countTF.text;

    parameters[@"room_id"] = self.room_id;



    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/egg/buyHammer") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *user_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_coin"]];
        NSString *hammer_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"hammer_number"]];
        
        
        QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
        userInfo.user_coin = user_coin;
        [QYCLA_UserDefaults qyFunc_storeUserModel:userInfo];

        if (weakSelf.qyParm_exchangeSuccessHandler) {
            weakSelf.qyParm_exchangeSuccessHandler(hammer_number);
        }
        [weakSelf qyFunc_hideView];

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } showLoading:YES];
    
}


- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    
    if (string.isNotBlank) {
        
        if (![string qyFunc_inputStringIsPureDigital]) {
            return NO;
        }
        
    }
    return YES;
}

- (void)textFieldDidChange:(UITextField *)textFiled {
    
  
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    
    if (!textField.text.isNotBlank || [textField.text integerValue]==0) {
        self.qyParm_countTF.text = qyParm_DEFAULT_COUNT;
        self.qyParm_increaseButton.enabled = YES;
        self.qyParm_decreaseButton.enabled = NO;
        [self qyFunc_exchangeCoin];
    } else if ([textField.text integerValue] > qyParm_MAX_HAMMER_COUNT) {
        self.qyParm_countTF.text = @(qyParm_MAX_HAMMER_COUNT).stringValue;
        self.qyParm_increaseButton.enabled = NO;
        self.qyParm_decreaseButton.enabled = YES;
        [self qyFunc_exchangeCoin];
    } else if ([textField.text integerValue] < qyParm_PER_HAMMER_COUNT) {
        self.qyParm_increaseButton.enabled = YES;
        self.qyParm_decreaseButton.enabled = NO;
         [self qyFunc_exchangeCoin];
    } else {
        self.qyParm_increaseButton.enabled = YES;
        self.qyParm_decreaseButton.enabled = YES;
        [self qyFunc_exchangeCoin];
    }
    
}

- (void)qyFunc_exchangeCoin {
    
    self.qyParm_totalCoinLabel.text = [NSString stringWithFormat:kHMD("%ld"), [self.qyParm_countTF.text integerValue] * [self.qyParm_priceL integerValue]];


}

- (void)qyFunc_singleHammerCoin:(NSString *)coin {
    
    self.qyParm_priceL = coin;
    
    [self qyFunc_exchangeCoin];
    
}


- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.alpha = 1;
        self.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
    
}

- (void)qyFunc_hideView {
    
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.alpha = 0;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
}

- (void)dealloc {
    
    [IQKeyboardManager sharedManager].enableAutoToolbar = NO;
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = NO;
    
    [self.qyParm_countTF removeObserverBlocks];
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
