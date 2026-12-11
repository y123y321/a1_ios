
#import "QYCLA_GuildBaseModel.h"

@implementation QYCLA_GuildBaseModel

@end



@implementation QYCLA_GuildRoomEarningModel

@end

@implementation QYCLA_GuildUrlModel

@end


@implementation Organization_user_list

@end
@implementation Organization_room_list

@end
@implementation QYCLA_GuildDetailModel


+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("organization_user_list") : [Organization_user_list class],kHMD("organization_room_list") : [Organization_room_list class]};

}

@end




