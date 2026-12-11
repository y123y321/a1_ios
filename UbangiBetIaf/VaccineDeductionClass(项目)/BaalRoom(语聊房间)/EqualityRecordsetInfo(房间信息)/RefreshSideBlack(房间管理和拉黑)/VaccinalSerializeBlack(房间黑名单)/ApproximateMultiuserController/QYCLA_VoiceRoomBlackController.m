
#import "QYCLA_VoiceRoomBlackController.h"
#import "QYCLA_VoiceRoomBlackCell.h"

@interface QYCLA_VoiceRoomBlackController ()

@end

@implementation QYCLA_VoiceRoomBlackController

- (NSString *)qyFunc_addLocationType {
    return kHMD("room_admin_and_room_black");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    
}

- (void)qyFunc_setData {
    
    for (NSDictionary *dic in self.qyParm_listArray) {
        
        QYCLA_UserRelationBaseModel *model = [QYCLA_UserRelationBaseModel qyFunc_modelWithJson:dic];
        
        QYCLA_VoiceRoomBlackLayout *layout = [[QYCLA_VoiceRoomBlackLayout alloc] init];
        [layout qyFunc_layoutWithModel:model];
        
        [self.dataSourceArray addObject:layout];
        
    }
    
    [self.tableView reloadData];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_VoiceRoomBlackCell *cell = [QYCLA_VoiceRoomBlackCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_VoiceRoomBlackLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    kWeakObj(self);
    cell.setQyParm_blackHandler = ^{
        kStrongObj(self);
        
        [self qyFunc_setBlackWithIndexPath:indexPath];
        
    };
    
    return cell;
    
    
}

- (void)qyFunc_setBlackWithIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_VoiceRoomBlackLayout *layout = self.dataSourceArray[indexPath.row];
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    parameters[kHMD("to_user_id")] = layout.qyParm_baseModel.user_id;

    
    if ([layout.qyParm_baseModel.is_black isEqualToString:@"Y"]) {




        
        
        [QYCLA_CommonRequestManager qyFunc_roomCancelBlackWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            
            self.qyParm_haveOperated = YES;
            [self.dataSourceArray removeObject:layout];
            
            [self.tableView reloadData];
            
            if (self.qyParm_updateHandler) {
                self.qyParm_updateHandler();
            }
            
        }];
    } else {
        
        
        kWeakObj(self);
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认在此房间将TA拉黑" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            kStrongObj(self);
            
                  [QYCLA_CommonRequestManager qyFunc_roomSetBlackWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                      
                      self.qyParm_haveOperated = YES;
                      [self.dataSourceArray removeObject:layout];
                      
                      [self.tableView reloadData];
                      
                      if (self.qyParm_updateHandler) {
                          self.qyParm_updateHandler();
                      }
                      
                  }];
        }];
        
        
    }
    
    
    
}

@end
