//
//  QYCLA_LiveJungleBagVM.h
//  QYPUCT
//
//  Created by wqw on 2022/4/19.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "QYCLA_LiveJungleBagModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LiveJungleBagVM : NSObject


+ (void)qyFunc_openLuckyBagWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_openLuckyBagLogWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_luckyBagConfigWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;



@end

NS_ASSUME_NONNULL_END
