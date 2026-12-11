//
//Created by ESJsonFormatForMac on 24/11/02.
//

#import "SaleRelationModel.h"
@implementation SaleRelationModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass{
    return @{@"intimacy_categorys" : [IntimacyCategorys class]};
}


@end

@implementation IntimacyDays


@end


@implementation IntimacyCategorys

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass{
    return @{@"intimacy_days" : [IntimacyDays class]};
}

@end


