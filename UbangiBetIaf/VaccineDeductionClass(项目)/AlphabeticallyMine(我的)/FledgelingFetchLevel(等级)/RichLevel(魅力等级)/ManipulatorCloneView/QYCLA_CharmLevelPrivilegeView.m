
#import "QYCLA_CharmLevelPrivilegeView.h"

@implementation QYCLA_CharmLevelPrivilegeView

- (instancetype)init {
    
    if (self = [super init]) {
        
        
        YZELevelBaseRuleModel *model1 = [[YZELevelBaseRuleModel alloc] init];
        model1.title = @"等级标识";
        model1.detail = @"随着等级不同\n而改变颜色标识";
        model1.detailColor = kColor(0xFFD4CF);
        model1.imageName = kHMD("level_privilege_1");

        
        YZELevelBaseRuleModel *model2 = [[YZELevelBaseRuleModel alloc] init];
        model2.title = @"更多特权\n敬请期待";
        model2.detail = @"";




        model2.detailColor = nil;
        model2.imageName = kHMD("level_privilege_3");

        
        [self.dataSourceArray addObject:model1];
        
        [self.dataSourceArray addObject:model2];
    }
    return self;
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.qyParm_leftImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_charm_left")];

    self.qyParm_rightImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_charm_right")];

    self.titleLabel.textColor = kColor(0xF33D60);
    
}

@end
