
#import "QYCLA_BlackListController.h"
#import "QYCLA_BlackListCell.h"
#import "QYCLA_HomePageBaseController.h"
@interface QYCLA_BlackListController ()


@end

@implementation QYCLA_BlackListController

- (void)viewDidLoad {
   
    [super viewDidLoad];
    self.gk_navTitle = @"黑名单";
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.tableView.backgroundColor = kBackgroundColor;
    self.tableView.rowHeight = kScaleWidth(92);
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
}

- (void)qyFunc_getData{
    
 
     self.parameters[kHMD("location")] = kHMD("black");

     self.parameters[kHMD("to_user_id")] = self.user_id;

    
    [super qyFunc_getData];
    
  
}
- (void)qyFunc_setData {
    
    for (NSDictionary *dic in self.qyParm_listArray) {
        
        QYCLA_UserRelationBaseModel *model = [QYCLA_UserRelationBaseModel qyFunc_modelWithJson:dic];
        
        QYCLA_BlackListLayout *layout = [[QYCLA_BlackListLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        
        [self.dataSourceArray addObject:layout];
        
    }
}


- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BlackListCell *cell = [QYCLA_BlackListCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_BlackListLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    kWeakObj(self);
    cell.qyParm_removeHandler = ^{
        kStrongObj(self);
        
        [self qyFunc_removeBlackWithIndexPath:indexPath];
    };
    
    return cell;
}

- (void)qyFunc_removeBlackWithIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BlackListLayout *layout = self.dataSourceArray[indexPath.row];
    
    [QYCLA_CommonRequestManager qyFunc_userCancelBlackWithUser_id:layout.qyParm_baseModel.user_id qySucHandler:^(id  _Nonnull responseObject) {
        
        [self qyFunc_removeWithIndexPath:indexPath];
    }];
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BlackListLayout *layout = self.dataSourceArray[indexPath.row];
   
    QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
    homePage.user_id = layout.qyParm_baseModel.user_id;
    [self.navigationController pushViewController:homePage animated:YES];
    kWeakObj(self);
    homePage.qyParm_blackHandler = ^(NSString *qyParm_isBlack) {
        kStrongObj(self);
        
        if ([qyParm_isBlack isEqualToString:@"N"]) {




            [self qyFunc_removeWithIndexPath:indexPath];
        }
    };
    
}

- (void)qyFunc_removeWithIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BlackListLayout *layout = self.dataSourceArray[indexPath.row];
    
    [self.tableView beginUpdates];
    
    [self.dataSourceArray removeObject:layout];
    
    [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationBottom];
    
    [self.tableView endUpdates];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

@end
