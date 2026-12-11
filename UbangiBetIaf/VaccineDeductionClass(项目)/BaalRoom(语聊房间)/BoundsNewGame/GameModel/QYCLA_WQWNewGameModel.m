
#import "QYCLA_WQWNewGameModel.h"

@implementation QYCLA_WQWNewGameModel

@end


@implementation WAlchemyItems
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("alchemy_gift_setting_content"):[WNewGameGiftModel class]};

}

@end

@implementation WAlchemyRecordModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("gift_info"):[WNewGameGiftModel class]};


}

@end




@implementation WNewGameGiftModel

@end

@implementation WMiningInfoModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("mining_lucky"):[WMiningSubInfoModel class],

             @"mining_dream":[WMiningSubInfoModel class]
    };
}

@end

@implementation WMiningSubInfoModel

@end
@implementation WMiningDigModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("gift"):[WNewGameGiftModel class]

             
    };
}

@end

@implementation WMiningRecordModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("gift_list"):[WNewGameGiftModel class]

    };
}

@end





