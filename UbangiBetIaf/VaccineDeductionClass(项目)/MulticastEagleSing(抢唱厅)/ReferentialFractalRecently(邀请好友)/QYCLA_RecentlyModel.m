

#import "QYCLA_RecentlyModel.h"

@implementation QYCLA_RecentlyModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass
{
    return @{
        @"share" : XZShareModel.class,
        @"user_list" : XZUserListModel.class,
    };
}

@end


@implementation XZShareModel


@end


@implementation XZUserListModel


@end
