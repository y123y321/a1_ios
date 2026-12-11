
#import "QYCLA_DecorationBaseCell.h"

@interface QYCLA_DecorationBaseCell ()




@end

@implementation QYCLA_DecorationBaseCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}
- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_cardImageView = [[UIImageView alloc] init];
    qyParm_cardImageView.image = [kHMD("decoration_base_card_normal_deselect") qyFunc_defaultCapInsetsResizableImage];

    [self.contentView addSubview:qyParm_cardImageView];
    self.qyParm_cardImageView = qyParm_cardImageView;
    
    UIView *containerView = [[UIView alloc] init];
    containerView.layer.cornerRadius = kScaleWidth(5);
    containerView.layer.masksToBounds = YES;
    containerView.layer.borderColor = kThemeColor.CGColor;
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.backgroundColor = kColor(0xf4f5fa);
    iconImageView.contentMode = UIViewContentModeScaleAspectFit;
    [containerView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UIImageView *qyParm_playImageView = [[UIImageView alloc] init];
    qyParm_playImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("decoration_base_play")];

    [containerView addSubview:qyParm_playImageView];
    self.qyParm_playImageView = qyParm_playImageView;
    
    QYCLA_GradientLabel *qyParm_timeLabel = [[QYCLA_GradientLabel alloc] init];
    qyParm_timeLabel.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_timeLabel.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    qyParm_timeLabel.textColor = kColor(0xFFFFFF);
    qyParm_timeLabel.font = kGlobelRegularFont(10);
    qyParm_timeLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.textColor = kTitleColor222;
    qyParm_nameLabel.font = kGlobelRegularFont(13);
    qyParm_nameLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
 
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_DecorationBaseModel *)model {
    
    if (model.isSelect == YES) {
        self.containerView.layer.borderWidth = 1.5;
    } else {
        self.containerView.layer.borderWidth = 0;
    }
    
    [self.iconImageView qyFunc_setImageWithUrl:model.ornament_static_img];
    
    if ([model.ornament_effective_day integerValue] < 0) {
        self.qyParm_timeLabel.text = @"永久";
    } else {
        self.qyParm_timeLabel.text = [NSString stringWithFormat:@"%@天", model.ornament_effective_day];
    }
   
    
    
    self.qyParm_nameLabel.text = model.ornament_name;
    
  
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_cardImageView.frame = self.bounds;
    
    CGFloat containerViewX = kScaleWidth(2);
    CGFloat containerViewY = kScaleWidth(2);
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = self.height - containerViewY * 2;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    CGFloat iconImageViewX = 0;
    CGFloat iconImageViewY = 0;
    CGFloat iconImageViewW = containerViewW - iconImageViewX * 2;
    CGFloat iconImageViewH = containerViewW;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    CGFloat playImageViewW = kScaleWidth(16.5);
    CGFloat playImageViewH = kScaleWidth(16.5);
    CGFloat playImageViewX = containerViewW - playImageViewW - kScaleWidth(6);
    CGFloat playImageViewY = kScaleWidth(6);
    self.qyParm_playImageView.frame = CGRectMake(playImageViewX, playImageViewY, playImageViewW, playImageViewH);
    
    CGFloat timeLabelX = 0;
    CGFloat timeLabelY = 0;
    CGFloat timeLabelW = [self.qyParm_timeLabel.text qyFunc_sizeWithFont:self.qyParm_timeLabel.font].width + kScaleWidth(15);
    CGFloat timeLabelH = kScaleWidth(17);
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    [self.qyParm_timeLabel qyFunc_cornerByRoundingCorners:UIRectCornerBottomRight cornerRadius:kScaleWidth(10)];
    
  
    
}

@end
