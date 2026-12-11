
#import "QYCLA_MyCollectionRoomController.h"
#import "QYCLA_JPSuspensionEntrance.h"
@interface QYCLA_MyCollectionRoomController ()
@end

@implementation QYCLA_MyCollectionRoomController

- (NSString *)qyFunc_userRoomType {
    return kHMD("collect");

}

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("mine_collection");

}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"我的收藏";

    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
}


- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    return YES;
}

- (NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    MJWeakSelf
    UITableViewRowAction *action1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"取消收藏" handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {
        [weakSelf deleteCell:indexPath];
    }];
    action1.backgroundColor = kColor(0xFF2424);
    
    return @[action1];
    
}

- (void)deleteCell:(NSIndexPath *)indexPath {
    QYCLA_UserRoomLayout *layout = self.dataSourceArray[indexPath.row];
    QYCLA_HomeCategoryModel *model = layout.model;

    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_cancelCollectionWithRoom_id:model.room_id qySucHandler:^(id  _Nonnull responseObject) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.tableView beginUpdates];
            [self.dataSourceArray removeObject:layout];
            [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationFade];
            [self.tableView endUpdates];
        });
        [weakSelf qyFunc_showDefaultPageWithNetworkStatus:YES];
    }];
}



@end
