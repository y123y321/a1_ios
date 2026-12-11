
#import "QYCLA_RoomNumberController.h"
#import "QYCLA_NumberBaseModel.h"

@interface QYCLA_RoomNumberController ()

@end

@implementation QYCLA_RoomNumberController

- (NSString *)qyFunc_category {
    return kHMD("room");


}

- (void)viewDidLoad {
    [super viewDidLoad];
    
}
- (void)qyFunc_buyNumerWithModel:(QYCLA_NumberBaseModel *)model {
    
    
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否确认购买靓号" leftTitle:@"取消" leftAction:^{
        [self qyFunc_deselectModel];
    } rightRititle:@"购买" rightAction:^{
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("number_id")] = model.special_number_id;

        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/specialnumber/buyRoomNumber") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            
             NSDictionary *d = [responseObject valueForKey:@"d"];




                   
           NSString *user_coin = [NSString stringWithFormat:@"%@", [d valueForKey:@"user_coin"]];
           
           QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
           qyParm_userModel.user_coin = user_coin;
           [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
            
            [Toast showTipsViewWithString:@"靓号购买成功!"];
            
            [self qyFunc_deselectModel];
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
    }];

    
}

@end
