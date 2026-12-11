
#import "QYCLA_RedPacketRewardView.h"

@implementation YZERedPacketRewardModel



@end

@interface QYCLA_RedPacketRewardView ()
@property (nonatomic, weak) UIView *qyParm_container;
@property (nonatomic, weak) UIImageView *qyParm_backImageView;
@property (nonatomic, weak) UIImageView *qyParm_rewardImageView;
@property (nonatomic, weak) UILabel *qyParm_rewardTitleLabel;
@property (nonatomic, weak) UIButton *qyParm_checkDetailButton;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, strong) YZERedPacketRewardModel *qyParm_rewardModel;
@end

@implementation QYCLA_RedPacketRewardView

- (instancetype)initWithFrame:(CGRect)frame qyParm_rewardModel:(YZERedPacketRewardModel *)qyParm_rewardModel {
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_rewardModel = qyParm_rewardModel;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    
    
    UIView *qyParm_container = [[UIView alloc] init];
    qyParm_container.backgroundColor = [UIColor clearColor];
    [self addSubview:qyParm_container];
    self.qyParm_container = qyParm_container;
    
    UIImageView *qyParm_backImageView = [[UIImageView alloc] init];
    [qyParm_container addSubview:qyParm_backImageView];
    self.qyParm_backImageView = qyParm_backImageView;
    
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_reward_close")] forState:UIControlStateNormal];

    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_reward_close")] forState:UIControlStateHighlighted];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_container addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    CGFloat containerX = 0;
    CGFloat containerW = self.width - containerX * 2;
    CGFloat containerH = 0;
    
    if (self.qyParm_rewardModel.qyParm_haveNothing == YES) {
        
        qyParm_backImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_reward_null")];

        
        CGFloat backImageViewH = kScaleWidth(380);
        CGFloat closeButtonH = kScaleWidth(35);
        CGFloat margin = kScaleWidth(22);
        
        containerH = (backImageViewH + closeButtonH + margin);
        
        CGFloat backImageViewW = kScaleWidth(270);
        CGFloat backImageViewX = (containerW - backImageViewW) * 0.5;
        CGFloat backImageViewY = 0;
        self.qyParm_backImageView.frame = CGRectMake(backImageViewX, backImageViewY, backImageViewW, backImageViewH);
        
        CGFloat closeButtonW = kScaleWidth(35);
        CGFloat closeButtonX = (containerW - closeButtonW) * 0.5;
        CGFloat closeButtonY = self.qyParm_backImageView.bottom + margin;
        self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
        
    } else {
        
        qyParm_backImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_reward")];

        
        CGFloat backImageViewH = kScaleWidth(438);
        CGFloat closeButtonH = kScaleWidth(35);
        CGFloat margin = kScaleWidth(6);
        
        containerH = (backImageViewH + closeButtonH + margin);
        
        CGFloat backImageViewW = kScaleWidth(341);
        CGFloat backImageViewX = (containerW - backImageViewW) * 0.5;
        CGFloat backImageViewY = 0;
        self.qyParm_backImageView.frame = CGRectMake(backImageViewX, backImageViewY, backImageViewW, backImageViewH);
        
        CGFloat closeButtonW = kScaleWidth(35);
        CGFloat closeButtonX = (containerW - closeButtonW) * 0.5;
        CGFloat closeButtonY = self.qyParm_backImageView.bottom + margin;
        self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
        
        CGFloat rewardImageViewW = kScaleWidth(110);
        CGFloat rewardImageViewH = kScaleWidth(100);
        CGFloat rewardImageViewX = (containerW - rewardImageViewW) * 0.5;
        CGFloat rewardImageViewY = kScaleWidth(116);
        CGRect rewardImageViewF = CGRectMake(rewardImageViewX, rewardImageViewY, rewardImageViewW, rewardImageViewH);
        
        UIImageView *qyParm_rewardImageView = [[UIImageView alloc] init];
        qyParm_rewardImageView.frame = rewardImageViewF;
        qyParm_rewardImageView.contentMode = UIViewContentModeScaleAspectFit;
        [qyParm_container addSubview:qyParm_rewardImageView];
        self.qyParm_rewardImageView = qyParm_rewardImageView;
        
        [qyParm_rewardImageView qyFunc_setImageWithUrl:self.qyParm_rewardModel.icon];
        
        
        CGFloat rewardTitleLabelX = 0;
        CGFloat rewardTitleLabelY = qyParm_rewardImageView.bottom + kScaleWidth(27);
        CGFloat rewardTitleLabelW = containerW - rewardTitleLabelX * 2;
        CGFloat rewardTitleLabelH = kScaleWidth(17);
        CGRect rewardTitleLabelF = CGRectMake(rewardTitleLabelX, rewardTitleLabelY, rewardTitleLabelW, rewardTitleLabelH);
        
        UILabel *qyParm_rewardTitleLabel = [[UILabel alloc] init];
        qyParm_rewardTitleLabel.frame = rewardTitleLabelF;
        qyParm_rewardTitleLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_rewardTitleLabel.font = kGlobelRegularFont(14);
        qyParm_rewardTitleLabel.textColor = kTitleColor666;
        qyParm_rewardTitleLabel.text = self.qyParm_rewardModel.name;
        [qyParm_container addSubview:qyParm_rewardTitleLabel];
        self.qyParm_rewardTitleLabel = qyParm_rewardTitleLabel;
        
        
        CGFloat checkDetailButtonW = kScaleWidth(180);
        CGFloat checkDetailButtonH = kScaleWidth(60);
        CGFloat checkDetailButtonX = (containerW - checkDetailButtonW) * 0.5;
        CGFloat checkDetailButtonY = backImageViewH - checkDetailButtonH - kScaleWidth(35);
        CGRect checkDetailButtonF = CGRectMake(checkDetailButtonX, checkDetailButtonY, checkDetailButtonW, checkDetailButtonH);
        
        UIButton *qyParm_checkDetailButton = [[UIButton alloc] init];
        qyParm_checkDetailButton.frame = checkDetailButtonF;
        [qyParm_checkDetailButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_reward_check")] forState:UIControlStateNormal];

        [qyParm_checkDetailButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_packet_reward_check")] forState:UIControlStateHighlighted];

        [qyParm_checkDetailButton addTarget:self action:@selector(qyFunc_checkDetail) forControlEvents:UIControlEventTouchUpInside];
        [qyParm_container addSubview:qyParm_checkDetailButton];
        self.qyParm_checkDetailButton = qyParm_checkDetailButton;
        
    }
    
    CGFloat containerY = (self.height - containerH) * 0.5;
    
    self.qyParm_container.frame = CGRectMake(containerX, containerY, containerW, containerH);
    
}

- (void)qyFunc_checkDetail {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = self.qyParm_rewardModel.category;

    [QYCLA_MGJRouter openURL:qyParm_MCORedPacketRewardCheckDetailRouter withUserInfo:parameters completion:^(id result) {
    }];
    [self qyFunc_hideView];
}


- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    self.qyParm_container.alpha = 0;
    
    [UIView animateWithDuration:0.25 animations:^{
        
        self.qyParm_container.alpha = 1;
        self.backgroundColor = kRGBColor(0x000000, 0.66);
    }];
    
}


- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.25 animations:^{
        
        self.backgroundColor = [UIColor clearColor];
        self.qyParm_container.alpha = 0;
        
    } completion:^(BOOL finished) {
        
        [self removeFromSuperview];
    }];
}
@end
