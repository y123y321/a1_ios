



#import "QYCLA_RoomSettingModel.h"

@implementation QYCLA_RoomSettingModel

- (void)setOwner_role_flg:(NSString *)owner_role_flg {
    _owner_role_flg = owner_role_flg;
    if ([owner_role_flg isEqualToString:kHMD("super_admin")]) {

        _roleType = YZEUserRoleSuperAdmin;
    } else if ([owner_role_flg isEqualToString:kHMD("owner")]) {

        _roleType = YZEUserRoleOwner;
    } else if ([owner_role_flg isEqualToString:kHMD("admin")]) {

        _roleType = YZEUserRoleAdmin;
    } else {
        _roleType = YZEUserRoleNormal;
    }
}

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("live_category") : [YZELiveSettingCategoryModel class],kHMD("room_background_list"):[QYCLA_RoomSettingBackgroundModel class]};

}

@end

@implementation YZELiveSettingCategoryModel


@end

@implementation QYCLA_RoomSettingBackgroundModel


@end

