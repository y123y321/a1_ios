
#import "QYCLA_HomePageRoomController.h"

@interface QYCLA_HomePageRoomController ()

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@property (nonatomic, copy) void (^qyParm_refreshEndHandler)(void);
@end

@implementation QYCLA_HomePageRoomController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.mj_header.hidden = YES;
    
}

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    
    self.parameters[@"page"] = @(1);


    
    [self qyFunc_getData];
    
}

- (void)qyFunc_endRefresh {
    
    if (self.qyParm_refreshEndHandler) {
        self.qyParm_refreshEndHandler();
    }
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    self.scrollCallback(scrollView);
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomPageEnter];

}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        return false;
    }
    QYCLA_UserRoomLayout *layout = self.dataSourceArray[indexPath.row];
    if ([layout.model.user_role_flg isEqualToString:kHMD("admin")]) {

        return YES;
    }
    return false;
}

- (NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_UserRoomLayout *layout = self.dataSourceArray[indexPath.row];
    
    NSString *room_id = layout.model.room_id;
    
    kWeakObj(self);
    UITableViewRowAction *action1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"  退出管理  " handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = room_id;



        parameters[kHMD("to_user_id")] = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;


        
        [QYCLA_CommonRequestManager qyFunc_cancelAdminWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [self.tableView beginUpdates];
            [self.dataSourceArray removeObjectAtIndex:indexPath.row];
            [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationFade];
            [self.tableView endUpdates];
            [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        }];
    }];
    action1.backgroundColor = kColor(0xFF4141);
    
    return @[action1];
    
}


- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}

@end
