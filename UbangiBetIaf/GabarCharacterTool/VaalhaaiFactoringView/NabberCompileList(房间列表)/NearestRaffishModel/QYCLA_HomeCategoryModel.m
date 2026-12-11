



#import "QYCLA_HomeCategoryModel.h"

@implementation HomeRecommdTopListModel

@end
@implementation QYCLA_HomeCategoryModel

- (void)setRoom_category:(NSString *)room_category {
    _room_category = room_category;
    
    _category_color = [room_category qyFunc_returnColorWithCategoryType];
    _category_type =  [room_category qyFunc_returnTypeWithCategoryType];
    
}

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

@implementation LoveWallListModel

@end
@implementation YZEHomeBasicModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("love_wall_list"):[LoveWallListModel class]};

}
@end

@implementation YZELiveRoomCategoryModel

@end
