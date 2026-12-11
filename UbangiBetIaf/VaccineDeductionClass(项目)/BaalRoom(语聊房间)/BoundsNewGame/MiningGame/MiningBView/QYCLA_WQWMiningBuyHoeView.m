
#import "QYCLA_WQWMiningBuyHoeView.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_WQWMiningBuyHoeView()<UITextFieldDelegate>

@property(nonatomic, strong) NSMutableArray <UILabel *> *changeLabArray;

@property(nonatomic, weak) UITextField *qyParm_coinLab;
@property(nonatomic, weak) UILabel *qyParm_countLab;

@property(nonatomic, assign) BOOL doingFast;
@property(nonatomic, strong) YYTimer *fastTime;

@end

@implementation QYCLA_WQWMiningBuyHoeView


- (void)clickBuy:(UIButton *)sendr {
    [self endEditing:true];
    MJWeakSelf
    if (self.qyParm_coinLab.text.integerValue > [QYCLA_UserDefaults qyFunc_getUserModel].user_coin.integerValue) {
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_WQWMiningBuyHoeView *view = [[QYCLA_WQWMiningBuyHoeView alloc]initRecg:self.isDream];
        view.frame = CGRectMake(0, 0, kWidth, kHeight);
        [vc.view addSubview:view];
    }else{
        NSDictionary *parm = @{@"room_id":self.room_id,

                               @"mining_flg":self.isLeft?@"mining_lucky":@"mining_dream",
                               @"number":self.qyParm_countLab.text
        };
        
        [QYCLA_CommonRequestManager qyFunc_miningBuyHoeWithParameters:parm qySucHandler:^(id  _Nonnull responseObject) {
            NSDictionary *data = [responseObject valueForKey:@"d"];

            NSString *user_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_coin"]];
            QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
            userInfo.user_coin = user_coin;
            [QYCLA_UserDefaults qyFunc_storeUserModel:userInfo];
            
            NSString *hammer_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"shovel_number"]];

            if (weakSelf.qyParm_exchangeSuccessHandler) {
                weakSelf.qyParm_exchangeSuccessHandler(hammer_number);
            }
            [weakSelf qyFunc_hideView];
            [Toast showTipsViewWithString:@"购买成功"];
        }];
    }
}

- (instancetype)initRecg:(BOOL)isDream{
    self = [super initWithDream:isDream];
    if (self) {
        [self qyFunc_setupUI2];
    }
    return self;
}

- (void)qyFunc_setupUI2 {
    
    self.containerView.whc_Width(kScaleWidth(311)).whc_Height(kScaleWidth(222)).whc_Center(0, 0);
    [self.containerTopImg setImage:kIMAGEMake(kstrForMat(kHMD("mining_buy_n"), self.isDream?@"2":@"1"))];


    UILabel *coenLab = [UILabel newLabByColor:self.isDream?kColor(0xAFDAF5):kColor(0xF5D7AF) font:kRegularF14];
    coenLab.text = [NSString stringWithFormat:@"当前%@不足，是否前往充值?",kCoinName];
    [self.containerView addSubview:coenLab];
    coenLab.whc_CenterX(0).whc_TopSpaceToView(kMargin16, self.containerTopImg);
    
    UIButton *lefBnt = [UIButton new];
    [lefBnt setImage:kIMAGEMake(kstrForMat(kHMD("mining_buy_canl"), self.isDream?@"2":@"1")) forState:UIControlStateNormal];

    [self.containerView addSubview:lefBnt];
    
    UIButton *lefBnt2 = [UIButton new];
    [lefBnt2 setImage:kIMAGEMake(kstrForMat(kHMD("mining_buy_by"), self.isDream?@"2":@"1")) forState:UIControlStateNormal];

    [self.containerView addSubview:lefBnt2];
    
    lefBnt.whc_Size(kScaleWidth(98), kScaleWidth(40)).whc_TopSpace(kScaleWidth(140)).whc_CenterX(-kScaleWidth(55));
    lefBnt2.whc_SizeEqualView(lefBnt).whc_CenterYToView(0, lefBnt).whc_CenterX(kScaleWidth(55));

    [lefBnt addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    
    MJWeakSelf
    [lefBnt2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
        }];
    }];
}

- (instancetype)initWithPram:(BOOL)isDream :(BOOL)isLeft{
    self = [super initWithDream:isDream];
    if (self) {
        self.isLeft = isLeft;
        [self qyFunc_setupUI];
        [IQKeyboardManager sharedManager].enableAutoToolbar = YES;
        [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = YES;
    }
    return self;
}
- (void)dealloc {
    
    [IQKeyboardManager sharedManager].enableAutoToolbar = NO;
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = NO;
}


- (void)qyFunc_setupUI {
    
    
    self.containerView.whc_SizeWH(kScaleWidth(310)).whc_Center(0, 0);
    [self.containerTopImg setImage:kIMAGEMake(kstrForMat(kHMD("mining_buy_top"), self.isDream?(self.isLeft?@"1":@"2"):(self.isLeft?@"3":@"4")))];

    
    
    
    
    
    

    
    
    self.changeLabArray = [NSMutableArray array];
    
    UILabel *left1 = [UILabel new];
    left1.text = @"数量";
    [self.changeLabArray addObject:left1];
    
    UILabel *left2 = [UILabel new];
    left2.text = @"价格";
    [self.changeLabArray addObject:left2];
    
    
    UIImageView *bg1View = [[UIImageView alloc]initWithImage:[kstrForMat(kHMD("mining_buy_ctbg"), self.isDream?@"2":@"1") qyFunc_defaultCapInsetsResizableImage]];


    [self.containerView addSubview:bg1View];

    UIColor *color1 = self.isDream?kColor(0xAFDAF5):kColor(0xF5D7AF);

    UITextField *countLab = [[UITextField alloc] init];
    countLab.textAlignment = NSTextAlignmentCenter;
    countLab.keyboardType = UIKeyboardTypeNumberPad;
    countLab.text = @"10";

    countLab.textColor = color1;
    countLab.font = kGlobelRegularFont(14);
    countLab.delegate = self;

    self.qyParm_countLab = countLab;

    UIButton *leLab = [UIButton new];
    [leLab setImage:[kIMAGEMake(kHMD("allnotc_coin-")) kkkimageWithTintColor:self.isDream?kColor(0xA6C4FF):kColor(0xf0c48a)] forState:UIControlStateNormal];

    [self.containerView addSubview:leLab];
    UIButton *leLab2 = [UIButton new];
    [leLab2 setImage:[kIMAGEMake(kHMD("allnotc_coin+"))kkkimageWithTintColor:self.isDream?kColor(0xA6C4FF):kColor(0xf0c48a)] forState:UIControlStateNormal];

    [self.containerView addSubview:leLab2];

    UILabel *coinLab = [UILabel new];
    coinLab.text = @"10";

    self.qyParm_coinLab = coinLab;
    [self.changeLabArray addObject:coinLab];

    UIImageView *coinimg = [[UIImageView alloc]initWithImage:kLitCoinImage];
    [self.containerView addSubview:coinimg];

    
    
    UIButton *buyBtn = [UIButton new];
    [buyBtn setImage:kIMAGEMake(kstrForMat(kHMD("mining_buy_btn"), self.isDream?@"2":@"1")) forState:UIControlStateNormal];

    [self.containerView addSubview:buyBtn];
    
    UIImageView *lefHoe = [UIImageView  qyFunc_markImageByName:kstrForMat(kHMD("mining_hoe"), self.isLeft?@"1":@"2")];

    [buyBtn addSubview:lefHoe];
    [buyBtn addTarget:self action:@selector(clickBuy:) forControlEvents:UIControlEventTouchUpInside];
    
    
    UILabel *userCoinLab = [UILabel new];
    [self.changeLabArray addObject:userCoinLab];
    userCoinLab.text = [NSString stringWithFormat:@"%@余额：%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];

    
    
    
    UIButton *buttt1 = [UIButton newBtnByPram:self.isDream?color1:kColor(0xFBC508) font:kRegularF14 title:@"充值"];
    [buttt1 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
            userCoinLab.text = [NSString stringWithFormat:@"%@余额：%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
        }];
    }];
    [self.containerView addSubview:buttt1];
    


    MJWeakSelf
    [self.changeLabArray enumerateObjectsUsingBlock:^(UILabel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [weakSelf.containerView addSubview:obj];
        obj.font = kGlobelRegularFont(14);
        if (idx > 1) {
            obj.textColor = [color1 colorWithAlphaComponent:0.6];
        }else{
            obj.textColor = color1;
        }
    }];
    [self.containerView addSubview:countLab];

    
    left1.whc_LeftSpace(kScaleWidth(36)).whc_TopSpace(kScaleWidth(84));
    left2.whc_LeftSpaceEqualView(left1).whc_TopSpaceToView(kScaleWidth(23), left1);
    
    
    countLab.whc_RightSpace(kScaleWidth(67)).whc_Height(28).whc_CenterYToView(0, left1).whc_WidthAuto();
    leLab.whc_Size(28, 28).whc_CenterYToView(0, countLab).whc_RightSpaceToView(kScaleWidth(7), countLab);
    leLab2.whc_SizeEqualView(leLab).whc_CenterYToView(0, countLab).whc_LeftSpaceToView(kScaleWidth(7), countLab);
    bg1View.whc_HeightEqualView(countLab).whc_CenterYToView(0, countLab).whc_LeftSpaceEqualViewOffset(leLab, 0).whc_RightSpaceEqualViewOffset(leLab2, 0);

    
    coinLab.whc_RightSpaceEqualView(bg1View).whc_CenterYToView(0, left2);
    coinimg.whc_RightSpaceToView(2, coinLab).whc_CenterYToView(0, coinLab).whc_SizeWH(kScaleWidth(12));
    
    buyBtn.whc_Size(kScaleWidth(150), kScaleWidth(40)).whc_CenterX(0).whc_TopSpace(kScaleWidth(180));
    lefHoe.whc_SizeWH(kScaleWidth(21)).whc_CenterY(0).whc_RightSpace(kScaleWidth(38));
    
    userCoinLab.whc_CenterX(-10).whc_TopSpaceToView(kScaleWidth(20), buyBtn);
    buttt1.whc_LeftSpaceToView(3, userCoinLab).whc_CenterYToView(0, userCoinLab);
    
    
    
    
    [leLab addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf timeJian];
    }];

    [leLab2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf timeAdd];
    }];
    UILongPressGestureRecognizer *gems2 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(longclick2:)];
    [leLab addGestureRecognizer:gems2];

    UILongPressGestureRecognizer *gems = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(longclick:)];
    [leLab2 addGestureRecognizer:gems];

    
}



- (void)longclick:(UILongPressGestureRecognizer*)sender{
    if (sender.state == UIGestureRecognizerStateBegan){
        self.doingFast = true;
    }else if (sender.state == UIGestureRecognizerStateEnded){
        self.doingFast = false;
    }
    [self changeCoin:true];
}
- (void)longclick2:(UILongPressGestureRecognizer*)sender{
    if (sender.state == UIGestureRecognizerStateBegan){
        self.doingFast = true;
    }else if (sender.state == UIGestureRecognizerStateEnded){
        self.doingFast = false;
    }
    [self changeCoin:false];
}

- (void)changeCoin:(BOOL)isAdd {
    if (self.doingFast && !self.fastTime) {
        self.fastTime = [YYTimer timerWithTimeInterval:0.2 target:self selector:isAdd?@selector(timeAdd):@selector(timeJian) repeats:true];
    }else{
        if (!self.doingFast) {
            [self.fastTime invalidate];
            self.fastTime = nil;
        }
    }
}

- (void)setInfoModel:(WMiningInfoModel *)infoModel{
    [super setInfoModel:infoModel];
    [self refreshCoinLab];

}

- (void)timeAdd {
    NSInteger cin = 10;
        NSInteger int1 = self.qyParm_countLab.text.integerValue + cin;
        if (int1 > 1000) {
            self.qyParm_countLab.text = kHMD("1000");

            return;
        }
    self.qyParm_countLab.text = @(self.qyParm_countLab.text.integerValue + cin).stringValue;
    [self refreshCoinLab];
}
- (void)timeJian {
    NSInteger cin = 10;
        NSInteger int1 = self.qyParm_countLab.text.integerValue - cin;
        if (int1 < 10) {
            self.qyParm_countLab.text = @"10";

            return;
        }

    self.qyParm_countLab.text = @(self.qyParm_countLab.text.integerValue - cin).stringValue;
    
    [self refreshCoinLab];
}

- (void)refreshCoinLab {
    NSInteger pce = 100;
    if (self.infoModel) {
        pce = self.isLeft?self.infoModel.mining_lucky.shovel_unit_price:self.infoModel.mining_dream.shovel_unit_price;
    }
    self.qyParm_coinLab.text = @(self.qyParm_countLab.text.integerValue * pce).stringValue;
}


- (void)textFieldDidEndEditing:(UITextField *)textField {
    
    if (!textField.text.isNotBlank || [textField.text integerValue]==0) {
        textField.text = @"10";

    } else if ([textField.text integerValue] > 1000) {
        textField.text = kHMD("1000");

    }
    [self refreshCoinLab];
}



@end

