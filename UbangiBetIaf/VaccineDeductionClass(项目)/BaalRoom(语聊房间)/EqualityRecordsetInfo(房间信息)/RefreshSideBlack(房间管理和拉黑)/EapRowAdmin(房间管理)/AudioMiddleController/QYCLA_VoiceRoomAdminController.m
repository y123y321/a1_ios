
#import "QYCLA_VoiceRoomAdminController.h"
#import "QYCLA_VoiceRoomAdminCell.h"
@interface QYCLA_VoiceRoomAdminController ()

@end

@implementation QYCLA_VoiceRoomAdminController

- (NSString *)qyFunc_addLocationType {
    return kHMD("room_admin_and_room_black");

}

- (void)viewDidLoad {
    [super viewDidLoad];
}


- (void)qyFunc_setData {
    
    for (NSDictionary *dic in self.qyParm_listArray) {
        
        QYCLA_UserRelationBaseModel *model = [QYCLA_UserRelationBaseModel qyFunc_modelWithJson:dic];
        
        QYCLA_VoiceRoomAdminLayout *layout = [[QYCLA_VoiceRoomAdminLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        
        [self.dataSourceArray addObject:layout];
        
    }
    
    [self.tableView reloadData];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_VoiceRoomAdminCell *cell = [QYCLA_VoiceRoomAdminCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_VoiceRoomAdminLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    kWeakObj(self);
    cell.setAdminHandler = ^{
        kStrongObj(self);
        
        [self qyFunc_setAdminWithIndexPath:indexPath];
        
    };
    
    return cell;
    
    
}

- (void)qyFunc_setAdminWithIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_VoiceRoomAdminLayout *layout = self.dataSourceArray[indexPath.row];
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    parameters[kHMD("to_user_id")] = layout.qyParm_baseModel.user_id;

    
    if ([layout.qyParm_baseModel.is_admin isEqualToString:@"Y"]) {




        [QYCLA_CommonRequestManager qyFunc_cancelAdminWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            self.qyParm_haveOperated = YES;
            [self.dataSourceArray removeObject:layout];
            [self.tableView reloadData];
            if (self.qyParm_updateHandler) {
                self.qyParm_updateHandler();
            }
        }];
        
    } else {
        
        [QYCLA_CommonRequestManager qyFunc_setAdminWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            self.qyParm_haveOperated = YES;
            [self.dataSourceArray removeObject:layout];
            [self.tableView reloadData];
            if (self.qyParm_updateHandler) {
                self.qyParm_updateHandler();
            }
        }];
    }
}

@end
