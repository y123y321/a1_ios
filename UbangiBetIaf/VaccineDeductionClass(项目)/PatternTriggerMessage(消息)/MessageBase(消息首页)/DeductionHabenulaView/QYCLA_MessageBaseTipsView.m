
#import "QYCLA_MessageBaseTipsView.h"
#import "QYCLA_GradientButton.h"
@interface QYCLA_MessageBaseTipsView ()
@property (nonatomic, weak) UIButton *qyParm_containerButton;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, weak) UILabel *qyParm_openLabel;

@property (nonatomic, weak) UIButton *qyParm_dismissBtn;

@end

@implementation QYCLA_MessageBaseTipsView

- (instancetype)init {
    
    if (self = [super init]) {
        
        CGFloat selfW = kWidth;
        CGFloat selfX = (kWidth - selfW) * 0.5;
        CGFloat selfY = 0;
        CGFloat selfH = kScaleWidth(60);
        self.frame = CGRectMake(selfX, selfY, selfW, selfH);
        
        self.top = - self.height;
        
        [self qyFunc_setUpView];
        
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    self.backgroundColor = [UIColor clearColor];//kRGBColor(0xffffff);
    
    
    UIButton *qyParm_containerButton = [[UIButton alloc] init];
    [qyParm_containerButton setBackgroundColor:kRGBColor(0xF1F4FF,1)];
    [self addSubview:qyParm_containerButton];
    self.qyParm_containerButton = qyParm_containerButton;
    
    [qyParm_containerButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.offset(kScaleWidth(9));
        make.width.offset(kWidth-kScaleWidth(32));
        make.height.offset(kScaleWidth(40));
    }];
    
    UIImageView *qyParm_icon = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"setting_tz_icon"]];
    [qyParm_containerButton addSubview:qyParm_icon];
    [qyParm_icon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_containerButton);
        make.left.offset(kScaleWidth(5));
        make.width.height.mas_equalTo(kScaleWidth(30));
    }];
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.text = @"打开通知，不错过任何小伙伴的消息~";
    qyParm_tipsLabel.textColor = kColor(0x145CFF);
    qyParm_tipsLabel.font = kGlobelRegularFont(12);
    [qyParm_containerButton addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    [qyParm_tipsLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_containerButton);
        make.left.equalTo(qyParm_icon.mas_right).offset(kScaleWidth(5));
    }];
    
    
    UIButton *disBtn = [[UIButton alloc] init];
    [disBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("setting_tz_close")] forState:(UIControlStateNormal)];

    [disBtn addTarget:self action:@selector(backAction) forControlEvents:(UIControlEventTouchUpInside)];
    [qyParm_containerButton addSubview:disBtn];
    self.qyParm_dismissBtn = disBtn;
    
    [disBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_containerButton);
        make.right.offset(-kScaleWidth(5));
        make.width.height.mas_equalTo(kScaleWidth(22));
    }];
    
    
    UILabel *qyParm_openLabel = [[UILabel alloc] init];
    qyParm_openLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_openLabel.text = @"开启";
    qyParm_openLabel.textColor = kColor(0x000000);
    qyParm_openLabel.backgroundColor = kColor(0xFFCB3E);
    qyParm_openLabel.font = kGlobelRegularFont(13);
    qyParm_openLabel.userInteractionEnabled = YES;
    kWeakObj(self);
    [qyParm_openLabel addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_open];
    }]];
    [qyParm_containerButton addSubview:qyParm_openLabel];
    self.qyParm_openLabel = qyParm_openLabel;
    
    [qyParm_openLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_containerButton);
        make.right.equalTo(self.qyParm_dismissBtn.mas_left).offset(-kScaleWidth(8));
        make.width.mas_equalTo(kScaleWidth(46));
        make.height.mas_equalTo(kScaleWidth(24));
    }];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_containerButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
        [self.qyParm_openLabel qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    });
}

- (void)qyFunc_showView {
    [UIView animateWithDuration:0.3 animations:^{
        self.top = 0;
        self.alpha = 1;
    }];
}


- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.5 animations:^{
        self.top = -kNavigationBarHeight;
        self.alpha = 0;
    }];
    
}

- (void)qyFunc_open {
    
    [QYCLA_YZEGlobalTool qyFunc_goToAppSystemSetting];
}

- (void)backAction {
    if (_qyParm_dissBack) {
        _qyParm_dissBack();
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    

}

@end

