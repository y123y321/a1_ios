//

#import "DDLiveInfoPopView.h"
#import "QYCLA_VoiceRoomTool.h"

@implementation DDLiveInfoPopView

- (IBAction)btnLiveAction:(id)sender {
    
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:self.userId room_id:self.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {        
    }];
}

@end
