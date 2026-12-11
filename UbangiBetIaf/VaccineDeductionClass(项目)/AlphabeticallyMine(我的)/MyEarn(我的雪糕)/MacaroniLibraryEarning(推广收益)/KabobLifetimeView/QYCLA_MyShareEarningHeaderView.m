
#import "QYCLA_MyShareEarningHeaderView.h"
#import "QYCLA_GradientView.h"
@interface QYCLA_MyShareEarningHeaderView ()
@property (nonatomic, weak) QYCLA_GradientView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_earningLabel;
@property (nonatomic, weak) UIButton *qyParm_withdrawButton;
@property (nonatomic, weak) UIButton *qyParm_exchangeButton;
@end

@implementation QYCLA_MyShareEarningHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
        
        [self qyFunc_updateShareEarning];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_GradientView *containerView = [[QYCLA_GradientView alloc] init];
    containerView.qyParm_gradientType = YZEGradientTypeLeftToRight;
    containerView.qyParm_gradientColorArrays = @[kColor(0xFEB3FE), kColor(0xFAD0C4)];
    [self addSubview:containerView];
    self.containerView = containerView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kColor(0xFFFFFF);
    titleLabel.font = kGlobelMediumFont(13);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *qyParm_earningLabel = [[UILabel alloc] init];
    qyParm_earningLabel.textColor = kColor(0xFFFFFF);
    qyParm_earningLabel.font = kGlobelMediumFont(30);
    qyParm_earningLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:qyParm_earningLabel];
    self.qyParm_earningLabel = qyParm_earningLabel;
    
    if (!YZEISEXAMIN) {
        return;
        UIButton *qyParm_withdrawButton = [[UIButton alloc] init];
        qyParm_withdrawButton.backgroundColor = kColor(0xffffff);
        [qyParm_withdrawButton setTitle:@"立即提现" forState:UIControlStateNormal];
        [qyParm_withdrawButton setTitleColor:kColor(0xFF9FE5) forState:UIControlStateNormal];
        qyParm_withdrawButton.titleLabel.font = kGlobelRegularFont(12);
        [qyParm_withdrawButton addTarget:self action:@selector(qyFunc_withdraw) forControlEvents:UIControlEventTouchUpInside];
        [containerView addSubview:qyParm_withdrawButton];
            self.qyParm_withdrawButton = qyParm_withdrawButton;
        
    }
    
    
    UIButton *qyParm_exchangeButton = [[UIButton alloc] init];
    qyParm_exchangeButton.backgroundColor = kColor(0xffffff);
    [qyParm_exchangeButton setTitle:[NSString stringWithFormat:@"%@兑换", kCoinName] forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:kColor(0xFF9FE5) forState:UIControlStateNormal];
    qyParm_exchangeButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_exchangeButton addTarget:self action:@selector(qyFunc_exchange) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_exchangeButton];
    self.qyParm_exchangeButton = qyParm_exchangeButton;
    
}

- (void)qyFunc_updateShareEarning {
    
    NSShadow *shadow = [[NSShadow alloc] init];
    shadow.shadowBlurRadius = 1.0;
    shadow.shadowOffset = CGSizeMake(0, 1);
    shadow.shadowColor = kRGBColor(0xF185DC, 0.5);
    
    
    self.titleLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSShadowAttributeName : shadow} text:[NSString stringWithFormat:@"总（%@）", kDotName]];
    
    
    self.qyParm_earningLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSShadowAttributeName : shadow} text:[NSString stringWithFormat:@"%@", [QYCLA_UserDefaults qyFunc_getUserModel].user_cash]];
    
}


- (void)qyFunc_withdraw {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToWithdrawWithHeaderView:)]) {
        [self.delegate qyFunc_didTouchToWithdrawWithHeaderView:self];
    }
    
    
}

- (void)qyFunc_exchange {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToExchangeWithHeaderView:)]) {
        [self.delegate qyFunc_didTouchToExchangeWithHeaderView:self];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containerViewX = kMargin16;
    CGFloat containerViewY = kMargin15;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = self.height - containerViewY * 2;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(9)];
    
    
    CGFloat exchangeButtonH = kScaleWidth(25);
    CGFloat exchangeButtonW = kScaleWidth(80);
    CGFloat exchangeButtonX = (containerViewW - exchangeButtonW) * 0.5;
    CGFloat exchangeButtonY = containerViewH - exchangeButtonH - kScaleWidth(25);
    
    
    if (!YZEISEXAMIN) {
    
        exchangeButtonX = kScaleWidth(60);
        
        
        CGFloat withdrawButtonH = kScaleWidth(25);
        CGFloat withdrawButtonW = kScaleWidth(80);
        CGFloat withdrawButtonX = containerViewW - withdrawButtonW - exchangeButtonX;
        CGFloat withdrawButtonY = containerViewH - withdrawButtonH - kScaleWidth(25);
        self.qyParm_withdrawButton.frame = CGRectMake(withdrawButtonX, withdrawButtonY, withdrawButtonW, withdrawButtonH);
        [self.qyParm_withdrawButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_withdrawButton.height * 0.5];
    }
    
    self.qyParm_exchangeButton.frame = CGRectMake(exchangeButtonX, exchangeButtonY, exchangeButtonW, exchangeButtonH);
    [self.qyParm_exchangeButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_exchangeButton.height * 0.5];
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(24);
    CGFloat titleLabelW = containerViewW - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(15);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat earningLabelX = titleLabelX;
    CGFloat earningLabelY = self.titleLabel.bottom + kScaleWidth(11);
    CGFloat earningLabelW = titleLabelW;
    CGFloat earningLabelH = kScaleWidth(27);
    self.qyParm_earningLabel.frame = CGRectMake(earningLabelX, earningLabelY, earningLabelW, earningLabelH);
    
}

@end
