



#import "QYCLA_VoiceRoomOnlineModel.h"

@implementation QYCLA_VoiceRoomOnlineModel


- (void)setRoom_user_chat_forbidden_flg:(NSString *)room_user_chat_forbidden_flg {
    
    _room_user_chat_forbidden_flg = room_user_chat_forbidden_flg;
    
    if ([room_user_chat_forbidden_flg isEqualToString:@"Y"]) {


        _is_chat_forbidden = YES;
    } else {
        _is_chat_forbidden = NO;
    }
    
}





@end
