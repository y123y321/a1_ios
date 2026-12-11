
#import "QYCLA_UpdateView.h"
#import "QYCLA_GradientButton.h"
#import "AppDelegate.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_UpdateView ()
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIView *contentView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_versionLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UIImageView *bottomImageView;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_updateButton;
@end

@implementation QYCLA_UpdateView

+ (instancetype)qyFunc_updateView {
    
    //默认小于168
    if (!YZEVERSION) {
        return nil;
    }
    
    if (YZEISEXAMIN) {
        return nil;
    }
    return [[QYCLA_UpdateView alloc] initWithFrame:[UIScreen mainScreen].bounds];
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_ConfigModel *config = [QYCLA_UserDefaults qyFunc_getConfigModel];
    YZEConfigUpdateModel *version = config.version;
    
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIView *contentView = [[UIView alloc] init];
    contentView.backgroundColor = kColor(0xffffff);
    [containerView addSubview:contentView];
    self.contentView = contentView;
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"发现新版本";
    titleLabel.font = kGlobelMediumFont(17);
    titleLabel.textColor = kTitleColor222;
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:@"white_close"] forState:UIControlStateNormal];


    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    qyParm_closeButton.hidden = [version.app_version_is_force isEqualToString:@"Y"];




    self.qyParm_closeButton = qyParm_closeButton;
    
    UILabel *qyParm_versionLabel = [[UILabel alloc] init];
    qyParm_versionLabel.text = version.app_version_name;
    qyParm_versionLabel.font = kGlobelRegularFont(10);
    qyParm_versionLabel.textColor = kThemeColor;
    qyParm_versionLabel.backgroundColor = [UIColor whiteColor];
    qyParm_versionLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_versionLabel = qyParm_versionLabel;
    
    UITextView *detailLabel = [[UITextView alloc] init];
    detailLabel.text = version.app_version_content;
    detailLabel.font = kGlobelRegularFont(14);
    detailLabel.textColor = kTitleColor999;
    detailLabel.editable = false;
    detailLabel.selectable = false;
    [contentView addSubview:detailLabel];
    
    UIImageView *bottomImageView = [[UIImageView alloc] init];
    bottomImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("update_bottom")];

    [containerView addSubview:bottomImageView];
    self.bottomImageView = bottomImageView;
    
    
    UIImageView *img1 = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("update_view_icon1")]];

    [containerView addSubview:img1];
    UIImageView *img2 = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("update_view_icon2")]];

    [containerView addSubview:img2];

    [containerView addSubview:qyParm_closeButton];
    [containerView addSubview:qyParm_versionLabel];

    
    QYCLA_GradientButton *qyParm_updateButton = [[QYCLA_GradientButton alloc] init];
    qyParm_updateButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_updateButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_updateButton setTitle:@"立即更新" forState:UIControlStateNormal];
    [qyParm_updateButton setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    qyParm_updateButton.titleLabel.font = kGlobelMediumFont(14);
    [qyParm_updateButton addTarget:self action:@selector(qyFunc_update) forControlEvents:UIControlEventTouchUpInside];
    [contentView addSubview:qyParm_updateButton];
    self.qyParm_updateButton = qyParm_updateButton;
    
    
    
    

    [containerView whc_AutoSize:0 top:0 right:0 bottom:0];

    contentView.whc_Size( kScaleWidth(296), kScaleWidth(404)).whc_CenterX(0).whc_CenterY(0);
    bottomImageView.whc_Size(kScaleWidth(296), kScaleWidth(208)).whc_CenterX(0).whc_TopSpaceEqualViewOffset(contentView, -kScaleWidth(25));
    img1.whc_TopSpaceEqualViewOffset(bottomImageView,kScaleWidth(60)).whc_LeftSpaceEqualViewOffset(bottomImageView,kScaleWidth(27));
    img2.whc_TopSpaceToView(3, img1).whc_LeftSpaceEqualView(img1);

    
    CGFloat versionLabelW = [self.qyParm_versionLabel.text qyFunc_sizeWithFont:self.qyParm_versionLabel.font].width + kScaleWidth(12);

    qyParm_versionLabel.whc_LeftSpaceToView(6, img1).whc_BottomSpaceEqualView(img1).whc_Height(kMargin16).whc_Width(versionLabelW);
    
    CGFloat closeButtonW = kScaleWidth(22);

    qyParm_closeButton.whc_Size(closeButtonW, closeButtonW).whc_RightSpaceEqualViewOffset(bottomImageView, kMargin15).whc_TopSpaceEqualViewOffset(bottomImageView, kMargin15 + kScaleWidth(18));

    
    
    CGFloat updateButtonW = kScaleWidth(225);
    CGFloat updateButtonH = kScaleWidth(40);
    qyParm_updateButton.whc_BottomSpace(kMargin16).whc_CenterX(0).whc_Size(updateButtonW, updateButtonH);
    
    detailLabel.whc_TopSpaceToView(-3, bottomImageView).whc_CenterX(0).whc_Width(kScaleWidth(230)).whc_BottomSpaceToView(-5, qyParm_updateButton);


    kCornerViewBorderRadius(qyParm_versionLabel, kScaleWidth(8), 0, [UIColor whiteColor]);

}

- (void)qyFunc_update {
    
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:[QYCLA_UserDefaults qyFunc_getConfigModel].version.app_version_download_url]];
}

- (void)qyFunc_showView {
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    [delegate.window addSubview:self];
    
    self.containerView.alpha = 0;
    self.backgroundColor = [UIColor clearColor];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 1;
        self.backgroundColor = kRGBColor(0x000000, 0.3);
    }];
}

- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 0;
        self.backgroundColor = [UIColor clearColor];
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    [self.contentView qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft | UIRectCornerBottomRight cornerRadius:kScaleWidth(8)];

    [self.qyParm_updateButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_updateButton.height * 0.5];

}

@end
