
#import "QYCLA_DiscoveryBaseSectionView.h"
#import "QYCLA_CustomButton.h"

@interface QYCLA_DiscoveryBaseSectionView ()
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_moreButton;

@property (nonatomic,  assign) BOOL qyParm_isNew;
@end

@implementation QYCLA_DiscoveryBaseSectionView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelMediumFont(14);
    titleLabel.textColor = kTitleColor222;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    
    QYCLA_CustomButton *qyParm_moreButton = [QYCLA_CustomButton buttonWithType:UIButtonTypeCustom];
    [qyParm_moreButton setTitle:@"查看全部 " forState:UIControlStateNormal];
    [qyParm_moreButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("discovery_more_gray2")] forState:UIControlStateNormal];

    qyParm_moreButton.qyParm_customType = YZECustomTypeTitleLeftImageRightCenter;
    

    [qyParm_moreButton addTarget:self action:@selector(qyFunc_more) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_moreButton.titleLabel setFont:kGlobelRegularFont(12)];
    [qyParm_moreButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [self addSubview:qyParm_moreButton];
    self.qyParm_moreButton = qyParm_moreButton;
    self.qyParm_moreButton.hidden = true;
}

- (void)setQyParm_moreHandler:(void (^)(void))qyParm_moreHandler{
    _qyParm_moreHandler = qyParm_moreHandler;
    self.qyParm_moreButton.hidden = false;
}

- (void)setQyParm_New_moreHandler:(void (^)(void))qyParm_New_moreHandler {
    _qyParm_New_moreHandler = qyParm_New_moreHandler;
    
    self.qyParm_moreButton.hidden = false;
    [self.qyParm_moreButton setImage:nil forState:UIControlStateNormal];
    
    self.titleLabel.mj_x = kMargin15;
    self.qyParm_isNew = true;
}

- (void)qyFunc_more {
    
    if (self.qyParm_moreHandler) {
        self.qyParm_moreHandler();
    }
    
    if (self.qyParm_New_moreHandler) {
        self.qyParm_New_moreHandler();
    }
    
}

- (void)qyFunc_setIcon:(NSString *)icon {
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:icon];
}
- (void)qyFunc_dSetimg:(NSString *)icon{
    self.iconImageView.image = kIMAGEMake(icon);
}

- (void)qyFunc_setTitle:(NSString *)title {
    self.titleLabel.text = title;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat iconImageViewW = kScaleWidth(30);
    CGFloat iconImageViewH = kScaleWidth(30);
    CGFloat iconImageViewX = kScaleWidth(15);
    CGFloat iconImageViewY = (self.height - iconImageViewH) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    CGFloat titleLabelX = self.qyParm_isNew ? kMargin15 : self.iconImageView.right + kScaleWidth(5);
    CGFloat titleLabelY = iconImageViewY;
    CGFloat titleLabelW = self.width - titleLabelX;
    CGFloat titleLabelH = iconImageViewH;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat moreButtonW = kScaleWidth(80);
    CGFloat moreButtonX = self.width - moreButtonW;
    CGFloat moreButtonY = 0;
    CGFloat moreButtonH = self.height - moreButtonY * 2;
    self.qyParm_moreButton.frame = CGRectMake(moreButtonX, moreButtonY, moreButtonW, moreButtonH);
}

@end
