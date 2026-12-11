

#import "QYCLA_RoomRedBagModel.h"



@implementation QYCLA_RoomRedBagModel

@end

@implementation YZERoomRedBagTakeModel

- (void)setState:(NSString *)state{
    _state = state;
    if ([state isEqualToString:kHMD("normal")]) {

        self.redBagState = YZERoomRedBagNoraml;
    }else if ([state isEqualToString:kHMD("expires")]){

        self.redBagState = YZERoomRedBagExpires;
    }else if ([state isEqualToString:kHMD("over")]){

        self.redBagState = YZERoomRedBagOver;
    }else if ([state isEqualToString:kHMD("return")]){

        self.redBagState = YZERoomRedBagReturn;
    }else if ([state isEqualToString:kHMD("notHaveAuth")]){

        self.redBagState = YZERoomRedBagNotHaveAuth;
    }else if ([state isEqualToString:kHMD("repeatGet")]){

        self.redBagState = YZERoomRedBagRepeatGet;
    }
}

@end

@implementation YZERoomRedBagTakeUserDetailModel

@end

@implementation YZERoomRedBagTakeDetailModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"list":[YZERoomRedBagTakeUserDetailModel class]};


}
@end
