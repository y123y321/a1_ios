



#import "QYCLA_ConfigModel.h"

@implementation QYCLA_ConfigModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("rich_level_config") : [YZEConfigColorModel class],

             @"charm_level_config" : [YZEConfigColorModel class]};
}

YYCodingImplementation

@end

@implementation YZEConfigColorModel

YYCodingImplementation

@end

@implementation YZEConfigUpdateModel

YYCodingImplementation

@end


@implementation QYCLA_VipConfigModel

YYCodingImplementation


+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("bubble_info") : [YZEUserBubbleModel class]};

}

@end


