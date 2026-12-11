
#import "QYCLA_RichLevelUpgradeView.h"

@implementation QYCLA_RichLevelUpgradeView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.qyParm_leftImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_rich_left")];

    self.qyParm_rightImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_rich_right")];

    self.titleLabel.textColor = kColor(0xFF8207);
    
    self.qyParm_upgradeTitleLabel.text = @"在平台打赏礼物、下单获得经验值";
    
    self.qyParm_upgradeImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_rich_upgrade")];

    
}
- (void)qyFunc_scale:(NSString *)scale scoreScale:(nonnull NSString *)scoreScale {
    
    UIFont *font = kGlobelRegularFont(14);
    UIColor *color = kTitleColor222;
    NSMutableAttributedString *attributed = [[NSMutableAttributedString alloc] init];
    
    NSMutableAttributedString *count = [[NSMutableAttributedString alloc] initWithString:@"1个 "];
    [attributed appendAttributedString:count];
    UIImage *image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];


    image = [UIImage imageWithCGImage:image.CGImage scale:2 orientation:UIImageOrientationUp];
    NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:image contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kScaleWidth(18), kScaleWidth(18)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
    [attributed appendAttributedString:attachText];
    NSMutableAttributedString *qyParm_charm = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@" =%@点财富值", scale]];
    [attributed appendAttributedString:qyParm_charm];
    
    NSMutableAttributedString *count2 = [[NSMutableAttributedString alloc] initWithString:@"\n1个 "];
    [attributed appendAttributedString:count2];
    UIImage *image2 = [QYCLA_Image qyFunc_imageNamed:kHMD("technician_sweet_talk")];


    image2 = [UIImage imageWithCGImage:image2.CGImage scale:2 orientation:UIImageOrientationUp];
    NSMutableAttributedString *attachText2 = [NSMutableAttributedString yy_attachmentStringWithContent:image2 contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kScaleWidth(18), kScaleWidth(18)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
    [attributed appendAttributedString:attachText2];
    NSMutableAttributedString *charm2 = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@" =%@点财富值", scoreScale]];
    [attributed appendAttributedString:charm2];
    
    
    attributed.yy_lineSpacing = kScaleWidth(13);
    attributed.yy_font = font;
    attributed.yy_color = color;
    
    CGFloat maxWidth = kScaleWidth(250);
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(maxWidth, 9999)];
    self.qyParm_upgradeSubtitleLabel.textLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
    
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}
@end

