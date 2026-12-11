
#import "QYCLA_TabBarBaseController.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_NavigationController.h"

@interface QYCLA_TabBarBaseController ()

@end

@implementation QYCLA_TabBarBaseController



- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [RedPacketFloatManager enter:self.displayScene];
    JPSEInstance.qyParm_navCtr = (QYCLA_NavigationController *)self.navigationController;
    JPSEInstance.qyParm_willSpreadSuspensionViewControllerBlock = ^(UIViewController<JPSuspensionEntranceProtocol> *qyParm_targetVC) {
        [(QYCLA_VoiceRoomBaseController *)qyParm_targetVC setQyParm_isHideNavBar:YES];
    };
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [RedPacketFloatManager leave:self.displayScene];
}

- (void)viewDidLoad {
    [super viewDidLoad];
}

@end
