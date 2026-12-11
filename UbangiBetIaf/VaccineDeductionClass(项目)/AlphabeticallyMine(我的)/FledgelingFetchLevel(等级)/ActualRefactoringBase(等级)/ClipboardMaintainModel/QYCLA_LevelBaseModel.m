



#import "QYCLA_LevelBaseModel.h"

@implementation QYCLA_LevelBaseModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("icon_rule") : [YZELevelBaseRuleModel class]};

}


+ (NSDictionary *)modelCustomPropertyMapper {
    return @{kHMD("to_exp") : @[kHMD("coin_to_exp"), kHMD("dot_to_exp")]};

}


- (void)setCoin_to_exp:(NSString *)coin_to_exp {
    _coin_to_exp = coin_to_exp;
    
    _levelType = YZELevelBaseRich;
    
}

- (void)setDot_to_exp:(NSString *)dot_to_exp {
    _dot_to_exp = dot_to_exp;
    
    _levelType = YZELevelBaseCharm;
}

@end


@implementation YZELevelBaseRuleModel


@end
