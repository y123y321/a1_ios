



#import "QYCLA_VoiceRoomMessageChatModel.h"

@implementation QYCLA_VoiceRoomMessageChatModel

- (void)setUser_role_flg:(NSString *)user_role_flg {
    _user_role_flg = user_role_flg;
    if ([user_role_flg isEqualToString:kHMD("super_admin")]) {

        _roleType = YZEUserRoleSuperAdmin;
    } else if ([user_role_flg isEqualToString:kHMD("owner")]) {

        _roleType = YZEUserRoleOwner;
    } else if ([user_role_flg isEqualToString:kHMD("admin")]) {

        _roleType = YZEUserRoleAdmin;
    } else {
        _roleType = YZEUserRoleNormal;
    }
}

@end
