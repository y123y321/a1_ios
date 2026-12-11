//
//Created by ESJsonFormatForMac on 25/05/11.
//

#import "QYCLA_MyCoinModel.h"

@implementation QYCLA_MyCoinModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass{
    return @{@"pay_way_list" : [YZEPayWayListModel class]};
}

@end

@implementation YZEPayWayListModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass{
    return @{@"goods_list" : [YZEPayWayGoodListModel class]};
}


@end


@implementation YZEPayWayGoodListModel


+ (NSDictionary<NSString *,id> *)modelCustomPropertyMapper{
    return @{@"ID":@"id"};
}

@end




@implementation YZEMyCoinComboModel


@end


