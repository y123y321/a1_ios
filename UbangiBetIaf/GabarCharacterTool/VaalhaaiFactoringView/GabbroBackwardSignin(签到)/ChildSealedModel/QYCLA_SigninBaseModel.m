



#import "QYCLA_SigninBaseModel.h"

@implementation QYCLA_SigninBaseModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("signin_config") : [YZESigninConfigBaseModel class]};

}

@end

@implementation YZESigninConfigBaseModel



@end
