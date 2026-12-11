



#import "QYCLA_HomePageBaseModel.h"

@implementation QYCLA_HomePageBaseModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("gift_list") : [YZEHomePageBaseGiftListModel class],

             @"user_image" : [QYCLA_EditAlbumModel class],
             @"technician_list" :[YZEHomePageBaseSkillListModel class]
             };
}

@end


@implementation YZEHomePageAvatarGiftModel


@end
@implementation YZEHomePageBaseEnterRoomModel


@end

@implementation YZEHomePageBaseGiftListModel



@end


@implementation YZEHomePageBaseSkillListModel



@end

