//
//  LeveLModel.m
//  QYPUCT
//
//  Created by panda on 13/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "LeveLModel.h"

@implementation LeveLModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass{
    return @{@"ornaments" : [OrnamentsModel class]};
}


@end

@implementation OrnamentsModel


@end
