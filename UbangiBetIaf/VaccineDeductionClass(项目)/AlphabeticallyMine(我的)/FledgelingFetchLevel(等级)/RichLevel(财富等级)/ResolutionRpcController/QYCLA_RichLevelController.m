
#import "QYCLA_RichLevelController.h"
#import "QYCLA_RichLevelHeaderView.h"
#import "QYCLA_RichLevelPrivilegeView.h"
#import "QYCLA_RichLevelUpgradeView.h"
#import "QYCLA_RichLevelStatementController.h"
@interface QYCLA_RichLevelController ()

@end

@implementation QYCLA_RichLevelController

- (NSString *)qyFunc_levelPath {
    return kHMD("user/profile/richLevel");


}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"财富等级";
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.qyParm_headerView = [[QYCLA_RichLevelHeaderView alloc] init];
    [self.scrollView addSubview:self.qyParm_headerView];

    self.qyParm_privilegeView = [[QYCLA_RichLevelPrivilegeView alloc] init];
    [self.scrollView addSubview:self.qyParm_privilegeView];
    
    self.qyParm_upgradeView = [[QYCLA_RichLevelUpgradeView alloc] init];
    [self.scrollView addSubview:self.qyParm_upgradeView];
}


- (void)qyFunc_levelDescription {
    
    QYCLA_RichLevelStatementController *statement = [[QYCLA_RichLevelStatementController alloc] init];
    [self.navigationController pushViewController:statement animated:YES];
    
}
@end
