
#import "QYCLA_UserRelationRefreshBaseController.h"

@interface QYCLA_UserRelationRefreshBaseController ()

@end

@implementation QYCLA_UserRelationRefreshBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self qyFunc_setUpRefresh];
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
    }];
    
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self qyFunc_getData];
    }];
    
}
@end
