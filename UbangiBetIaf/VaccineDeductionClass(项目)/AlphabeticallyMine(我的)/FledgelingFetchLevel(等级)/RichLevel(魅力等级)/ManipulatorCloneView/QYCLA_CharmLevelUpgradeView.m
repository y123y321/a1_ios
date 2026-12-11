
#import "QYCLA_CharmLevelUpgradeView.h"

@interface QYCLA_CharmLevelUpgradeView ()

@property (nonatomic, weak) UILabel *qyParm_scoreLabel;

@end

@implementation QYCLA_CharmLevelUpgradeView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.qyParm_leftImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_charm_left")];

    self.qyParm_rightImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_charm_right")];

    self.titleLabel.textColor = kColor(0xF33D60);
    
    self.qyParm_upgradeTitleLabel.text = @"在平台收取礼物获得魅力值";
    
    self.qyParm_upgradeImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_charm_upgrade")];

    

    UILabel *qyParm_scoreLabel = [[UILabel alloc] init];
    qyParm_scoreLabel.font = kGlobelRegularFont(14);
    qyParm_scoreLabel.textColor = kTitleColor222;
    [self.qyParm_upgradeImageView addSubview:qyParm_scoreLabel];
    self.qyParm_scoreLabel = qyParm_scoreLabel;
}

- (void)qyFunc_scale:(NSString *)scale scoreScale:(nonnull NSString *)scoreScale {
    
    UIFont *font = kGlobelRegularFont(14);
    UIColor *color = kTitleColor222;
    NSMutableAttributedString *attributed = [[NSMutableAttributedString alloc] init];
    
    NSMutableAttributedString *count = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"1个%@", kDotName]];
    count.yy_font = font;
    count.yy_color = color;
    
    [attributed appendAttributedString:count];

    
    NSMutableAttributedString *qyParm_charm = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"=%@点魅力值", scale]];;
    qyParm_charm.yy_font = font;
    qyParm_charm.yy_color = color;
    
    [attributed appendAttributedString:qyParm_charm];
    
    CGFloat maxWidth = kScaleWidth(250);
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(maxWidth, 9999)];
    self.qyParm_upgradeSubtitleLabel.textLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
  

    self.qyParm_scoreLabel.text = [NSString stringWithFormat:@"1积分礼物=%@点魅力值", scoreScale];
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];

}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat upgradeTitleLabelH = kScaleWidth(16);
    CGFloat titleAndSubtitleMargin = kScaleWidth(13);
    CGFloat upgradeSubtitleLabelH = kScaleWidth(16);
    CGFloat subtitleAndSubtitleMargin = kScaleWidth(13);
    CGFloat scoreLabelH = kScaleWidth(16);
    
    CGFloat upgradeTitleLabelX = kScaleWidth(35);
    CGFloat upgradeTitleLabelY = (self.qyParm_upgradeImageView.height - (upgradeTitleLabelH + upgradeSubtitleLabelH + titleAndSubtitleMargin + subtitleAndSubtitleMargin + scoreLabelH)) * 0.5;
    CGFloat upgradeTitleLabelW = self.qyParm_upgradeImageView.width - upgradeTitleLabelX * 2;
    self.qyParm_upgradeTitleLabel.frame = CGRectMake(upgradeTitleLabelX, upgradeTitleLabelY, upgradeTitleLabelW, upgradeTitleLabelH);
    
    
    CGFloat upgradeSubtitleLabelX = upgradeTitleLabelX;
    CGFloat upgradeSubtitleLabelY = self.qyParm_upgradeTitleLabel.bottom + titleAndSubtitleMargin;
    CGFloat upgradeSubtitleLabelW = self.qyParm_upgradeSubtitleLabel.textLayout.textBoundingSize.width;
    self.qyParm_upgradeSubtitleLabel.frame = CGRectMake(upgradeSubtitleLabelX, upgradeSubtitleLabelY, upgradeSubtitleLabelW, upgradeSubtitleLabelH);
    
    
    CGFloat scoreLabelX = upgradeTitleLabelX;
    CGFloat scoreLabelY = self.qyParm_upgradeSubtitleLabel.bottom + subtitleAndSubtitleMargin;
    CGFloat scoreLabelW = upgradeTitleLabelW;
    self.qyParm_scoreLabel.frame = CGRectMake(scoreLabelX, scoreLabelY, scoreLabelW, scoreLabelH);
    
}

@end
