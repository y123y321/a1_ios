
#import "QYCLA_XZOrderPopView.h"

static NSInteger h = 279;

@interface QYCLA_XZOrderPopView ()

@property (nonatomic, strong) UILabel *titleLabel;

@property (nonatomic, strong) UILabel *qyParm_bossTipLabel;

@property (nonatomic, strong) UIImageView *qyParm_bossImg;

@property (nonatomic, strong) UIImageView *qyParm_userImgView;

@property (nonatomic, strong) UIButton *qyParm_sumbitBtn;

@end

@implementation QYCLA_XZOrderPopView

- (instancetype)init {
    if (self == [super init]) {
        self.frame = CGRectMake(0, 0, kWidth, kScaleWidth(h));
        
        
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.backgroundColor = [UIColor whiteColor];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"上麦点单";
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIImageView *qyParm_bossImg = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("bossimg")]];

    [self addSubview:qyParm_bossImg];
    self.qyParm_bossImg = qyParm_bossImg;
    
    self.qyParm_userImgView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_userImgView];
    
    self.qyParm_bossTipLabel = [[UILabel alloc] init];
    self.qyParm_bossTipLabel.backgroundColor = kColor(0xF7B500);
    self.qyParm_bossTipLabel.text = @"老板";
    self.qyParm_bossTipLabel.textColor = [UIColor whiteColor];
    self.qyParm_bossTipLabel.font = kGlobelRegularFont(10);
    self.qyParm_bossTipLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:self.qyParm_bossTipLabel];
    
    
    UIButton *qyParm_sumbitBtn = [[UIButton alloc] init];
    [qyParm_sumbitBtn addTarget:self action:@selector(Applyingwheat) forControlEvents:(UIControlEventTouchUpInside)];
    [qyParm_sumbitBtn setTitle:@"申请上麦" forState:(UIControlStateNormal)];
    [qyParm_sumbitBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    [qyParm_sumbitBtn setBackgroundColor:kThemeColor];
    qyParm_sumbitBtn.titleLabel.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_sumbitBtn];
    self.qyParm_sumbitBtn = qyParm_sumbitBtn;
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.offset(kScaleWidth(20));
    }];
    
    [qyParm_bossImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(titleLabel.mas_bottom).offset(kScaleWidth(19));
    }];
    
    CGFloat hostTipLabelH = kScaleWidth(14);
    CGFloat hostTipLabelW = kScaleWidth(34);
    
    [self.qyParm_bossTipLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(hostTipLabelW, hostTipLabelH));
        make.bottom.equalTo(qyParm_bossImg.mas_bottom).offset(-hostTipLabelH/2);
        make.centerX.equalTo(qyParm_bossImg);
    }];
    
    [qyParm_sumbitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(164), kScaleWidth(34)));
        make.bottom.offset(-kScaleWidth(18));
    }];
    
    CGSize userSize = CGSizeMake(kScaleWidth(64), kScaleWidth(64));
    
    [self.qyParm_userImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.qyParm_bossImg).offset(kScaleWidth(-10));
        make.centerX.equalTo(self.qyParm_bossImg);
        make.size.mas_equalTo(userSize);
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [qyParm_sumbitBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(34)/2];
        [self.qyParm_bossTipLabel qyFunc_cornerAllCornersWithCornerRadius:hostTipLabelH/2];
        [self.qyParm_userImgView qyFunc_cornerAllCornersWithCornerRadius:userSize.height/2];
    });
}

- (void)setViewType:(XZOrderPopViewType)viewType {
    _viewType = viewType;
    if (viewType == XZOrderPopViewTypeTrial) {
        self.titleLabel.text = @"上麦试音";
        self.qyParm_bossImg.hidden = YES;
        self.qyParm_userImgView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("img_default")];

        self.qyParm_bossTipLabel.hidden = YES;
        [self.qyParm_sumbitBtn setTitle:@"上麦申请" forState:(UIControlStateNormal)];
    } else if (viewType == XZOrderPopViewTypeTrialCancel) {
        self.titleLabel.text = @"确定下麦";
        [self.qyParm_userImgView qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
        [self.qyParm_sumbitBtn setTitle:@"确定下麦" forState:(UIControlStateNormal)];
    } else if (viewType == XZOrderPopViewTypeBossCancel) {
        self.titleLabel.text = @"确定下麦";
        self.qyParm_bossImg.hidden = NO;
        self.qyParm_bossTipLabel.hidden = NO;
        [self.qyParm_userImgView qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
        [self.qyParm_sumbitBtn setTitle:@"确定下麦" forState:(UIControlStateNormal)];
    }
}

- (void)Applyingwheat {
    
    if (_qyParm_callBackTrial) {
        _qyParm_callBackTrial(self.viewType);
    }
    
}


- (PanModalHeight)shortFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(h));
}

- (BOOL)shouldRoundTopCorners {
    return YES;
}
- (CGFloat)topOffset {
    return kHeight - kScaleWidth(h);
}

@end
