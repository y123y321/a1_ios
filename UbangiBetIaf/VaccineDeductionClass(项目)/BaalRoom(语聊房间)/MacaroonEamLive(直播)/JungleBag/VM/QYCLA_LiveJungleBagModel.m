//
//  QYCLA_LiveJungleBagModel.m
//  QYPUCT
//
//  Created by wqw on 2022/4/21.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_LiveJungleBagModel.h"

@implementation QYCLA_LiveJungleBagModel

@end


@implementation QYCLA_JungleGiftDetailModel

@end

@implementation QYCLA_JungleBagLogModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"user_jungle_star_log_detail" : [QYCLA_JungleGiftDetailModel class]};
}

@end



@implementation QYCLA_JungleBagConfigModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"pool_conf" : [QYCLA_JungleGiftDetailModel class],@"exchange_conf":[QYCLA_JungleGiftDetailModel class]};
}

@end


