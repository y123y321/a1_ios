
#import "QYCLA_CharmLevelStatementTitleView.h"

@implementation QYCLA_CharmLevelStatementTitleView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.line.backgroundColor = kColor(0xF33D60).CGColor;
    self.titleLabel.textColor =  kTitleColor222;
    self.titleLabel.text = @"魅力等级是什么？";
    
    
    self.detailLabel.text = @"魅力等级是您在平台中魅力的象征，通过收礼、接单、完成魅力任务可提升您的魅力等级。您的等级越高，获得异性的关注度越高哦！";
    
}

@end

