
#import "QYCLA_RoomRedEnvelopesVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_YZEUIKit.h"


typedef NS_ENUM(NSInteger, EditingToastType) {
    EditingToastTypeTop,
    EditingToastTypeBottom
};

@protocol YZERoomRedEnvelopesCellViewDelegate <NSObject>

- (void)cellViewEditingToast:(EditingToastType)type toastStr:(NSString *)qyParm_str;

- (void)payButtonCanClick:(BOOL)qyParm_can;
@end

@interface YZERoomRedEnvelopesCellView : UIView<UITextFieldDelegate>


@property (weak, nonatomic) id<YZERoomRedEnvelopesCellViewDelegate> delegate;

@property (nonatomic, weak) UIView *qyParm_bgView;
@property (nonatomic, weak) UILabel *qyParm_rightLab;
@property (nonatomic, weak) UILabel *qyParm_leftLab;
@property (nonatomic, weak) UILabel *qyParm_subtitleLab;
@property (nonatomic, weak) UITextField *centerTextField;

@property (nonatomic, weak) UITextField *qyParm_leftTextField;
@property (nonatomic, weak) UIButton *qyParm_canReceiveBtn;
@property (nonatomic, weak) UILabel *qyParm_promptLab;

@property (nonatomic, assign) BOOL isPrivate;

@property (nonatomic, assign) BOOL showPrompt;

@property (nonatomic, assign) CGFloat margin;

@property (nonatomic, assign) NSInteger maxRed;
@property (nonatomic, assign) NSInteger minCoin;
@property (nonatomic, assign) NSInteger maxCoin;
@end

@implementation YZERoomRedEnvelopesCellView
- (instancetype)init{
    if (self = [super init]) {
    }
    return self;
}
- (CGFloat)margin{
    if (!_margin) {
        _margin = kScaleWidth(20);
    }
    return _margin;
}


- (UITextField *)qyParm_leftTextField{
    if (!_qyParm_leftTextField) {
        UITextField *text = [UITextField new];
        text.textColor = kTitleColor222;
        text.font = kGlobelRegularFont(16);

        [self.qyParm_bgView addSubview:text];
        text.whc_LeftSpace(self.margin).whc_RightSpace(self.margin).whc_CenterY(0);
        _qyParm_leftTextField = text;
        self.whc_Height(kScaleWidth(60 + 14) + 50);
        if(!self.isPrivate){
            if (self.showPrompt) {
                UILabel *prompt = [UILabel new];
                prompt.textColor = kColor(0xFFB440);
                prompt.font = kGlobelMediumFont(16);
                prompt.text = @"红包将在3分钟后开抢";
                [self addSubview:prompt];
                prompt.whc_CenterX(0).whc_TopSpaceToView(0, self.qyParm_bgView).whc_Height(50);
            }else{
                UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
                [btn.titleLabel setFont:kGlobelRegularFont(14)];
                [btn setTitle:@"  仅麦上用户可领" forState:UIControlStateNormal];
                [btn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_can_receive_default")] forState:UIControlStateNormal];

                [btn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_can_receive_select")] forState:UIControlStateSelected];

                [btn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
                [btn setTitleColor:kRedColor forState:UIControlStateSelected];
                [btn addTarget:self action:@selector(qyParm_click:) forControlEvents:UIControlEventTouchUpInside];
                self.qyParm_canReceiveBtn = btn;
                [self addSubview:btn];
                btn.whc_LeftSpaceEqualViewOffset(self.qyParm_bgView, 15).whc_TopSpaceToView(0, self.qyParm_bgView).whc_Height(50);
            }

        }

    }
    return _qyParm_leftTextField;
}
- (UILabel *)qyParm_subtitleLab{
    if (!_qyParm_subtitleLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = kTitleColor666;
        lab.font = kGlobelRegularFont(12);
        [self addSubview:lab];
        lab.whc_LeftSpaceEqualViewOffset(self.qyParm_bgView, 15).whc_TopSpaceToView(0, self.qyParm_bgView).whc_Height(35);
        _qyParm_subtitleLab = lab;
        self.whc_Height(kScaleWidth(60 + 14) + 25);
    }
    return _qyParm_subtitleLab;
}
- (UITextField *)centerTextField{
    if (!_centerTextField) {
        UITextField *text = [UITextField new];
        text.textAlignment = NSTextAlignmentRight;
        text.textColor = kTitleColor222;
        text.font = kGlobelRegularFont(16);
        text.keyboardType = UIKeyboardTypeNumberPad;
        text.delegate = self;
        [[NSNotificationCenter defaultCenter]addObserver:self selector:@selector(textFieldTextDidChangeOneCI:)name:UITextFieldTextDidChangeNotification object:text];

        [self.qyParm_bgView addSubview:text];
        text.whc_LeftSpaceToView(7, self.qyParm_leftLab).whc_RightSpaceToView(7, self.qyParm_rightLab).whc_CenterY(0);
        _centerTextField = text;
    }
    return _centerTextField;
}

- (UILabel *)qyParm_rightLab{
    if (!_qyParm_rightLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = kTitleColor222;
        lab.font = kGlobelRegularFont(16);
        _qyParm_rightLab = lab;
        [self.qyParm_bgView addSubview:lab];
        lab.whc_RightSpace(self.margin).whc_CenterY(0).whc_WidthAuto();
    }
    return _qyParm_rightLab;
}
- (UILabel *)qyParm_leftLab{
    if (!_qyParm_leftLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = kTitleColor222;
        lab.font = kGlobelRegularFont(16);
        _qyParm_leftLab = lab;
        [self.qyParm_bgView addSubview:lab];
        lab.whc_LeftSpace(self.margin).whc_CenterY(0).whc_WidthAuto();
    }
    return _qyParm_leftLab;
}
- (UIView *)qyParm_bgView{
    if (!_qyParm_bgView) {
        UIView *qyParm_bgView = [UIView new];
        qyParm_bgView.backgroundColor = [UIColor whiteColor];
        [self addSubview:qyParm_bgView];
        qyParm_bgView.whc_LeftSpace(self.margin).whc_RightSpace(self.margin).whc_Height(kScaleWidth(60)).whc_TopSpace(kScaleWidth(14));
        qyParm_bgView.layer.cornerRadius = kScaleWidth(30);
        self.whc_Height(kScaleWidth(60 + 14));
        _qyParm_bgView = qyParm_bgView;
    }
    return _qyParm_bgView;
}

- (void)qyParm_click:(UIButton *)sender {
    sender.selected = !sender.selected;
}


- (void)textFieldTextDidChangeOneCI:(NSNotification *)notification{
    UITextField *textfield = [notification object];
    NSString *text = textfield.text;
    if (textfield == self.centerTextField) {
        NSInteger coin = text.integerValue;
        textfield.text = @(coin).stringValue;
        BOOL qyParm_can = true;
        if (self.minCoin > 0) {
            textfield.textColor = kTitleColor222;
            if (coin > self.maxCoin) {
                textfield.text = @(self.maxCoin).stringValue;
                [self.delegate cellViewEditingToast:EditingToastTypeTop toastStr:[NSString stringWithFormat:@"%@金额最大为%@",kCoinName,@(self.maxCoin).stringValue]];
            }
            if (coin > [QYCLA_UserDefaults qyFunc_getUserModel].user_coin.integerValue) {
                textfield.textColor = kRed2Color;
                [self.delegate cellViewEditingToast:EditingToastTypeTop toastStr:@"余额不足"];
                qyParm_can = false;
            }
        }else{
            if (coin > self.maxRed) {
                textfield.text = @(self.maxRed).stringValue;
                [self.delegate cellViewEditingToast:EditingToastTypeTop toastStr:[NSString stringWithFormat:@"红包个数最大为%@",@(self.maxRed).stringValue]];
            }
        }
        [self.delegate payButtonCanClick:qyParm_can];
    }else{

    }
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string{
    if([string length] > range.length && [textField.text length] + [string length]-range.length>10){
        return false;
    }
    return true;
}
- (void)textFieldDidEndEditing:(UITextField *)textField{
    if (textField == self.centerTextField) {
        NSInteger coin = textField.text.integerValue;
        if (self.minCoin > 0) {
            if (coin < self.minCoin) {
                textField.text = @(self.minCoin).stringValue;
                [self.delegate cellViewEditingToast:EditingToastTypeTop toastStr:[NSString stringWithFormat:@"%@金额最小为%@",kCoinName,@(self.minCoin).stringValue]];
                [self.delegate payButtonCanClick:true];
            }
        }else{
            if (coin == 0) {
                textField.text = @"";




            }
        }
    }
}


- (void)dealloc{
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}

@end

@interface QYCLA_RoomRedEnvelopesVC ()<YZERoomRedEnvelopesCellViewDelegate>

@property (nonatomic, strong) UIScrollView *scrollView;

@property (nonatomic, strong) NSMutableArray <YZERoomRedEnvelopesCellView *>*viewArrays;

@property (nonatomic, strong) UILabel *qyParm_toastLabel;

@property (nonatomic, strong) UILabel *qyParm_priceLabel;
@property (nonatomic, strong) UILabel *shouxufei;
@property (nonatomic, strong) UIButton *qyParm_payButton;
@end

@implementation QYCLA_RoomRedEnvelopesVC


- (void)sendPrivateMsg:(NSDictionary *)parm {
    
    NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
    
    dataDic[@"content"] = @"[红包]";
    
    dataDic[@"repacket_content"] = parm[@"content"];
    dataDic[@"repacket_coin"] = parm[@"money"];
    dataDic[@"repacket_state"] = @"normal";
    
    dataDic[@"msgType"] = @"redpacket";
    
    
    NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
    qyParm_toUser[@"user_avatar"] = self.user_avatar;
    qyParm_toUser[@"user_id"] = self.user_id;
    qyParm_toUser[@"user_nickname"] = self.user_nickname;
    
    [QYCLA_PrivateChatDetailManager qyFunc_sendMessageWithParameters:dataDic qyParm_toUser:qyParm_toUser prepareHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    } qySucHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification object:dataDic];
    } failHandler:^(int code, NSString * _Nonnull msg, QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    }];
    
}



- (void)payClick {
    [self.view endEditing:true];
    if ([TIMManager sharedInstance].getLoginStatus != TIM_STATUS_LOGINED) {
           [[QYCLA_YZEUIKit sharedInstance] qyParm_loginIm:^{
               [self sendRedMessage];
           }];
           [Toast showTipsViewWithString:@"正在发送红包"];
           return;
    }
    [self sendRedMessage];
    
}
-(void)sendRedMessage{
    NSDictionary *qyParm_parm = @{};
    
    NSString *path = @"";
    if(self.redVCType == SendRedVCTypePrivate){
        YZERoomRedEnvelopesCellView *view1 = self.viewArrays[0];
        YZERoomRedEnvelopesCellView *view2 = self.viewArrays[1];
        NSString *coin = view1.centerTextField.text;
        NSString *content = view2.qyParm_leftTextField.text;
        
        //        NSString *get_type = kHMD("all");
        qyParm_parm = @{@"to_user_id":self.user_id,
                        @"money":coin,
                        @"content":content.isNotBlank?content:@"大吉大利，财源滚滚"};
        path = @"live/redenvelopet/sendChat";
    }else{
        YZERoomRedEnvelopesCellView *view1 = self.viewArrays[0];
        YZERoomRedEnvelopesCellView *view2 = self.viewArrays[1];
        YZERoomRedEnvelopesCellView *view3 = self.viewArrays[2];
        
        NSString *coin = view1.centerTextField.text;
        NSString *count = view2.centerTextField.text;
        NSString *content = view3.qyParm_leftTextField.text;
        
        NSString *get_type = kHMD("all");
        
        if (self.redVCType == SendRedVCTypeRoom) {
            get_type = view3.qyParm_canReceiveBtn.selected?kHMD("seat"):kHMD("room");
        }
        
        qyParm_parm = @{@"room_id":self.room_id,
                        @"get_type":get_type,
                        @"list_count":count.isNotBlank?count:@"1",
                        @"money":coin,
                        @"content":content.isNotBlank?content:@"大吉大利，财源滚滚"};
        
        if (count.integerValue > coin.integerValue) {
            [self cellViewEditingToast:EditingToastTypeTop toastStr:[NSString stringWithFormat:@"单个红包%@金额不得小于1",kCoinName]];
            return;
        }
        
        path = kHMD("live/redenvelopet/sendRedEnvelopeT");
    }
    
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:path pamameters:qyParm_parm qySucHandler:^(id  _Nonnull responseObject) {
        if(self.redVCType == SendRedVCTypePrivate){
            [self sendPrivateMsg:qyParm_parm];
        }
        [self.navigationController popViewControllerAnimated:true];
        [Toast showTipsViewWithString:@"发送成功"];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


- (void)listWillDisappear{
    [self.view endEditing:true];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"发红包";
    self.view.backgroundColor = kBackgroundColor;
    [self.view addSubview:self.scrollView];
    [self.scrollView whc_AutoSize:0 top:kNavigationBarHeight right:0 bottom:0];

    [self setupView];
}

- (void)setupView {
    NSMutableArray <YZERoomRedEnvelopesCellView *>*viewArr = [NSMutableArray array];
    
    QYCLA_ConfigModel *conf = [QYCLA_UserDefaults qyFunc_getConfigModel];
    QYCLA_UserModel *user = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    if(self.redVCType == SendRedVCTypePrivate){
        YZERoomRedEnvelopesCellView *view1 = [YZERoomRedEnvelopesCellView new];
        view1.minCoin = 100;
        view1.maxCoin = 500000;

        [view1.qyParm_leftLab setText:kstrForMat(conf.coin_name, @"金额")];
        [view1.qyParm_rightLab setText:conf.coin_name];
        [view1.centerTextField setPlaceholder:@"100-500000"];

        [view1.qyParm_subtitleLab setText:[NSString stringWithFormat:@"%@余额%@",conf.coin_name,user.user_coin]];

        YZERoomRedEnvelopesCellView *view3 = [YZERoomRedEnvelopesCellView new];
        view3.isPrivate = true;
        [view3.qyParm_leftTextField setPlaceholder:@"大吉大利，财源滚滚"];

        [viewArr addObject:view1];
        [viewArr addObject:view3];

    }else if (self.redVCType == SendRedVCTypeFullService) {
        YZERoomRedEnvelopesCellView *view1 = [YZERoomRedEnvelopesCellView new];
        [view1.qyParm_leftLab setText:kstrForMat(conf.coin_name, @"金额")];
        [view1.qyParm_rightLab setText:conf.coin_name];
        [view1.centerTextField setPlaceholder:kHMD("20000-100000")];

        view1.minCoin = 20000;
        view1.maxCoin = 100000;
        view1.maxRed = 500;
        [view1.qyParm_subtitleLab setText:[NSString stringWithFormat:@"%@余额%@",conf.coin_name,user.user_coin]];

        YZERoomRedEnvelopesCellView *view2 = [YZERoomRedEnvelopesCellView new];
        [view2.qyParm_leftLab setText:@"红包个数"];
        [view2.qyParm_rightLab setText:@"个"];
        [view2.centerTextField setPlaceholder:kHMD("1-500")];

        view2.maxRed = 500;

        YZERoomRedEnvelopesCellView *view3 = [YZERoomRedEnvelopesCellView new];
        view3.showPrompt = true;
        [view3.qyParm_leftTextField setPlaceholder:@"大吉大利，财源滚滚"];

        [viewArr addObject:view1];
        [viewArr addObject:view2];
        [viewArr addObject:view3];
    }else{
        YZERoomRedEnvelopesCellView *view1 = [YZERoomRedEnvelopesCellView new];
        [view1.qyParm_leftLab setText:kstrForMat(conf.coin_name, @"金额")];
        [view1.qyParm_rightLab setText:conf.coin_name];
        [view1.centerTextField setPlaceholder:kHMD("100-100000")];

        view1.minCoin = 100;
        view1.maxCoin = 100000;
        view1.maxRed = 200;
        [view1.qyParm_subtitleLab setText:[NSString stringWithFormat:@"%@余额%@",conf.coin_name,user.user_coin]];

        YZERoomRedEnvelopesCellView *view2 = [YZERoomRedEnvelopesCellView new];
        [view2.qyParm_leftLab setText:@"红包个数"];
        [view2.qyParm_rightLab setText:@"个"];
        [view2.centerTextField setPlaceholder:kHMD("1-200")];

        view2.maxRed = 200;
        [view2.qyParm_subtitleLab setText:[NSString stringWithFormat:@"当前聊天室%@人",self.qyParm_room_online_count]];

        YZERoomRedEnvelopesCellView *view3 = [YZERoomRedEnvelopesCellView new];
        [view3.qyParm_leftTextField setPlaceholder:@"大吉大利，财源滚滚"];

        [viewArr addObject:view1];
        [viewArr addObject:view2];
        [viewArr addObject:view3];
    }

    [viewArr enumerateObjectsUsingBlock:^(YZERoomRedEnvelopesCellView * _Nonnull view, NSUInteger idx, BOOL * _Nonnull stop) {
        view.delegate = self;
        [self.scrollView addSubview:view];
        view.whc_LeftSpace(0).whc_Width(kWidth);
        if (idx==0) {
            view.whc_TopSpace(5);
        }else{
            view.whc_TopSpaceToView(0, viewArr[idx-1]);
        }
    }];
    self.viewArrays = viewArr;
    
    UILabel *qyParm_priceLab = [UILabel new];
    [qyParm_priceLab setAttributedText:[self returnNeedMoneyAttr:0]];
    [self.scrollView addSubview:qyParm_priceLab];
    self.qyParm_priceLabel =  qyParm_priceLab;
    qyParm_priceLab.whc_TopSpaceToView(55, viewArr.lastObject).whc_CenterX(0);
    
    
    UILabel *shouxufei = [UILabel new];
    shouxufei.textColor = kTitleColor222;
    shouxufei.font = kGlobelRegularFont(10);
    [self.scrollView addSubview:shouxufei];
    self.shouxufei = shouxufei;
    shouxufei.whc_TopSpaceToView(0, qyParm_priceLab).whc_CenterX(0).whc_Height(40);
    
    
    UIButton *payBtn = [UIButton new];
    [payBtn setTitle:@"发红包" forState:UIControlStateNormal];
    [payBtn.titleLabel setFont:kGlobelRegularFont(16)];
    [payBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [payBtn addTarget:self action:@selector(payClick) forControlEvents:UIControlEventTouchUpInside];
    [self.scrollView addSubview:payBtn];
    payBtn.whc_TopSpaceToView(40, qyParm_priceLab).whc_CenterX(0).whc_Size(kScaleWidth(183), kScaleWidth(45));
    payBtn.layer.cornerRadius = kScaleWidth(45)/2;
    self.qyParm_payButton =  payBtn;
    [self payButtonCanClick:false];
    
    if(self.redVCType != SendRedVCTypePrivate){
        UILabel *qyParm_botLab = [UILabel new];
        qyParm_botLab.text = @"红包发出后每人领取的金额随机";
        qyParm_botLab.textColor = kTitleColor999;
        qyParm_botLab.font = kGlobelRegularFont(12);
        [self.scrollView addSubview:qyParm_botLab];
//        qyParm_botLab.whc_TopSpaceToView(8, payBtn).whc_CenterX(0);
        
        qyParm_botLab.whc_TopSpace(kHeight - (kIsiPhoneX ? 35 : 25) - kNavigationBarHeight - 70).whc_CenterX(0);
    }
    
    
    QYCLA_CustomButton *qyParm_rechgeBtn = [QYCLA_CustomButton new];
    [qyParm_rechgeBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_rechge_icon_right")] forState:UIControlStateNormal];

    [qyParm_rechgeBtn setTitle:@"去充值" forState:UIControlStateNormal];
    [qyParm_rechgeBtn setTitleColor:kColor(0xFEBC56) forState:UIControlStateNormal];
    [qyParm_rechgeBtn.titleLabel setFont:kGlobelRegularFont(12)];
    qyParm_rechgeBtn.qyParm_customType = YZEGradientTypeLeftToRight;
    [qyParm_rechgeBtn addTarget:self action:@selector(pushRechge) forControlEvents:UIControlEventTouchUpInside];
    [self.scrollView addSubview:qyParm_rechgeBtn];
    
//    UILabel *bottomLab = [UILabel new];
//    bottomLab.text = @"未领取红包，将于24小时后自动退还";
//    bottomLab.textColor = kTitleColor999;
//    bottomLab.font = kGlobelRegularFont(12);
//    [self.scrollView addSubview:qyParm_botLab];
    qyParm_rechgeBtn.whc_TopSpace(kHeight - (kIsiPhoneX ? 35 : 25) - kNavigationBarHeight - 45).whc_CenterX(0);


    [self.scrollView layoutIfNeeded];
    CGFloat height = viewArr.lastObject.whc_maxY;
    [self.scrollView setContentSize:CGSizeMake(kWidth, height)];
}


- (void)cellViewEditingToast:(EditingToastType)type toastStr:(NSString *)qyParm_str{
    [self.view endEditing:true];
    self.qyParm_toastLabel.text = qyParm_str;
    self.qyParm_toastLabel.hidden = false;
    switch (type) {
        case EditingToastTypeTop:
        {
            [self.qyParm_toastLabel setWhc_y:-50];
            [UIView animateWithDuration:0.5 animations:^{
                [self.qyParm_toastLabel setWhc_y:0];
            } completion:^(BOOL finished) {
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [UIView animateWithDuration:0.5 animations:^{
                        [self.qyParm_toastLabel setWhc_y:-50];
                    } completion:^(BOOL finished) {
                        self.qyParm_toastLabel.hidden = true;
                    }];
                });
            }];
        }
            break;
        case EditingToastTypeBottom:
        {
            [self.qyParm_toastLabel setWhc_y:kHeight];
            [UIView animateWithDuration:0.5 animations:^{
                [self.qyParm_toastLabel setWhc_y:kHeight/3 * 2];
            } completion:^(BOOL finished) {
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [UIView animateWithDuration:0.5 animations:^{
                        [self.qyParm_toastLabel setWhc_y:kHeight];
                    } completion:^(BOOL finished) {
                        self.qyParm_toastLabel.hidden = true;
                    }];
                });
            }];
        }
            break;
        default:
            break;
    }
}



- (void)payButtonCanClick:(BOOL)qyParm_can{
    NSInteger coin = self.viewArrays[0].centerTextField.text.integerValue;
//    NSInteger red = self.viewArrays[1].centerTextField.text.integerValue;
    if (qyParm_can) {
        if (coin>0) {
            CGFloat rate = 0;
            if(self.redVCType == SendRedVCTypePrivate){
                rate = [[QYCLA_UserDefaults qyFunc_getConfigModel].private_redpacket_rate floatValue]/100;
            }else{
                rate = [[QYCLA_UserDefaults qyFunc_getConfigModel].redpacket_rate floatValue]/100;
            }
            [self.qyParm_priceLabel setAttributedText:[self returnNeedMoneyAttr:coin]];
            self.shouxufei.text = [NSString stringWithFormat:@"手续费: %.0f%@",coin*rate,kCoinName];
        }else{
            qyParm_can = false;
        }
    }
    [self.qyParm_payButton setBackgroundColor:qyParm_can?kRedColor:kColor(0xdedede)];
    [self.qyParm_payButton setUserInteractionEnabled:qyParm_can];
}

- (void)pushRechge {
    [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
        [self.viewArrays[0].qyParm_subtitleLab setText:[NSString stringWithFormat:@"%@余额%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin]];
    }];
}

- (NSAttributedString *)returnNeedMoneyAttr:(NSInteger)qyParm_money{
    NSString *qyParm_str = [NSString stringWithFormat:@" %@ ",@(qyParm_money).stringValue];
    NSString *str2 = [NSString stringWithFormat:@"%@: %@",kCoinName,qyParm_str];
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:str2 color:kTitleColor222 font:kGlobelRegularFont(14)];
    [attr yy_setFont:kGlobelMediumFont(24) range:NSMakeRange(0, str2.length)];//[str2 rangeOfString:qyParm_str]
    return attr;
}

- (UIScrollView *)scrollView{
    if (!_scrollView) {
        _scrollView = [UIScrollView new];
        _scrollView.backgroundColor = [UIColor clearColor];
        _scrollView.showsVerticalScrollIndicator = false;
    }
    return _scrollView;
}


- (UIView *)listView{
    return self.view;
}

- (UILabel *)qyParm_toastLabel{
    if (!_qyParm_toastLabel) {
        UILabel *lab = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, kWidth, kMargin20)];
        [lab setBackgroundColor:kColor(0xF8E5E4)];
        lab.textColor = kRed2Color;
        lab.font = kGlobelRegularFont(12);
        lab.textAlignment = NSTextAlignmentCenter;
        lab.hidden = true;
        [self.view addSubview:lab];
        _qyParm_toastLabel = lab;
    }
    return _qyParm_toastLabel;;
}





@end
