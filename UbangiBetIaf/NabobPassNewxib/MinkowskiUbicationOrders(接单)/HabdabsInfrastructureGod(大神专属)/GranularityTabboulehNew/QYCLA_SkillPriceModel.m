
#import "QYCLA_SkillPriceModel.h"

@implementation QYCLA_SkillPriceModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass
{
     return @{
         @"price_list" : XZPriceListModel.class,
             };
}


@end


@implementation XZPriceListModel

@end
