
#import "QYCLA_MyShareInvitationButton.h"



@implementation QYCLA_MyShareInvitationButton

- (instancetype)init {

    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textAlignment = NSTextAlignmentCenter;
    detailLabel.font = kGlobelRegularFont(15);
    detailLabel.textColor = kThemeColor;
    [self addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UILabel *qyParm_countLabel = [[UILabel alloc] init];
    qyParm_countLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_countLabel.textColor = kThemeColor;
    qyParm_countLabel.font = kGlobelMediumFont(19);
    [self addSubview:qyParm_countLabel];
    self.qyParm_countLabel = qyParm_countLabel;
    
    
    QYCLA_ArrowView *qyParm_arrowView = [[QYCLA_ArrowView alloc] init];
    qyParm_arrowView.backgroundColor = [UIColor clearColor];
    qyParm_arrowView.qyParm_arrowColor = kThemeColor;
    qyParm_arrowView.qyParm_arrowCount = 1;
    qyParm_arrowView.qyParm_arrowWidth = kScaleWidth(8);
    qyParm_arrowView.qyParm_arrowHeight = kScaleWidth(15);
    [self addSubview:qyParm_arrowView];
    self.qyParm_arrowView = qyParm_arrowView;
}

- (void)qyFunc_setDataWithCount:(NSString *)count unit:(NSString *)unit {
    
    self.qyParm_countLabel.text = [NSString stringWithFormat:@"%@%@", count, unit];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat detailLabelH = kScaleWidth(17);
    
    CGFloat iconImageViewH = kScaleWidth(21);
    CGFloat countLabelH = kScaleWidth(21);
    CGFloat margin = kScaleWidth(18);
    

    CGFloat iconImageViewW = kScaleWidth(21);
    CGFloat iconAndDetailMargin = kScaleWidth(7);
    CGFloat detailLabelW = [self.detailLabel.text qyFunc_sizeWithFont:self.detailLabel.font].width;
    CGFloat detailAndArrowMargin = kScaleWidth(6);
    CGFloat arrowViewW = kScaleWidth(8);
    
    
    
    CGFloat iconImageViewX = (self.width - (iconImageViewW + iconAndDetailMargin + detailLabelW + detailAndArrowMargin + arrowViewW)) * 0.5;
    CGFloat iconImageViewY = (self.height - (iconImageViewH + margin + countLabelH)) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    CGFloat detailLabelX = self.iconImageView.right + iconAndDetailMargin;
    CGFloat detailLabelY = iconImageViewY + (iconImageViewH - detailLabelH) * 0.5;
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
 
    
    CGFloat arrowViewH = kScaleWidth(15);
    CGFloat arrowViewX = self.detailLabel.right + detailAndArrowMargin;
    CGFloat arrowViewY = iconImageViewY + (iconImageViewH - arrowViewH) * 0.5;
    self.qyParm_arrowView.frame = CGRectMake(arrowViewX, arrowViewY, arrowViewW, arrowViewH);
   
    
    CGFloat countLabelX = 0;
    CGFloat countLabelY = self.iconImageView.bottom + margin;;
    CGFloat countLabelW = self.width - countLabelX * 2;
    self.qyParm_countLabel.frame = CGRectMake(countLabelX, countLabelY, countLabelW, countLabelH);
    
    
    
}

@end
