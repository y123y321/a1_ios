
#import "QYCLA_LevelBaseUpgradeView.h"

@interface QYCLA_LevelBaseUpgradeView ()



@end

@implementation QYCLA_LevelBaseUpgradeView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_leftImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_leftImageView];
    self.qyParm_leftImageView = qyParm_leftImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"如何升级";
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelMediumFont(15);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UIImageView *qyParm_rightImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_rightImageView];
    self.qyParm_rightImageView = qyParm_rightImageView;
    
    UIImageView *qyParm_upgradeImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_upgradeImageView];
    self.qyParm_upgradeImageView = qyParm_upgradeImageView;
    
    UILabel *qyParm_upgradeTitleLabel = [[UILabel alloc] init];
    qyParm_upgradeTitleLabel.font = kGlobelRegularFont(14);
    qyParm_upgradeTitleLabel.textColor = kTitleColor222;
    [qyParm_upgradeImageView addSubview:qyParm_upgradeTitleLabel];
    self.qyParm_upgradeTitleLabel = qyParm_upgradeTitleLabel;
    
    YYLabel *qyParm_upgradeSubtitleLabel = [[YYLabel alloc] init];
    [qyParm_upgradeImageView addSubview:qyParm_upgradeSubtitleLabel];
    self.qyParm_upgradeSubtitleLabel = qyParm_upgradeSubtitleLabel;
    
}

- (void)qyFunc_scale:(NSString *)scale {
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelW = [self.titleLabel.text qyFunc_sizeWithFont:self.titleLabel.font].width;
    CGFloat titleLabelX = (self.width - titleLabelW) * 0.5;
    CGFloat titleLabelY = kScaleWidth(27);
    CGFloat titleLabelH = kScaleWidth(15);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat leftImageViewW = kScaleWidth(113);
    CGFloat leftImageViewH = kScaleWidth(11);
    CGFloat leftImageViewX = self.titleLabel.left - leftImageViewW - kMargin16;
    CGFloat leftImageViewY = titleLabelY + (titleLabelH - leftImageViewH) * 0.5;
    self.qyParm_leftImageView.frame = CGRectMake(leftImageViewX, leftImageViewY, leftImageViewW, leftImageViewH);
    
    CGFloat rightImageViewX = self.titleLabel.right + kMargin16;
    CGFloat rightImageViewY = leftImageViewY;
    CGFloat rightImageViewW = leftImageViewW;
    CGFloat rightImageViewH = leftImageViewH;
    self.qyParm_rightImageView.frame = CGRectMake(rightImageViewX, rightImageViewY, rightImageViewW, rightImageViewH);
    
    CGFloat upgradeImageViewW = kScaleWidth(363);
    CGFloat upgradeImageViewH = kScaleWidth(126);
    CGFloat upgradeImageViewX = (self.width - upgradeImageViewW) * 0.5;
    CGFloat upgradeImageViewY = self.titleLabel.bottom + kScaleWidth(8);
    self.qyParm_upgradeImageView.frame = CGRectMake(upgradeImageViewX, upgradeImageViewY, upgradeImageViewW, upgradeImageViewH);
    
    
    CGFloat upgradeTitleLabelH = kScaleWidth(16);
    CGFloat upgradeSubtitleLabelH = self.qyParm_upgradeSubtitleLabel.textLayout.textBoundingSize.height;
    CGFloat margin = kScaleWidth(13);
    
    CGFloat upgradeTitleLabelX = kScaleWidth(35);
    CGFloat upgradeTitleLabelY = (upgradeImageViewH - (upgradeTitleLabelH + upgradeSubtitleLabelH + margin)) * 0.5;
    CGFloat upgradeTitleLabelW = upgradeImageViewW - upgradeTitleLabelX * 2;
    self.qyParm_upgradeTitleLabel.frame = CGRectMake(upgradeTitleLabelX, upgradeTitleLabelY, upgradeTitleLabelW, upgradeTitleLabelH);
        
    
    CGFloat upgradeSubtitleLabelX = upgradeTitleLabelX;
    CGFloat upgradeSubtitleLabelY = self.qyParm_upgradeTitleLabel.bottom + margin;
    CGFloat upgradeSubtitleLabelW = self.qyParm_upgradeSubtitleLabel.textLayout.textBoundingSize.width;
    self.qyParm_upgradeSubtitleLabel.frame = CGRectMake(upgradeSubtitleLabelX, upgradeSubtitleLabelY, upgradeSubtitleLabelW, upgradeSubtitleLabelH);
    
}

@end
