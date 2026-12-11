

#import "QYCLA_HomeFollowModel.h"
#import "QYCLA_HomeCategoryModel.h"

@implementation QYCLA_HomeFollowModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("live_follow_user_room") : [WQWHomeFollowRoomModel class],

             @"follow_room" : [QYCLA_HomeCategoryModel class],
             @"guess_you_like" : [QYCLA_HomeCategoryModel class]
    };
}

@end


@implementation WQWHomeFollowRoomModel



@end
