
#import "QYCLA_ConfirmPayPopView.h"
#import "QYCLA_GradientButton.h"

@interface QYCLA_ConfirmPayPopView ()

@property (strong, nonatomic) UILabel *coinLab;

@property (assign, nonatomic) NSInteger h;

@property (strong, nonatomic) UILabel *ctLab;

@property (strong, nonatomic) UIView *ctView;

@property (strong, nonatomic) QYCLA_GradientButton *qyParm_exchangeButton;

@end

@implementation QYCLA_ConfirmPayPopView

- (instancetype)init {
    if (self == [super init]) {
        
        [self initUI];
        
        
    }
    return self;
}

- (instancetype)initChangeCoin:(BOOL)isChange {
    if (self == [super init]) {
        
        if (isChange) {
            self.h = kScaleWidth(120);
        } else {
            self.h = 0;
        }
        
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.backgroundColor = [UIColor whiteColor];
    
    
    UILabel *titleLab = [UILabel new];
    titleLab.text = @"确认支付";
    titleLab.textColor = kTitleColor222;
    titleLab.font = kGlobelMediumFont(16);
    [self addSubview:titleLab];

    [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kMargin16);
        make.centerX.equalTo(self);
    }];
    
    MJWeakSelf;
    UIButton *backBtn = [[UIButton alloc] init];
    [backBtn setImage:kIMAGEMake(kHMD("icon_down_grey-pop")) forState:(UIControlStateNormal)];

    [backBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_dismissAnimated:true completion:nil];
    }];
    [self addSubview:backBtn];
    
    [backBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(titleLab);
        make.right.offset(-kScaleWidth(20));
    }];
    
    UILabel *coinLab = [UILabel new];
    coinLab.text = kHMD("￥0.00");

    coinLab.textColor = kTitleColor222;
    coinLab.font = kGlobelMediumFont(28);
    [self addSubview:coinLab];
    _coinLab = coinLab;
    [coinLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleLab.mas_bottom).offset(kScaleWidth(35));
        make.centerX.equalTo(self);
    }];
    
    
    UILabel *orderLab = [UILabel new];
    orderLab.textColor = kTitleColor222;
    orderLab.font = kGlobelMediumFont(12);
    [self addSubview:orderLab];
    
    NSMutableAttributedString *tipString = [[NSMutableAttributedString alloc] initWithString:@"当前余额："];
    tipString.yy_color = kTitleColor999;
    
    NSString *coin = self.h > 0 ? [NSString stringWithFormat:@"%@%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin] : [NSString stringWithFormat:@"%@%@",kCoinNameTechnician,[QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin];
    
    NSMutableAttributedString *coinString = [[NSMutableAttributedString alloc] initWithString:coin];
    
    coinString.yy_color = kRed2Color;
    [tipString appendAttributedString:coinString];
    orderLab.attributedText = tipString;
    

    [orderLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(coinLab.mas_bottom).offset(kScaleWidth(20));
        make.centerX.equalTo(self);
    }];
    
    UIView *view = [[UIView alloc] init];
    view.layer.backgroundColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;
    view.layer.cornerRadius = 12;
    [self addSubview:view];
    self.ctView = view;
    
    [view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(orderLab.mas_bottom).offset(kScaleWidth(24));
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(self.h<=0?:kScaleWidth(100));
    }];
    
    
    UILabel *ctLab = [[UILabel alloc] init];
    ctLab.numberOfLines = 0;
    [view addSubview:ctLab];
    self.ctLab = ctLab;
    
    [ctLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kMargin16);
        make.right.offset(kMargin16);
    }];
    
    
    QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
    qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    qyParm_exchangeButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_exchangeButton addTarget:self action:@selector(sumbit) forControlEvents:UIControlEventTouchUpInside];
    qyParm_exchangeButton.layer.masksToBounds = true;
    qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(20);
    [qyParm_exchangeButton setTitle:@"确认" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.qyParm_exchangeButton = qyParm_exchangeButton;
    [self addSubview:qyParm_exchangeButton];
    
    [qyParm_exchangeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(view.mas_bottom).offset(kScaleWidth(20));
        make.centerX.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
    }];
    
    self.ctView.hidden = true;
}

- (void)sumbit {
    
    if (self.sumBitAciton) {
        self.sumBitAciton();
    }
    
    [self qyFunc_dismissAnimated:true completion:nil];
    
}

- (void)setCoinName:(NSString *)coinName {
    _coinName = coinName;
    
    
    NSMutableAttributedString *maTitleString = [[NSMutableAttributedString alloc] initWithString:kstrForMat(@" ", coinName)];



    
    UIImage *image = kIMAGEMake(kHMD("coin_img"));

    NSTextAttachment *qyParm_attach = [[NSTextAttachment alloc] init];
    qyParm_attach.bounds = CGRectMake(0, 0, kScaleWidth(20), kScaleWidth(20));
    qyParm_attach.image = image;
    NSAttributedString * imageStr = [NSAttributedString attributedStringWithAttachment:qyParm_attach];
    [maTitleString insertAttributedString:imageStr atIndex:0];
    
    _coinLab.attributedText = maTitleString;
    
    
    if (self.h > 0) {
        
        NSString *string = [NSString stringWithFormat:@"%@: %@为100:1\n完成本次购买需兑换",kCoinName,kCoinNameTechnician];
        
        NSString *string2 = [NSString stringWithFormat:@"%d%@",coinName.intValue * 100,kCoinName];
        
        NSMutableAttributedString *newString1 = [[NSMutableAttributedString alloc] initWithString:string];
        newString1.yy_color = kTitleColor999;
        
        NSMutableAttributedString *newString2 = [[NSMutableAttributedString alloc] initWithString:string2];
        newString2.yy_color = kRed2Color;
        [newString1 appendAttributedString:newString2];
        
        newString1.yy_font = kGlobelRegularFont(12);
        newString1.yy_lineSpacing = 5;
        
        self.ctLab.attributedText = newString1;
        
        [self.qyParm_exchangeButton setTitle:@"兑换下单" forState:UIControlStateNormal];
     
        self.ctView.hidden = false;
    }
    
}

- (CGFloat)cornerRadius {
    return kScaleWidth(18);
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(242) + kSafeAreaBottomHeight + self.h);
}

- (PanModalHeight)shortFormHeight {
    return [self longFormHeight];
}

- (BOOL)anchorModalToLongForm {
    return NO;
}
- (BOOL)showDragIndicator {
    return NO;
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self];
    return !CGRectContainsPoint(self.frame, loc);
}

@end
