
#import "QYCLA_MyRoomController.h"

@interface QYCLA_MyRoomController ()


@end

@implementation QYCLA_MyRoomController


- (NSString *)qyFunc_userRoomType {
    return kHMD("user");

}

- (void)viewDidLoad {
    if (self.user_id.isNotBlank) {
        self.parameters[kHMD("to_user_id")] = self.user_id;

    }
    [super viewDidLoad];
    self.gk_navTitle = @"我的房间";
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    
}



@end
