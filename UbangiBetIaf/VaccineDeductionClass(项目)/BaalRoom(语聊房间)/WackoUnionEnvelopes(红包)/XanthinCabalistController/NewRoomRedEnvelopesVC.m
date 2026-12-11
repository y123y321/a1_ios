// Copy from QYCLA_RoomRedEnvelopesVC
#import "NewRoomRedEnvelopesVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_YZEUIKit.h"
#import "qyta-Swift.h"
#import "UITextField+JKInputLimit.h"

typedef NS_ENUM(NSInteger, EditingToastType) {
    EditingToastTypeTop,
    EditingToastTypeBottom
};

@protocol NewRoomRedEnvelopesCellViewDelegate <NSObject>

- (void)cellViewEditingToast:(EditingToastType)type toastStr:(NSString *)qyParm_str;

- (void)payButtonCanClick:(BOOL)qyParm_can;
@end

@interface NewRoomRedEnvelopesCellView : UIView<UITextFieldDelegate>

- (void)setCenterTextFieldPlaceholder:(NSString *)text;
- (void)setLeftTextFieldPlaceholder:(NSString *)text;
@property (weak, nonatomic) id<NewRoomRedEnvelopesCellViewDelegate> delegate;

@property (nonatomic, weak) UIView *qyParm_bgView;
@property (nonatomic, weak) UILabel *qyParm_rightLab;
@property (nonatomic, weak) UILabel *qyParm_leftLab;
@property (nonatomic, weak) UILabel *qyParm_subtitleLab;
@property (nonatomic, weak) UILabel *qyParm_subtitleRightLab;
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

@implementation NewRoomRedEnvelopesCellView
- (instancetype)init{
    if (self = [super init]) {
    }
    return self;
}
- (CGFloat)margin{
    if (!_margin) {
        _margin = kScaleWidth(17);
    }
    return _margin;
}


- (UITextField *)qyParm_leftTextField{
    if (!_qyParm_leftTextField) {
        UITextField *text = [UITextField new];
        text.textColor = UIColor.whiteColor;
        text.font = kGlobelMediumFont(12);
        text.jk_maxLength = 10;

        [self.qyParm_bgView addSubview:text];
        text.whc_LeftSpace(self.margin).whc_RightSpace(self.margin).whc_CenterY(0);
        _qyParm_leftTextField = text;
        if(!self.isPrivate){
            self.whc_Height(kScaleWidth(60 + 14) + 50);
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

        } else {
            self.whc_Height(kScaleWidth(48 + 14));
        }

    }
    return _qyParm_leftTextField;
}
- (UILabel *)qyParm_subtitleLab{
    if (!_qyParm_subtitleLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = kColor(0xFFBF58);
        lab.font = kGlobelMediumFont(12);
        [self addSubview:lab];
        lab.whc_LeftSpaceEqualViewOffset(self.qyParm_bgView, 15).whc_TopSpaceToView(10, self.qyParm_bgView).whc_Height(20);
        _qyParm_subtitleLab = lab;
        self.whc_Height(kScaleWidth(60 + 14) + 15);
    }
    return _qyParm_subtitleLab;
}

- (UILabel *)qyParm_subtitleRightLab{
    if (!_qyParm_subtitleRightLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = kColor(0x888A95);
        lab.font = kGlobelMediumFont(12);
        [self addSubview:lab];
        lab.whc_RightSpaceEqualViewOffset(self.qyParm_bgView, 15).whc_TopSpaceToView(10, self.qyParm_bgView).whc_Height(25);
        _qyParm_subtitleRightLab = lab;
    }
    return _qyParm_subtitleRightLab;
}

- (UITextField *)centerTextField{
    if (!_centerTextField) {
        UITextField *text = [UITextField new];
        text.textAlignment = NSTextAlignmentRight;
        text.textColor = UIColor.whiteColor;
        text.font = kGlobelMediumFont(12);
        text.keyboardType = UIKeyboardTypeNumberPad;
        text.delegate = self;
        [[NSNotificationCenter defaultCenter]addObserver:self selector:@selector(textFieldTextDidChangeOneCI:)name:UITextFieldTextDidChangeNotification object:text];

        [self.qyParm_bgView addSubview:text];
        text.whc_LeftSpaceToView(7, self.qyParm_leftLab).whc_RightSpaceToView(7, self.qyParm_rightLab).whc_CenterY(0);
        _centerTextField = text;
        [text addObserver:self
               forKeyPath:NSStringFromSelector(@selector(text))
                  options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld
                  context:nil];
    }
    return _centerTextField;
}

- (UILabel *)qyParm_rightLab{
    if (!_qyParm_rightLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = UIColor.whiteColor;
        lab.font = kGlobelMediumFont(12);
        _qyParm_rightLab = lab;
        [self.qyParm_bgView addSubview:lab];
        lab.whc_RightSpace(self.margin).whc_CenterY(0).whc_Width(kScaleWidth(16));
    }
    return _qyParm_rightLab;
}
- (UILabel *)qyParm_leftLab{
    if (!_qyParm_leftLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = UIColor.whiteColor;
        lab.font = kGlobelMediumFont(12);
        _qyParm_leftLab = lab;
        [self.qyParm_bgView addSubview:lab];
        lab.whc_LeftSpace(self.margin).whc_CenterY(0).whc_Width(kScaleWidth(80));
    }
    return _qyParm_leftLab;
}
- (UIView *)qyParm_bgView{
    if (!_qyParm_bgView) {
        UIView *qyParm_bgView = [UIView new];
        qyParm_bgView.backgroundColor = kColor(0x2D2D3B);
        [self addSubview:qyParm_bgView];
        qyParm_bgView.whc_LeftSpace(self.margin).whc_RightSpace(self.margin).whc_Height(kScaleWidth(48)).whc_TopSpace(kScaleWidth(14));
        qyParm_bgView.layer.cornerRadius = kScaleWidth(4);
        self.whc_Height(kScaleWidth(48 + 14));
        _qyParm_bgView = qyParm_bgView;
    }
    return _qyParm_bgView;
}

- (void)qyParm_click:(UIButton *)sender {
    sender.selected = !sender.selected;
}

- (void)setCenterTextFieldPlaceholder:(NSString *)text {
    NSDictionary *placeholderAttr = @{NSForegroundColorAttributeName : kColor(0x888A95),
                                      NSFontAttributeName : kGlobelMediumFont(12)};
    self.centerTextField.attributedPlaceholder = [[NSAttributedString alloc] initWithString:text attributes:placeholderAttr];
    self.qyParm_rightLab.textColor = kColor(0x888A95);
}

- (void)setLeftTextFieldPlaceholder:(NSString *)text {
    NSDictionary *placeholderAttr = @{NSForegroundColorAttributeName : kColor(0x888A95),
                                      NSFontAttributeName : kGlobelMediumFont(12)};
    self.qyParm_leftTextField.attributedPlaceholder = [[NSAttributedString alloc] initWithString:text attributes:placeholderAttr];
}

- (void)textFieldTextDidChangeOneCI:(NSNotification *)notification{
    UITextField *textfield = [notification object];
    NSString *text = textfield.text;
    if (textfield == self.centerTextField) {
        NSInteger coin = text.integerValue;
        textfield.text = @(coin).stringValue;
        BOOL qyParm_can = true;
        if (self.minCoin > 0) {
            textfield.textColor = UIColor.whiteColor;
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
        self.qyParm_bgView.backgroundColor = kColor(0x2D2D3B);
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

- (void)textFieldDidBeginEditing:(UITextField *)textField {
    if (textField == self.centerTextField) {
        self.qyParm_bgView.backgroundColor = kColor(0x3E4252);
    }
}

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary<NSKeyValueChangeKey,id> *)change
                       context:(void *)context {
    if (object != self.centerTextField) {
        return;
    }
    
    if ([keyPath isEqualToString:NSStringFromSelector(@selector(text))]) {
        NSString *newText = change[NSKeyValueChangeNewKey];
        if (newText.length > 0) {
            self.qyParm_rightLab.textColor = UIColor.whiteColor;
        } else {
            self.qyParm_rightLab.textColor = kColor(0x888A95);
        }
    }
}

- (void)dealloc{
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}

@end

@interface NewRoomRedEnvelopesVC ()<NewRoomRedEnvelopesCellViewDelegate>

@property (nonatomic, strong) UIScrollView *scrollView;

@property (nonatomic, strong) NSMutableArray <NewRoomRedEnvelopesCellView *>*viewArrays;

@property (nonatomic, strong) UILabel *qyParm_toastLabel;

@property (nonatomic, strong) UILabel *qyParm_priceLabel;
@property (nonatomic, strong) UILabel *shouxufei;
@property (nonatomic, strong) UIButton *qyParm_payButton;

@property (nonatomic, strong) NSDictionary *durationLimitData;
@property (nonatomic, strong) NSDictionary *limitData;
@end

@implementation NewRoomRedEnvelopesVC

NSString *redpacketContent = @"大吉大利，财源滚滚";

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
        NewRoomRedEnvelopesCellView *view1 = self.viewArrays[0];
        NewRoomRedEnvelopesCellView *view2 = self.viewArrays[1];
        NSString *coin = view1.centerTextField.text;
        NSString *content = view2.qyParm_leftTextField.text;

//        NSString *get_type = kHMD("all");
        qyParm_parm = @{@"to_user_id":self.user_id,
                        @"money":coin,
                        @"content":content.isNotBlank?content:redpacketContent};
        path = @"live/redenvelopet/sendChat";
    }else{
        NewRoomRedEnvelopesCellView *view1 = self.viewArrays[0];
        NewRoomRedEnvelopesCellView *view2 = self.viewArrays[1];
        NewRoomRedEnvelopesCellView *view3 = self.viewArrays[2];
        
        NSString *coin = view1.centerTextField.text;
        NSString *count = view2.centerTextField.text;
        NSString *content = view3.qyParm_leftTextField.text;
        
        NSString *get_type = kHMD("all");
        // 全服红包仅麦上领取条件
        NSString *on_seat = [self.limitData[@"value"] integerValue] == 1 ? @"Y" : @"N";
        if (self.redVCType == SendRedVCTypeRoom) {
//            get_type = view3.qyParm_canReceiveBtn.selected?kHMD("seat"):kHMD("room");
            get_type = [self.limitData[@"value"] integerValue] == 1 ? kHMD("seat") : kHMD("room");
        }

        qyParm_parm = @{@"room_id":self.room_id,
                        @"get_type":get_type,
                        @"list_count":count.isNotBlank?count:@"1",
                        @"money":coin,
                        @"start_time": self.durationLimitData[@"value"],
                        @"on_seat": on_seat,
                        @"content":content.isNotBlank?content:redpacketContent};
        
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
    self.view.backgroundColor = kColor(0x161823);
    [self.view addSubview:self.scrollView];
    CGFloat navigationBarHeight = self.gk_NavBarInit ? kNavigationBarHeight : 0;
    [self.scrollView whc_AutoSize:0 top:navigationBarHeight right:0 bottom:0];

    [self setupView];
}

- (void)setupView {
    NSMutableArray <NewRoomRedEnvelopesCellView *>*viewArr = [NSMutableArray array];
    
    QYCLA_ConfigModel *conf = [QYCLA_UserDefaults qyFunc_getConfigModel];
    QYCLA_UserModel *user = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    NSMutableAttributedString *coinNameAttr = [[NSMutableAttributedString alloc] initWithString:[conf.coin_name stringByAppendingString:@" "]
                                                                                     attributes:@{NSForegroundColorAttributeName : kColor(0x888A95),
                                                                                                  NSFontAttributeName : kGlobelMediumFont(12)}];
   
    
    if(self.redVCType == SendRedVCTypePrivate){
        NewRoomRedEnvelopesCellView *view1 = [NewRoomRedEnvelopesCellView new];
        view1.minCoin = 100;
        view1.maxCoin = 500000;
        
        [view1.qyParm_leftLab setText:@"金额"];
        [view1 setCenterTextFieldPlaceholder:@"100-500000"];
        [view1.qyParm_subtitleLab setText:[NSString stringWithFormat:@"%@金额最小为【100】", conf.coin_name]];
        [view1.qyParm_subtitleRightLab setAttributedText:coinNameAttr];
        
        NewRoomRedEnvelopesCellView *view3 = [NewRoomRedEnvelopesCellView new];
        view3.isPrivate = true;
        [view3 setLeftTextFieldPlaceholder:redpacketContent];

        [viewArr addObject:view1];
        [viewArr addObject:view3];

    } else {
        NSInteger minCoin = 100;
        NSInteger maxCoin = 100000;
        NSInteger maxRed = 200;
        
        if (self.redVCType == SendRedVCTypeFullService) {
            minCoin = 20000;
            maxRed = 500;
        }
        
        NewRoomRedEnvelopesCellView *view1 = [NewRoomRedEnvelopesCellView new];
        [view1.qyParm_leftLab setText:@"金额"];
        [view1 setCenterTextFieldPlaceholder:[NSString stringWithFormat:@"%zd-%zd", minCoin, maxCoin]];

        view1.minCoin = minCoin;
        view1.maxCoin = maxCoin;
        view1.maxRed = maxRed;
        [view1.qyParm_subtitleLab setText:[NSString stringWithFormat:@"*%@金额最小为【%zd】", conf.coin_name, minCoin]];
        [view1.qyParm_subtitleRightLab setAttributedText:coinNameAttr];

        NewRoomRedEnvelopesCellView *view2 = [NewRoomRedEnvelopesCellView new];
        [view2.qyParm_leftLab setText:@"红包个数"];
        [view2.qyParm_rightLab setText:@"个"];
        [view2 setCenterTextFieldPlaceholder:[NSString stringWithFormat:@"%d-%zd", 1, maxRed]];

        view2.maxRed = maxRed;
        [view2.qyParm_subtitleLab setText:@"*红包个数最小为【1】"];

        NewRoomRedEnvelopesCellView *view3 = [NewRoomRedEnvelopesCellView new];
        view3.isPrivate = true;
        [view3 setLeftTextFieldPlaceholder:redpacketContent];

        self.durationLimitData = @{@"name" : @"不限", @"value" : @"0"};
        self.limitData = @{@"name" : @"不限", @"value" : @"0"};
 
        NewRoomRedEnvelopesCellView *view4 = [self createDurationLimitView];
        NewRoomRedEnvelopesCellView *view5 = [self createLimitView];
        
        [viewArr addObject:view1];
        [viewArr addObject:view2];
        [viewArr addObject:view3];
        [viewArr addObject:view4];
        [viewArr addObject:view5];
    }

    [viewArr enumerateObjectsUsingBlock:^(NewRoomRedEnvelopesCellView * _Nonnull view, NSUInteger idx, BOOL * _Nonnull stop) {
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
    qyParm_priceLab.font = kGlobelMediumFont(12);
    qyParm_priceLab.textColor = kColor(0xFFBF58);
    qyParm_priceLab.text = [NSString stringWithFormat:@"余额%@：%@",conf.coin_name,user.user_coin];
//    [view1.qyParm_subtitleLab setText:[NSString stringWithFormat:@"%@余额%@",conf.coin_name,user.user_coin]];
    [self.scrollView addSubview:qyParm_priceLab];
    self.qyParm_priceLabel =  qyParm_priceLab;
//    qyParm_priceLab.whc_TopSpaceToView(55, viewArr.lastObject).whc_CenterX(0);
    
    UILabel *shouxufei = [UILabel new];
    shouxufei.textColor = kColor(0x888A95);
    shouxufei.font = kGlobelRegularFont(12);
    [self.scrollView addSubview:shouxufei];
    self.shouxufei = shouxufei;
//    shouxufei.whc_TopSpaceToView(0, qyParm_priceLab).whc_CenterX(0).whc_Height(40);
    
    
    UIButton *payBtn = [UIButton new];
    [payBtn setTitle:@"发红包" forState:UIControlStateNormal];
    [payBtn.titleLabel setFont:kGlobelMediumFont(15)];
    [payBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [payBtn setTitleColor:kColor(0x888A95) forState:UIControlStateDisabled];
    [payBtn addTarget:self action:@selector(payClick) forControlEvents:UIControlEventTouchUpInside];
    [self.scrollView addSubview:payBtn];
//    payBtn.whc_TopSpaceToView(40, qyParm_priceLab).whc_CenterX(0).whc_Width(kWidth - 34).whc_Height(kScaleWidth(45));
    payBtn.layer.cornerRadius = kScaleWidth(8);
    self.qyParm_payButton =  payBtn;
    [self payButtonCanClick:false];
    
    [qyParm_priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(payBtn).offset(kScaleWidth(17));     
        make.bottom.equalTo(payBtn.mas_top).offset(-kScaleWidth(12));
    }];

    [shouxufei mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(payBtn).offset(-kScaleWidth(17));
        make.centerY.equalTo(qyParm_priceLab);
    }];
    
    UIView *lastCell = viewArr.lastObject;
    [payBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(0);
        make.width.mas_equalTo(kWidth - 34);
        make.height.mas_equalTo(kScaleWidth(45));
        make.top.equalTo(lastCell.mas_bottom).offset(kScaleWidth(150));
    }];
    
    UIStackView *tipsStack = [[UIStackView alloc] init];
    tipsStack.axis = UILayoutConstraintAxisVertical;
    tipsStack.alignment = UIStackViewAlignmentCenter;
    tipsStack.spacing = kScaleWidth(6);
    [self.scrollView addSubview:tipsStack];
    
    [tipsStack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(0);
        make.width.mas_equalTo(kWidth);
        make.top.equalTo(payBtn.mas_bottom).offset(kScaleWidth(20));
    }];
    
    if (self.redVCType != SendRedVCTypePrivate) {
        UILabel *qyParm_botLab = [UILabel new];
        qyParm_botLab.text = @"红包发出后每人领取的金额随机";
        qyParm_botLab.textColor = UIColor.whiteColor;
        qyParm_botLab.font = kGlobelRegularFont(12);
        [tipsStack addArrangedSubview:qyParm_botLab];
    }
    
    QYCLA_CustomButton *qyParm_rechgeBtn = [QYCLA_CustomButton new];
    [qyParm_rechgeBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_rechge_icon_right")] forState:UIControlStateNormal];
    
    [qyParm_rechgeBtn setTitle:@"去充值" forState:UIControlStateNormal];
    [qyParm_rechgeBtn setTitleColor:kColor(0xFEBC56) forState:UIControlStateNormal];
    [qyParm_rechgeBtn.titleLabel setFont:kGlobelRegularFont(12)];
    qyParm_rechgeBtn.titleLabel.lineBreakMode = NSLineBreakByClipping;
    qyParm_rechgeBtn.qyParm_customType = YZECustomTypeTitleLeftImageRightCenter;
    [qyParm_rechgeBtn addTarget:self action:@selector(pushRechge) forControlEvents:UIControlEventTouchUpInside];
    
    UILabel *bottomLab = [UILabel new];
    bottomLab.text = @"未领取红包，将于24小时后自动退还";
    bottomLab.textColor = UIColor.whiteColor;
    bottomLab.font = kGlobelRegularFont(12);
    
    [tipsStack addArrangedSubview:bottomLab];
    [tipsStack addArrangedSubview:qyParm_rechgeBtn];
    
    [self.scrollView layoutIfNeeded];
    CGFloat height = self.scrollView.subviews.lastObject.whc_maxY;
    [self.scrollView setContentSize:CGSizeMake(kWidth, height)];
}

- (NewRoomRedEnvelopesCellView *)createDurationLimitView {
    NSArray *limitDicts = @[
        @{@"name" : @"5分钟", @"value" : @"5"},
        @{@"name" : @"4分钟", @"value" : @"4"},
        @{@"name" : @"3分钟", @"value" : @"3"},
        @{@"name" : @"2分钟", @"value" : @"2"},
        @{@"name" : @"1分钟", @"value" : @"1"},
        @{@"name" : @"不限", @"value" : @"0"},
    ];
    NSMutableArray *datas = [NSMutableArray array];
    [limitDicts enumerateObjectsUsingBlock:^(NSDictionary *dict, NSUInteger idx, BOOL * _Nonnull stop) {
        [datas addObject:dict[@"name"]];
    }];
    MJWeakSelf
    __block NewRoomRedEnvelopesCellView *view4 = nil;
    view4 = [self createLimitView:@"领取倒计时" 
                            datas:datas 
                      clickHandle:^ {
        NSString *currentValue = self.durationLimitData[@"name"];
        PickerModalViewController *picker = [[PickerModalViewController alloc] init];
        picker.data = datas;
        picker.selectedRow = [datas indexOfObject:currentValue];
        picker.completion = ^(NSInteger row, NSString * _Nullable text) {
            view4.centerTextField.text = text;
            weakSelf.durationLimitData = limitDicts[row];
        };
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentViewController:picker 
                                                                             animated:YES 
                                                                           completion:nil];
    }];
    return view4;
}

- (NewRoomRedEnvelopesCellView *)createLimitView {
    NSArray *limitDicts = @[
        @{@"name" : @"仅麦上用户领取", @"value" : @"1"},
        @{@"name" : @"不限", @"value" : @"0"},
    ];
    NSMutableArray *datas = [NSMutableArray array];
    [limitDicts enumerateObjectsUsingBlock:^(NSDictionary *dict, NSUInteger idx, BOOL * _Nonnull stop) {
        [datas addObject:dict[@"name"]];
    }];
    
    MJWeakSelf
    __block NewRoomRedEnvelopesCellView *view5 = nil;
    view5 = [self createLimitView:@"领取条件"
                            datas:datas 
                      clickHandle:^ {
        NSString *currentValue = self.limitData[@"name"];
        PickerModalViewController *picker = [[PickerModalViewController alloc] init];
        picker.data = datas;
        picker.selectedRow = [datas indexOfObject:currentValue];
        picker.completion = ^(NSInteger row, NSString * _Nullable text) {
            view5.centerTextField.text = text;
            weakSelf.limitData = limitDicts[row];
        };
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentViewController:picker 
                                                                             animated:YES 
                                                                           completion:nil];
    }];
    return view5;
}

- (NewRoomRedEnvelopesCellView *)createLimitView:(NSString *)title 
                                           datas:(NSArray <NSString *> *)datas
                                     clickHandle:(void(^)(void))clickHandle {
    NSTextAttachment *arrowAttach = [[NSTextAttachment alloc] init];
    arrowAttach.image = [UIImage imageNamed:@"icon_arrow_down"];
    arrowAttach.bounds = CGRectMake(0, 0, kScaleWidth(10), kScaleWidth(6));
    NSAttributedString *arrowAttr = [NSAttributedString attributedStringWithAttachment:arrowAttach]; 
    
    NewRoomRedEnvelopesCellView *view5 = [[NewRoomRedEnvelopesCellView alloc] init];
    view5.qyParm_leftLab.text = title;
    view5.centerTextField.text = @"不限";
    view5.qyParm_rightLab.attributedText = arrowAttr;
    view5.centerTextField.enabled = NO;
    [view5 setCenterTextFieldPlaceholder:@"不限"];
    
    view5.userInteractionEnabled = YES;
    [view5 addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        clickHandle();
    }]];
    return view5;
}

- (void)cellViewEditingToast:(EditingToastType)type toastStr:(NSString *)qyParm_str {}

/*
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
*/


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
//            [self.qyParm_priceLabel setAttributedText:[self returnNeedMoneyAttr:coin]];
            self.shouxufei.text = [NSString stringWithFormat:@"手续费约%.0f%@", coin*rate, kCoinName];
        }else{
            qyParm_can = false;
        }
    }
    [self.qyParm_payButton setBackgroundColor:qyParm_can ? kColor(0xFE2B54) : kColor(0x2D2D3B)];
    [self.qyParm_payButton setEnabled:qyParm_can];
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
