
#import "QYCLA_AboutUsHeaderView.h"
#import "QYCLA_AboutUsModel.h"
@interface QYCLA_AboutUsHeaderView ()

@property (nonatomic, weak) UIImageView *qyParm_logoImageView;
@property (nonatomic, weak) UILabel *qyParm_versionLabel;
@property (nonatomic, weak) UILabel *qyParm_sloganLabel;
@property (nonatomic, weak) UIImageView *qyParm_qrcodeImageView;
@property (nonatomic, weak) UILabel *qyParm_qrRemarkLabel;

@end

@implementation QYCLA_AboutUsHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    UIImageView *qyParm_logoImageView = [[UIImageView alloc] init];
    qyParm_logoImageView.image = [UIImage imageNamed:kHMD("screen_one_icon")];



    [self addSubview:qyParm_logoImageView];
    self.qyParm_logoImageView = qyParm_logoImageView;
    qyParm_logoImageView.layer.cornerRadius = kScaleWidth(12);
    qyParm_logoImageView.layer.masksToBounds = true;
    UILabel *qyParm_versionLabel = [[UILabel alloc] init];
    qyParm_versionLabel.textColor = kColor(0x000000);
    qyParm_versionLabel.font = kGlobelMediumFont(16);
    qyParm_versionLabel.text = [NSString stringWithFormat:@"V%@", [QYCLA_YZEGlobalTool qyFunc_getAppVersion]];
    qyParm_versionLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_versionLabel];
    self.qyParm_versionLabel = qyParm_versionLabel;
    
    
    UILabel *qyParm_sloganLabel = [[UILabel alloc] init];
    qyParm_sloganLabel.textColor = kTitleColor999;
    qyParm_sloganLabel.font = kGlobelRegularFont(12);
    qyParm_sloganLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_sloganLabel];
    self.qyParm_sloganLabel = qyParm_sloganLabel;
    
    
    UIImageView *qyParm_qrcodeImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_qrcodeImageView];
    self.qyParm_qrcodeImageView = qyParm_qrcodeImageView;
    
    UILabel *qyParm_qrRemarkLabel = [[UILabel alloc] init];
    qyParm_qrRemarkLabel.textColor = kTitleColor999;
    qyParm_qrRemarkLabel.font = kGlobelRegularFont(12);
    qyParm_qrRemarkLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_qrRemarkLabel];
    self.qyParm_qrRemarkLabel = qyParm_qrRemarkLabel;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_AboutUsModel *)model {
    
//    self.qyParm_sloganLabel.text = model.slogan;
    
    if (model.qrcode_image.isNotBlank) {
        
        self.qyParm_qrcodeImageView.hidden = NO;
        self.qyParm_qrRemarkLabel.hidden = NO;
        
        self.qyParm_qrRemarkLabel.text = model.qrcode_remark;
        
        [self.qyParm_qrcodeImageView qyFunc_setImageWithUrl:model.qrcode_image];
        
    } else {
        
        self.qyParm_qrcodeImageView.hidden = YES;
        self.qyParm_qrRemarkLabel.hidden = YES;
        
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat logoImageViewW = kScaleWidth(89);
    CGFloat logoImageViewH = kScaleWidth(89);
    CGFloat logoImageViewX = (self.width - logoImageViewW) * 0.5;
    CGFloat logoImageViewY = kScaleWidth(100);
    self.qyParm_logoImageView.frame = CGRectMake(logoImageViewX, logoImageViewY, logoImageViewW, logoImageViewH);
    
    
    CGFloat versionLabelX = 0;
    CGFloat versionLabelY = self.qyParm_logoImageView.bottom + kScaleWidth(12);
    CGFloat versionLabelW = self.width - versionLabelX * 2;
    CGFloat versionLabelH = kScaleWidth(13);
    self.qyParm_versionLabel.frame = CGRectMake(versionLabelX, versionLabelY, versionLabelW, versionLabelH);
    
    CGFloat sloganLabelX = versionLabelX;
    CGFloat sloganLabelY = self.qyParm_versionLabel.bottom + kScaleWidth(6);
    CGFloat sloganLabelW = versionLabelW;
    CGFloat sloganLabelH = kScaleWidth(15);
    self.qyParm_sloganLabel.frame = CGRectMake(sloganLabelX, sloganLabelY, sloganLabelW, sloganLabelH);
    
    CGFloat qrcodeImageViewW = kScaleWidth(88);
    CGFloat qrcodeImageViewH = kScaleWidth(88);
    CGFloat qrcodeImageViewX = (self.width - qrcodeImageViewW) * 0.5;
    CGFloat qrcodeImageViewY = self.qyParm_sloganLabel.bottom + kScaleWidth(24);
    self.qyParm_qrcodeImageView.frame = CGRectMake(qrcodeImageViewX, qrcodeImageViewY, qrcodeImageViewW, qrcodeImageViewH);
    
    CGFloat qrRemarkLabelX = versionLabelX;
    CGFloat qrRemarkLabelY = self.qyParm_qrcodeImageView.bottom + kScaleWidth(3);
    CGFloat qrRemarkLabelW = versionLabelW;
    CGFloat qrRemarkLabelH = kScaleWidth(14);
    self.qyParm_qrRemarkLabel.frame = CGRectMake(qrRemarkLabelX, qrRemarkLabelY, qrRemarkLabelW, qrRemarkLabelH);
    
}

@end
