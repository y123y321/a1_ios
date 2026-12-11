
#import "QYCLA_CharmLevelHeaderView.h"

@implementation QYCLA_CharmLevelHeaderView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.qyParm_levelTipsLabel.textColor = kColor(0xF33D60);
    
    self.progressView.borderColor = kColor(0xF33D60);
    self.progressView.qyParm_progressColor = kColor(0xF33D60);
    [self.progressView qyFunc_setProgressIcon:kHMD("level_charm_progress")];


    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_LevelBaseModel *)qyParm_baseModel {
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    
    self.qyParm_currentLevelImageView.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_baseModel.user_level qyFunc_returnCharmLevelImageName]];
    self.qyParm_nextLevelImageView.image = [QYCLA_Image qyFunc_imageNamed:[@([qyParm_baseModel.user_level integerValue] + 1).stringValue qyFunc_returnCharmLevelImageName]];
    
    NSInteger differenceEx = qyParm_baseModel.next_level_exp - qyParm_baseModel.user_exp;
    
    if (differenceEx <= 0) {
        self.qyParm_currentLevelImageView.image = [QYCLA_Image qyFunc_imageNamed:[@([qyParm_baseModel.user_level integerValue] - 1).stringValue qyFunc_returnCharmLevelImageName]];
        self.qyParm_nextLevelImageView.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_baseModel.user_level qyFunc_returnCharmLevelImageName]];
        self.qyParm_levelTipsLabel.text = @"恭喜您，魅力达到最高等级！";
    } else {
        
        self.qyParm_levelTipsLabel.text = [NSString stringWithFormat:@"你距离升级还需%ld魅力值", differenceEx];
        
        
        self.qyParm_levelTipsLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor222} text:self.qyParm_levelTipsLabel.text rangString:@"你距离升级还需"];
    }
}

@end
