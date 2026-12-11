
#import "QYCLA_WQWRotaryShowBView.h"


@interface QYCLA_WQWRotaryShowBView()<UIGestureRecognizerDelegate,UITextFieldDelegate>



@property(nonatomic, assign) BOOL doingFast;
@property(nonatomic, strong) YYTimer *fastTime;

@end

@implementation QYCLA_WQWRotaryShowBView

- (void)qyFunc_addGesture {
    MJWeakSelf
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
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


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self qyFunc_addGesture];
        [self setupUI];
        MJWeakSelf
        [UIView animateWithDuration:0.3 animations:^{
            weakSelf.containerView.alpha = 1;
            weakSelf.backgroundColor = kRGBColor(0x000000, 0.4);
        }];
    }
    return self;
}

- (void)setupUI {
    UIView *conView = [UIView new];
    conView.alpha = 0;
    
    [self addSubview:conView];
    
    
    UIImageView *ibgimg = [UIImageView new];
    ibgimg.image = [kHMD("rotary_buy_bg") qyFunc_defaultCapInsetsResizableImage];

    ibgimg.tag = 8888888;
    [conView addSubview:ibgimg];
    [ibgimg whc_AutoSize:0 top:0 right:0 bottom:0];
    self.containerView = conView;

    UIImageView *topImg = [UIImageView new];
    [conView addSubview:topImg];
    self.containerTopImg = topImg;
    topImg.whc_CenterX(0).whc_TopSpace(kScaleWidth(21));

    
    UIColor *color1 = kBlue2Color;
    UILabel *left1 = [UILabel newLabByColor:color1 font:kGlobelRegularFont(14)];
    left1.text = @"数量";
    UILabel *left2 = [UILabel newLabByColor:color1 font:kGlobelRegularFont(14)];
    left2.text = @"价格";
    self.containerLeftLab = left2;
    

    UIView *countBgView = [UIView new];
    countBgView.backgroundColor = kColor(0x1D1DBB);
    kCornerViewBorderRadius(countBgView, kScaleWidth(12.5), 1.5, kColor(0x89D2DB));
    

    
    UITextField *countLab = [[UITextField alloc] init];
    countLab.textAlignment = NSTextAlignmentCenter;
    countLab.keyboardType = UIKeyboardTypeNumberPad;
    countLab.text = @"1";

    countLab.textColor = color1;
    countLab.font = kGlobelRegularFont(14);
    countLab.delegate = self;

    self.qyParm_countLab = countLab;

    
    UIButton *leLab = [UIButton new];
    [leLab setImage:[kIMAGEMake(kHMD("allnotc_coin-")) kkkimageWithTintColor:color1] forState:UIControlStateNormal];

    UIButton *leLab2 = [UIButton new];
    [leLab2 setImage:[kIMAGEMake(kHMD("allnotc_coin+"))kkkimageWithTintColor:color1] forState:UIControlStateNormal];



    UILabel *coinLab = [UILabel newLabByColor:color1 font:kGlobelRegularFont(14)];
    coinLab.text = @"0";

    self.cotCoinLab = coinLab;

    UIImageView *coinimg = [[UIImageView alloc]initWithImage:kLitCoinImage];
    self.cotCoinImg = coinimg;

    
    UIButton *buyBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(16) title:@"立即兑换"];
    [buyBtn setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.toColor = kColor(0x008EFF);
        graColor.fromColor = kColor(0x68E0CF);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(kScaleWidth(125), kScaleWidth(33)) cornerRadius:QQRadiusMakeSame(kScaleWidth(16.5))] forState:UIControlStateNormal];
    self.buyBtn = buyBtn;
    [buyBtn addTarget:self action:@selector(touchBuy) forControlEvents:UIControlEventTouchUpInside];
    
    [self.containerView addSubview:left1];
    [self.containerView addSubview:left2];
    [self.containerView addSubview:countBgView];
    [self.containerView addSubview:countLab];
    [self.containerView addSubview:leLab];
    [self.containerView addSubview:leLab2];
    [self.containerView addSubview:coinLab];
    [self.containerView addSubview:coinimg];
    [self.containerView addSubview:buyBtn];

    
    left1.whc_LeftSpace(kScaleWidth(25)).whc_TopSpace(kScaleWidth(80));
    left2.whc_LeftSpaceEqualView(left1).whc_TopSpaceToView(kScaleWidth(30), left1);
    
    
    countLab.whc_RightSpace(kScaleWidth(67)).whc_Height(27).whc_CenterYToView(0, left1).whc_WidthAuto().whc_Width(kScaleWidth(90)).whc_LessOrEqual();
    leLab.whc_Size(28, 28).whc_CenterYToView(0, countLab).whc_RightSpaceToView(kScaleWidth(7), countLab);
    leLab2.whc_SizeEqualView(leLab).whc_CenterYToView(0, countLab).whc_LeftSpaceToView(kScaleWidth(7), countLab);
    countBgView.whc_Height(kScaleWidth(25)).whc_CenterYToView(0, countLab).whc_LeftSpaceEqualViewOffset(leLab, 0).whc_RightSpaceEqualViewOffset(leLab2, 0);

    
    coinLab.whc_RightSpaceEqualView(countBgView).whc_CenterYToView(0, left2);
    coinimg.whc_RightSpaceToView(4, coinLab).whc_CenterYToView(0, coinLab).whc_SizeWH(kScaleWidth(14));
    
    buyBtn.whc_Size(kScaleWidth(125), kScaleWidth(33)).whc_CenterX(0).whc_TopSpace(kScaleWidth(170));
    

    MJWeakSelf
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

- (void)qyFunc_hideView {
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.alpha = 0;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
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

- (void)timeAdd {
    NSInteger cin = self.cin;
        NSInteger int1 = self.qyParm_countLab.text.integerValue + cin;
        if (int1 > 1000) {
            self.qyParm_countLab.text = kHMD("1000");

            return;
        }
    self.qyParm_countLab.text = @(self.qyParm_countLab.text.integerValue + cin).stringValue;
    [self refreshCoinLab];
}
- (void)timeJian {
    NSInteger cin = self.cin;
        NSInteger int1 = self.qyParm_countLab.text.integerValue - cin;
        if (int1 < 1) {
            self.qyParm_countLab.text = @"1";

            return;
        }

    self.qyParm_countLab.text = @(self.qyParm_countLab.text.integerValue - cin).stringValue;
    
    [self refreshCoinLab];
}

- (void)refreshCoinLab {
    NSInteger pce = 10;
    if (self.singePic) {
        pce = self.singePic.integerValue;
    }
    self.cotCoinLab.text = @(self.qyParm_countLab.text.integerValue * pce).stringValue;
}


- (void)textFieldDidEndEditing:(UITextField *)textField {
    
    if (!textField.text.isNotBlank || [textField.text integerValue]==0) {
        textField.text = @"1";

    } else if ([textField.text integerValue] > 1000) {
        textField.text = kHMD("1000");

    }
    [self refreshCoinLab];
}

- (void)setSingePic:(NSString *)singePic{
    _singePic = singePic;
    self.cotCoinLab.text = singePic;
    
}

@end
