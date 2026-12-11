
#import "QYCLA_FansteamModel.h"

@implementation QYCLA_FansteamModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("group_info") : [WQWFansteamInfoModel class],

             @"list" : [WQWFansListModel class]
    };
}

@end

@implementation WQWFansteamRankModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"list" : [WQWFansListModel class]


    };
}

@end


@implementation WQWFansteamInfoModel

@end

@implementation WQWFansListModel

@end



@implementation WQWFansteamSignModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"list" : [WQWFansteamSignListModel class]


    };
}

@end
@implementation WQWFansteamSignListModel

@end

@implementation WQWFansteamSignGiftModel

@end

