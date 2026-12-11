
#import "QYCLA_CharmLevelController.h"
#import "QYCLA_CharmLevelHeaderView.h"
#import "QYCLA_CharmLevelPrivilegeView.h"
#import "QYCLA_CharmLevelUpgradeView.h"
#import "QYCLA_CharmLevelStatementController.h"
@interface QYCLA_CharmLevelController ()

@end

@implementation QYCLA_CharmLevelController

- (NSString *)qyFunc_levelPath {
    return kHMD("user/profile/charmLevel");


}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"魅力等级";
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.qyParm_headerView = [[QYCLA_CharmLevelHeaderView alloc] init];
    [self.scrollView addSubview:self.qyParm_headerView];
    
    self.qyParm_privilegeView = [[QYCLA_CharmLevelPrivilegeView alloc] init];
    [self.scrollView addSubview:self.qyParm_privilegeView];
    
    self.qyParm_upgradeView = [[QYCLA_CharmLevelUpgradeView alloc] init];
    [self.scrollView addSubview:self.qyParm_upgradeView];
}


- (void)qyFunc_levelDescription {
    QYCLA_CharmLevelStatementController *statement = [[QYCLA_CharmLevelStatementController alloc] init];
    [self.navigationController pushViewController:statement animated:YES];
}
@end
