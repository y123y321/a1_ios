



#import "QYCLA_IntegralDecorationBaseModel.h"
#import "QYCLA_DecorationBaseModel.h"
@implementation QYCLA_IntegralDecorationBaseModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("avatar_frame") : [QYCLA_DecorationBaseModel class],

             @"bubble" : [QYCLA_DecorationBaseModel class],
             @"mount" : [QYCLA_DecorationBaseModel class]
    };
}

@end
