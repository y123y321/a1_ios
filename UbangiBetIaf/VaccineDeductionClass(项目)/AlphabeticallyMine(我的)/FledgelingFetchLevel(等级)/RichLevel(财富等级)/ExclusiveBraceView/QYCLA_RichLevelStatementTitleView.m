
#import "QYCLA_RichLevelStatementTitleView.h"

@implementation QYCLA_RichLevelStatementTitleView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.line.backgroundColor = kColor(0xFF8106).CGColor;
    self.titleLabel.textColor =  kTitleColor222;
    self.titleLabel.text = @"财富等级是什么？";
    
    self.detailLabel.text = [NSString stringWithFormat:@"财富等级是您在平台中财富实力的直接表现，您的等级越高，获得异性的关注度越高哦！通过%@、%@消费获得经验值，经验值将对财富等级进行提升。", kCoinName,kCoinNameTechnician];
}

@end

