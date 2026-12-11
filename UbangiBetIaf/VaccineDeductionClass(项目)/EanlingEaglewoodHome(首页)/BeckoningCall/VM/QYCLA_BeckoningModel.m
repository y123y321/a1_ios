//
//  QYCLA_BeckoningModel.m
//  QYPUCT
//
//  Created by wqw on 2022/3/30.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BeckoningModel.h"

@implementation QYCLA_BeckoningModel

@end

@implementation QYCLA_XdlmCardModel

@end

@implementation QYCLA_XdlmCardConfigModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"price":[QYCLA_XdlmCardPirceModel class]};
}

@end

@implementation QYCLA_XdlmCardPirceModel

@end


@implementation QYCLA_XdlmCardOrderModel

@end


