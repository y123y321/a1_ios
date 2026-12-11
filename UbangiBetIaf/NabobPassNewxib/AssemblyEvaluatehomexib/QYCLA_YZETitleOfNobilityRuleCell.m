
#import "QYCLA_YZETitleOfNobilityRuleCell.h"
#import "WHC_AutoLayout.h"
@implementation QYCLA_YZETitleOfNobilityRuleCell

- (void)awakeFromNib {
    [super awakeFromNib];
    self.qyParm_titleLab.textColor = kColor(0xCCB284);
    self.qyParm_bgView.backgroundColor = [UIColor clearColor];
    self.qyParm_titleLab.font = kGlobelRegularFont(14);
    self.qyParm_bgView.whc_Size(kScaleWidth(43), kScaleWidth(43)).whc_CenterX(0).whc_TopSpace(kMargin15);
    self.qyParm_ruleImg.whc_CenterToView(CGPointZero, self.qyParm_bgView).whc_Size(kScaleWidth(37), kScaleWidth(37));
    self.qyParm_titleLab.whc_TopSpaceToView(kScaleWidth(9), self.qyParm_bgView).whc_CenterX(0);
}

@end
