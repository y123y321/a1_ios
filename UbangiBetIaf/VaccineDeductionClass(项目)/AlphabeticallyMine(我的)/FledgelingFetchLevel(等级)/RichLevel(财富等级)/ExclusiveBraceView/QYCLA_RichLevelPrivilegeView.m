
#import "QYCLA_RichLevelPrivilegeView.h"

@implementation QYCLA_RichLevelPrivilegeView

- (instancetype)init {
    
    if (self = [super init]) {
        
        
        YZELevelBaseRuleModel *model1 = [[YZELevelBaseRuleModel alloc] init];
        model1.title = @"等级标识";
        model1.detail = @"随着等级不同\n而改变颜色标识";
        model1.detailColor = kColor(0xFFD4CF);
        model1.imageName = kHMD("level_privilege_1");

        
        YZELevelBaseRuleModel *model2 = [[YZELevelBaseRuleModel alloc] init];
        model2.title = @"房间标识";
        model2.detail = @"等级≥ LV.7时\n上线飘屏提示";
        model2.detailColor = kColor(0xEFB8FF);
        model2.imageName = kHMD("level_privilege_2");

        
        YZELevelBaseRuleModel *model3 = [[YZELevelBaseRuleModel alloc] init];
        model3.title = @"更多特权\n敬请期待";
        model3.detail = @"";




        model3.detailColor = nil;
        model3.imageName = kHMD("level_privilege_3");

        
        [self.dataSourceArray addObject:model1];
        [self.dataSourceArray addObject:model2];
        [self.dataSourceArray addObject:model3];
    }
    return self;
}


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.qyParm_leftImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_rich_left")];

    self.qyParm_rightImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("level_rich_right")];

    self.titleLabel.textColor = kColor(0xFF8207);
    
}

@end

