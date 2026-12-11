
#import "QYCLA_OpenPushNotificationView.h"
#import "QYCLA_GradientButton.h"
@interface QYCLA_OpenPushNotificationView ()

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_subtitleLabel;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_openButton;

@end

@implementation QYCLA_OpenPushNotificationView

+ (instancetype)qyFunc_notificationView {
    
    if ([QYCLA_YZEGlobalTool qyFunc_isUserNotificationEnable] == YES) {
        return nil;
    }
    
    
    QYCLA_OpenPushNotificationView *view = [[QYCLA_OpenPushNotificationView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
    return view;
    
}


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setFrame];
        
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
   
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
 
    
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("open_push_notification")];

    [containerView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"开启消息通知";
    titleLabel.font = kGlobelMediumFont(17);
    titleLabel.textColor = kTitleColor222;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_subtitleLabel = [[UILabel alloc] init];
    qyParm_subtitleLabel.text = @"评论私信及时接收，精彩活动随时获取";
    qyParm_subtitleLabel.font = kGlobelMediumFont(12);
    qyParm_subtitleLabel.textColor = kTitleColor666;
    [containerView addSubview:qyParm_subtitleLabel];
    self.qyParm_subtitleLabel = qyParm_subtitleLabel;
    
    
    QYCLA_GradientButton *qyParm_openButton = [[QYCLA_GradientButton alloc] init];
    qyParm_openButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_openButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_openButton setTitle:@"现在开启" forState:UIControlStateNormal];
    [qyParm_openButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_openButton.titleLabel.font = kGlobelMediumFont(14);
    [qyParm_openButton addTarget:self action:@selector(qyFunc_open) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_openButton];
    self.qyParm_openButton = qyParm_openButton;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
}

- (void)qyFunc_open {
    [self qyFunc_hideView];
    [QYCLA_YZEGlobalTool qyFunc_goToAppSystemSetting];
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = [UIColor clearColor];
        self.containerView.transform = CGAffineTransformMakeScale(0.01, 0.01);
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)qyFunc_showView {
    
    [[UIApplication sharedApplication].keyWindow addSubview:self];
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.transform = CGAffineTransformMakeScale(0.01, 0.01);
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        self.containerView.transform = CGAffineTransformMakeScale(1.0, 1.0);
    }];
    
}


- (void)qyFunc_setFrame {
    
    CGFloat containerViewW = kScaleWidth(280);
    
    CGFloat iconImageViewW = kScaleWidth(125);
    CGFloat iconImageViewH = kScaleWidth(95);
    CGFloat iconImageViewX = (containerViewW - iconImageViewW) * 0.5;
    CGFloat iconImageViewY = kScaleWidth(29);
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
 
    CGFloat labelMaxW = containerViewW - kScaleWidth(15) * 2;
    
    CGSize qyParm_titleSize = [self.titleLabel.text qyFunc_sizeWithFont:self.titleLabel.font maxW:labelMaxW];
    
    CGFloat titleLabelW = qyParm_titleSize.width;
    CGFloat titleLabelH = qyParm_titleSize.height;
    CGFloat titleLabelX = (containerViewW - titleLabelW) * 0.5;
    CGFloat titleLabelY = self.iconImageView.bottom + kScaleWidth(28);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGSize subtitleSize = [self.qyParm_subtitleLabel.text qyFunc_sizeWithFont:self.qyParm_subtitleLabel.font maxW:labelMaxW];
    
    
    CGFloat subtitleLabelW = subtitleSize.width;
    CGFloat subtitleLabelH = subtitleSize.height;
    CGFloat subtitleLabelX = (containerViewW - subtitleLabelW) * 0.5;
    CGFloat subtitleLabelY = self.titleLabel.bottom + kScaleWidth(11);
    self.qyParm_subtitleLabel.frame = CGRectMake(subtitleLabelX, subtitleLabelY, subtitleLabelW, subtitleLabelH);
    
    
    CGFloat openButtonW = kScaleWidth(150);
    CGFloat openButtonH = kScaleWidth(35);
    CGFloat openButtonX = (containerViewW - openButtonW) * 0.5;
    CGFloat openButtonY = self.qyParm_subtitleLabel.bottom + kScaleWidth(27);
    self.qyParm_openButton.frame = CGRectMake(openButtonX, openButtonY, openButtonW, openButtonH);
    [self.qyParm_openButton qyFunc_cornerAllCornersWithCornerRadius:openButtonH * 0.5];
    
    CGFloat closeButtonW = kScaleWidth(36);
    CGFloat closeButtonH = kScaleWidth(36);
    CGFloat closeButtonY = kScaleWidth(3.5);
    CGFloat closeButtonX = containerViewW - closeButtonW - kScaleWidth(3.5);
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    
    CGFloat containerViewH = self.qyParm_openButton.bottom + kScaleWidth(22);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
}

@end
