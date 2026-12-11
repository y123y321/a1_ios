
#import "QYCLA_EidtProfessionController.h"

@interface QYCLA_EidtProfessionController ()

@end

@implementation QYCLA_EidtProfessionController

- (NSString *)qyFunc_selectType {
    return kHMD("user_profession");

}

- (NSString *)qyParm_titleString {
    return @"请选择你的职业";
}

- (NSString *)qyFunc_selectString {
    return [QYCLA_UserDefaults qyFunc_getUserDetailModel].user_profession;
}

- (NSInteger)maxSelectCount {
    return 1;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"我的职业";
}



@end
