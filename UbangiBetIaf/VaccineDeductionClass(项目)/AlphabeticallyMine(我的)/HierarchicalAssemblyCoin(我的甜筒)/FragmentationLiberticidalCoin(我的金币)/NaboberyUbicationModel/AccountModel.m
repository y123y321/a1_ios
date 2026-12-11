//
//  AccountModel.m
//  QYPUCT
//
//  Created by panda on 17/7/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "AccountModel.h"

@implementation AccountModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("withdrawTypes") : [WithdrawTypesModel class]};
}
@end

@implementation WithdrawTypesModel
+ (NSDictionary<NSString *,id> *)modelCustomPropertyMapper{
    return @{@"withdraw_id":@"id"};
}
@end

