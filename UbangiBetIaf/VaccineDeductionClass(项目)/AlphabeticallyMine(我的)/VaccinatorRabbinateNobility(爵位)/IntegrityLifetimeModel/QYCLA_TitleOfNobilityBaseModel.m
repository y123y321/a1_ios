

#import "QYCLA_TitleOfNobilityBaseModel.h"

@implementation QYCLA_TitleOfNobilityBaseModel

@end


@implementation YZETitleOfNobilityMainModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"list":[YZETitleOfNobilityDetailModel class]};


}
@end


@implementation YZETitleOfNobilityDetailModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("rule"):[YZETitleOfNobilityIconModel class]};

}
@end


@implementation YZETitleOfNobilityIconModel

@end

@implementation XZPushNobiltyModel


@end
