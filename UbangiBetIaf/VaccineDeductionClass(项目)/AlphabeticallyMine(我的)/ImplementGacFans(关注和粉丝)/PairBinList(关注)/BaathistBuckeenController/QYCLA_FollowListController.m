
#import "QYCLA_FollowListController.h"
#import "QYCLA_FollowListCell.h"
#import "QYCLA_HomePageBaseController.h"
@interface QYCLA_FollowListController ()

@end

@implementation QYCLA_FollowListController

- (NSString *)qyFunc_locationType {
    return kHMD("follow");
}
- (void)viewDidLoad {
    [super viewDidLoad];
    [self.tableView registerClass:[QYCLA_FollowListCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_FollowListCell")];
    self.tableView.rowHeight = kScaleWidth(116);
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)qyFunc_setData {
    
    for (NSDictionary *dic in self.qyParm_listArray) {
        
        QYCLA_UserRelationBaseModel *model = [QYCLA_UserRelationBaseModel qyFunc_modelWithJson:dic];
        [self.dataSourceArray addObject:model];
    }
    
    [self.tableView reloadData];
    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_FollowListCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_FollowListCell")];


    
    cell.qyParm_isSelf = [[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:self.user_id];
    
    [cell setQyParm_baseModel:self.dataSourceArray[indexPath.row]];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_UserRelationBaseModel *qyParm_baseModel = self.dataSourceArray[indexPath.row];
    
    QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
    homePage.user_id = qyParm_baseModel.user_id;
    [self.navigationController pushViewController:homePage animated:YES];
    kWeakObj(self);
    homePage.qyParm_followHandler = ^(NSString *qyParm_isFollow) {
        kStrongObj(self);
        
        qyParm_baseModel.user_follow_flg = qyParm_isFollow;
        
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        
    };
    
}

@end
