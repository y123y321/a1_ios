



#import "QYCLA_VoiceRoomInfoModel.h"

@implementation QYCLA_VoiceRoomInfoModel


+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("black_list") : [YZEVoiceRoomInfoUserModel class],

             @"admin_list" : [YZEVoiceRoomInfoUserModel class]};
}


@end

@implementation YZEVoiceRoomInfoUserModel



@end

@implementation YZEVoiceRoomInfoRoomModel



@end
