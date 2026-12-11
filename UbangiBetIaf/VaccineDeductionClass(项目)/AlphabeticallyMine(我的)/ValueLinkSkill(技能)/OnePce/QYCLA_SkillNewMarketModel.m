
#import "QYCLA_SkillNewMarketModel.h"





@implementation QYCLA_SkillNewMarketModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("skill_list") : [NewMarketSkillList class]};


}

@end

@implementation QYCLA_SkillNewMarketInfoModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"list" : [NewMarketSkillList class]};

}
@end



@implementation NewMarketSkillList


@end
