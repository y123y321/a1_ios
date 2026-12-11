



#import "QYCLA_BaseGiftModel.h"

@implementation QYCLA_BaseGiftModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("items") : [QYCLA_BaseGiftDetailModel class]};

}
@end


