
#import "QYCLA_BaseGiftFunctionView.h"
#import "QYCLA_ArrowView.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "LEEAlert.h"
#import "QYCLA_NewMyDotViewController.h"

@interface QYCLA_BaseGiftFunctionView ()<UITextFieldDelegate>

@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *qyParm_coinLabel;
@property (nonatomic, weak) UILabel *qyParm_rechargeLabel;
@property (nonatomic, weak) QYCLA_ArrowView *qyParm_arrowView;
@property (nonatomic, weak) UIButton *qyParm_rechargeButton;
@property (nonatomic, weak) UILabel *qyParm_countLabel;
@property (nonatomic, weak) UIButton *qyParm_duiHuanButton;


@property (nonatomic, weak) CALayer *qyParm_lineLayer;
@property (nonatomic, weak) UIImageView *arrowImageView;
@property (nonatomic, assign) BOOL qyParm_isScore;

@property (nonatomic, weak) UIButton *oneClickBtn;

@property (nonatomic, weak) UIActivityIndicatorView *activity;

@end

@implementation QYCLA_BaseGiftFunctionView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_updateCoin];
        
        [self qyFunc_addNotification];
    }
    return self;
}

- (void)qyFunc_addNotification {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_rechargeCoinSuccess) name:qyParm_MCORechargeCoinSuccessNotification object:nil];
    
}

- (void)qyFunc_rechargeCoinSuccess {
    
    [self qyFunc_updateCoin];
    
}


- (void)qyFunc_setUpView {
    
    UIButton *qyParm_rechargeButton = [[UIButton alloc] init];
    [qyParm_rechargeButton addTarget:self action:@selector(qyFunc_recharge) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_rechargeButton];
    self.qyParm_rechargeButton = qyParm_rechargeButton;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];

    
    [qyParm_rechargeButton addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UILabel *qyParm_coinLabel = [[UILabel alloc] init];
    qyParm_coinLabel.textColor = kColor(0xffffff);
    qyParm_coinLabel.font = kGlobelMediumFont(14);
    [qyParm_rechargeButton addSubview:qyParm_coinLabel];
    self.qyParm_coinLabel = qyParm_coinLabel;
    
    UILabel *qyParm_rechargeLabel = [[UILabel alloc] init];
    qyParm_rechargeLabel.text = @"充值";
    qyParm_rechargeLabel.textColor = kColor(0xFDDF16);
    qyParm_rechargeLabel.font = kGlobelMediumFont(12);
    [qyParm_rechargeButton addSubview:qyParm_rechargeLabel];
    self.qyParm_rechargeLabel = qyParm_rechargeLabel;
    
    
    UIButton *qyParm_duiHuanButton = [[UIButton alloc] init];
    [qyParm_duiHuanButton setTitle:@"兑换" forState:UIControlStateNormal];
    [qyParm_duiHuanButton setTitleColor:kColor(0xFDDF16) forState:UIControlStateNormal];
    qyParm_duiHuanButton.titleLabel.font = kGlobelMediumFont(12);
    [qyParm_duiHuanButton addTarget:self action:@selector(qyFunc_exchange) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_duiHuanButton];
    self.qyParm_duiHuanButton = qyParm_duiHuanButton;
    
    QYCLA_ArrowView *qyParm_arrowView = [[QYCLA_ArrowView alloc] init];
    qyParm_arrowView.backgroundColor = [UIColor clearColor];
    qyParm_arrowView.qyParm_arrowColor = kColor(0xFDDF16);
    qyParm_arrowView.qyParm_arrowCount = 1;
    [qyParm_rechargeButton addSubview:qyParm_arrowView];
    self.qyParm_arrowView = qyParm_arrowView;
    qyParm_arrowView.hidden = true;
    
    
    UIButton *qyParm_chooseButton = [[UIButton alloc] init];
    [qyParm_chooseButton addTarget:self action:@selector(qyFunc_choose) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_chooseButton];
    self.qyParm_chooseButton = qyParm_chooseButton;
    kCornerViewBorderRadius(qyParm_chooseButton, kScaleWidth(14), 1, kThemeColor);
    
    
    UIButton *qyParm_sendButton = [[UIButton alloc] init];
//    qyParm_sendButton.backgroundColor = kThemeColor;
    qyParm_sendButton.titleLabel.font = kGlobelMediumFont(11);
    [qyParm_sendButton setTitle:@"赠送" forState:UIControlStateNormal];
    [qyParm_sendButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_sendButton addTarget:self action:@selector(qyFunc_sendGift) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_sendButton = qyParm_sendButton;
    [qyParm_sendButton setBackgroundImage:[UIImage  backGradualImageBySize:CGSizeMake(kScaleWidth(54), kScaleWidth(28))] forState:UIControlStateNormal];
    [self addSubview:qyParm_sendButton];

    
    UILabel *qyParm_countLabel = [[UILabel alloc] init];
    qyParm_countLabel.text = @"1";
    qyParm_countLabel.textColor = kColor(0xFDDF16);
    qyParm_countLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_countLabel.font = kGlobelMediumFont(14);
    [qyParm_chooseButton addSubview:qyParm_countLabel];
    self.qyParm_countLabel = qyParm_countLabel;
    
    UITextField *qyParm_countTextField = [UITextField new];
    qyParm_countTextField.text = @"1";
    qyParm_countTextField.textColor = kWhiteColor;
    qyParm_countTextField.textAlignment = NSTextAlignmentCenter;
    qyParm_countTextField.font = kGlobelRegularFont(14);
    qyParm_countTextField.keyboardType = UIKeyboardTypeNumberPad;
    qyParm_countTextField.delegate = self;
    [self addSubview:qyParm_countTextField];
    self.qyParm_countTextField = qyParm_countTextField;

    
    CALayer *qyParm_lineLayer = [[CALayer alloc] init];
    qyParm_lineLayer.backgroundColor = [UIColor clearColor].CGColor;
    [qyParm_chooseButton.layer addSublayer:qyParm_lineLayer];
    self.qyParm_lineLayer = qyParm_lineLayer;
    
   
    UIImageView *arrowImageView = [[UIImageView alloc] init];
    arrowImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("gray_down_arrow")];
    [qyParm_chooseButton addSubview:arrowImageView];
    self.arrowImageView = arrowImageView;
    
    
    UIButton *qyParm_cancelBtn = [[UIButton alloc] init];
    [qyParm_cancelBtn setTitle:@"取消" forState:UIControlStateNormal];
    qyParm_cancelBtn.titleLabel.font = kGlobelMediumFont(11);
    qyParm_cancelBtn.backgroundColor = kRGBColor(0xffffff, 0.1);
    [qyParm_cancelBtn addTarget:self action:@selector(qyFunc_back) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_cancelBtn];
    qyParm_cancelBtn.hidden = true;
    self.qyParm_cancelButton = qyParm_cancelBtn;
    
    
    UIButton *oneClickBtn = [[UIButton alloc] init];
    [oneClickBtn setTitle:@"一键送礼" forState:UIControlStateNormal];
    [oneClickBtn setTitleColor:kColor(0xFDDF16) forState:UIControlStateNormal];
    oneClickBtn.titleLabel.font = kGlobelMediumFont(12);
    oneClickBtn.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
    [oneClickBtn addTarget:self action:@selector(qyFunc_oneClickGive) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:oneClickBtn];
    
    oneClickBtn.hidden = true;
    self.oneClickBtn = oneClickBtn;
    
}

- (void)qyFunc_byDraw{
    self.qyParm_chooseButton.hidden = true;
    self.qyParm_countTextField.hidden = true;
    self.qyParm_cancelButton.hidden = false;
}

- (void)qyFunc_showCount {
    self.qyParm_chooseButton.hidden = false;
    self.qyParm_countTextField.hidden = false;
    self.qyParm_cancelButton.hidden = true;
}

- (void)qyFunc_showLoadingOnSendBtn{
    
    [self.qyParm_sendButton setTitle:@"" forState:UIControlStateNormal];
    self.qyParm_sendButton.userInteractionEnabled = NO;
    self.qyParm_chooseButton.userInteractionEnabled = NO;

    UIActivityIndicatorView *activity = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhite];
    activity.frame = CGRectMake(kScaleWidth(13), 0, kScaleWidth(28), kScaleWidth(28));
    [self.qyParm_sendButton addSubview:activity];
    
    self.activity = activity;
    
    [activity startAnimating];
}

- (void)qyFunc_removeLoadingOnSendBtn{
    [self.qyParm_sendButton setTitle:@"赠送" forState:UIControlStateNormal];
    self.qyParm_sendButton.userInteractionEnabled = YES;
    self.qyParm_chooseButton.userInteractionEnabled = YES;
    [self.activity stopAnimating];
    [self.activity removeFromSuperview];
}

- (void)qyFunc_changeToScore:(BOOL)qyParm_isScore {
    
    if (self.qyParm_isScore == qyParm_isScore) {
        return;
    }
    
    self.qyParm_isScore = qyParm_isScore;
    
    if (qyParm_isScore) {
        self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("sweet_talk_integral")];

        self.qyParm_rechargeLabel.text = @"赚积分";
    } else {
        self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];

        self.qyParm_rechargeLabel.text = @"充值";
    }
    [self qyFunc_updateCoin];
}

- (void)qyFunc_updateCoin {
    
    if (self.qyParm_isScore) {
        self.qyParm_coinLabel.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_score;
        
        kLog(@"---礼物页面积分按钮%@", [QYCLA_UserDefaults qyFunc_getUserModel].user_score);
    } else {
        self.qyParm_coinLabel.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;
        
        kLog(@"---礼物页面充值按钮%@", [QYCLA_UserDefaults qyFunc_getUserModel].user_coin);
    }

    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)qyFunc_updateCount:(NSString *)count {
    
    self.qyParm_countTextField.text = count;
}



- (void)qyFunc_recharge {
    [self back:false];
    
    if (self.qyParm_isScore) {
        
        [QYCLA_YZEGlobalTool qyFunc_gotoTaskWithRechargeSuccessHandler:^{
            [self qyFunc_updateCoin];
        }];
        
    } else {
        
        MJWeakSelf;
            [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
                [weakSelf qyFunc_updateCoin];
            }];
        
        
    }
    
      
}

- (void)qyFunc_exchange{
    QYCLA_NewMyDotViewController *exchangeDot = [[QYCLA_NewMyDotViewController alloc] init];
    MJWeakSelf;
    exchangeDot.qyParm_updateHandler = ^{
        
        [weakSelf qyFunc_updateCoin];
        
    };
        
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:exchangeDot animated:YES];
}

- (void)qyFunc_back{
    [self back:true];
}
- (void)back:(BOOL)hide {
    [self.qyParm_countTextField resignFirstResponder];
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didBackWithFunctionView:)]) {
        [self.delegate qyFunc_didBackWithFunctionView:hide];
    }
}

- (void)qyFunc_choose {
    [self.qyParm_countTextField resignFirstResponder];
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToChooseCountWithFunctionView:)]) {
        [self.delegate qyFunc_didTouchToChooseCountWithFunctionView:self];
    }
    
}

- (void)qyFunc_sendGift {
    [self.qyParm_countTextField resignFirstResponder];
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToSendGiftWithFunctionView:)]) {
        [self.delegate qyFunc_didTouchToSendGiftWithFunctionView:self];
    }
}

- (void)qyFunc_oneClickGive{
    [self.qyParm_countTextField resignFirstResponder];
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToOneClickGiveWithFunctionView:)]) {
        [self.delegate qyFunc_didTouchToOneClickGiveWithFunctionView:self];
    }
}

- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField{
[[IQKeyboardManager sharedManager]setKeyboardDistanceFromTextField:10];
    return true;
}

- (BOOL)textFieldShouldEndEditing:(UITextField *)textField{
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didChangeGiftCountWithFunctionView:)]) {
        [self.delegate qyFunc_didChangeGiftCountWithFunctionView:textField.text];
    }
    return true;
}
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string{
    return [self validateNumber:string];
}
- (BOOL)validateNumber:(NSString*)number{
    BOOL qyParm_res = YES;
    NSCharacterSet* tmpSet = [NSCharacterSet characterSetWithCharactersInString:kHMD("0123456789")];

    int i = 0;
    while (i < number.length) {
        NSString * string = [number substringWithRange:NSMakeRange(i, 1)];
        NSRange range = [string rangeOfCharacterFromSet:tmpSet];
        if (range.length == 0) {
            qyParm_res = NO;
            break;
        }
        i++;
    }
    return qyParm_res;
}

- (void)dealloc {
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat sendButtonW = kScaleWidth(54);
    CGFloat sendButtonH = kScaleWidth(28);
    CGFloat sendButtonX = self.width - sendButtonW - kMargin15;
    CGFloat sendButtonY = (self.height - sendButtonH) * 0.5;
    self.qyParm_sendButton.frame = CGRectMake(sendButtonX, sendButtonY, sendButtonW, sendButtonH);
    
    
    CGFloat rechargeButtonY = 0;
    CGFloat rechargeButtonH = self.height - rechargeButtonY * 2;
    CGFloat iconImageViewW = kScaleWidth(13);
    CGFloat iconImageViewH = kScaleWidth(13);
    CGFloat iconImageViewX = 0;
    CGFloat iconImageViewY = (rechargeButtonH - iconImageViewH) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    CGFloat coinLabelX = self.iconImageView.right + kScaleWidth(7);
    CGFloat coinLabelY = 0;
    CGFloat coinLabelW = [self.qyParm_coinLabel.text qyFunc_sizeWithFont:self.qyParm_coinLabel.font].width;
    CGFloat coinLabelH = rechargeButtonH - coinLabelY * 2;
    self.qyParm_coinLabel.frame = CGRectMake(coinLabelX, coinLabelY, coinLabelW, coinLabelH);
    
    
    CGFloat rechargeLabelX = self.qyParm_coinLabel.right + kScaleWidth(20);
    CGFloat rechargeLabelY = coinLabelY;
    CGFloat rechargeLabelW = [self.qyParm_rechargeLabel.text qyFunc_sizeWithFont:self.qyParm_rechargeLabel.font].width;
    CGFloat rechargeLabelH = coinLabelH;
    self.qyParm_rechargeLabel.frame = CGRectMake(rechargeLabelX, rechargeLabelY, rechargeLabelW, rechargeLabelH);
    
    CGFloat arrowViewW = kScaleWidth(10);
    CGFloat arrowViewH = kScaleWidth(10);
    CGFloat arrowViewX = self.qyParm_rechargeLabel.right + kScaleWidth(5);
    CGFloat arrowViewY = (self.height - arrowViewH) * 0.5;
    self.qyParm_arrowView.frame = CGRectMake(arrowViewX, arrowViewY, arrowViewW, arrowViewH);
    
    CGFloat rechargeButtonX = kMargin15;
    CGFloat rechargeButtonW = self.qyParm_arrowView.right;
    self.qyParm_rechargeButton.frame = CGRectMake(rechargeButtonX, rechargeButtonY, rechargeButtonW, rechargeButtonH);
    
    self.qyParm_duiHuanButton.frame =  CGRectMake(rechargeButtonX + rechargeButtonW + kScaleWidth(5), rechargeButtonY, kScaleWidth(45), rechargeButtonH);
    
    CGFloat chooseButtonH = sendButtonH;
    CGFloat chooseButtonW = kScaleWidth(123);
    CGFloat chooseButtonX =  self.qyParm_sendButton.left - (chooseButtonW - sendButtonW);
    CGFloat chooseButtonY = sendButtonY;
    self.qyParm_chooseButton.frame = CGRectMake(chooseButtonX, chooseButtonY, chooseButtonW, chooseButtonH);
    
    CGFloat cancelButtonX = self.qyParm_sendButton.left - sendButtonW - kMargin15;
    CGFloat cancelButtonY = (self.height - sendButtonH) * 0.5;
    self.qyParm_cancelButton.frame = CGRectMake(cancelButtonX, cancelButtonY, sendButtonW, sendButtonH);
    [self.qyParm_cancelButton qyFunc_cornerAllCornersWithCornerRadius:sendButtonH*0.5];

    
    CGFloat arrowImageViewW = kScaleWidth(12);
    CGFloat arrowImageViewH = kScaleWidth(12);
    CGFloat arrowImageViewX = kScaleWidth(8);
    CGFloat arrowImageViewY = (chooseButtonH - arrowImageViewH) * 0.5;
    self.arrowImageView.frame = CGRectMake(arrowImageViewX, arrowImageViewY, arrowImageViewW, arrowImageViewH);
    
    self.qyParm_lineLayer.frame = CGRectZero;
    
    
    CGFloat countTextX = chooseButtonX + kScaleWidth(21);
    CGFloat countTextY = chooseButtonY;
    CGFloat countTextW = kScaleWidth(48);
    CGFloat countTextH = chooseButtonH;
    self.qyParm_countTextField.frame = CGRectMake(countTextX, countTextY, countTextW, countTextH);
    
    
    self.oneClickBtn.frame = self.qyParm_rechargeButton.frame;
}


- (void)showOneClickBtn:(BOOL)show{
    if(show){
        self.oneClickBtn.hidden =  NO;
        self.qyParm_rechargeLabel.hidden = YES;
        self.qyParm_rechargeButton.hidden = YES;
        self.qyParm_duiHuanButton.hidden = YES;
    }else{
        self.oneClickBtn.hidden =  YES;
        self.qyParm_rechargeLabel.hidden = NO;
        self.qyParm_rechargeButton.hidden = NO;
        self.qyParm_duiHuanButton.hidden = NO;
    }
}

@end
