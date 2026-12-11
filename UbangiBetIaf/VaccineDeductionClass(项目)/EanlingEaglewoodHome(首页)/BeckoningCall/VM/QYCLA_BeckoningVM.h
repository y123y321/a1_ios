//
//  QYCLA_BeckoningVM.h
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "QYCLA_BeckoningModel.h"


NS_ASSUME_NONNULL_BEGIN



@class QYCLA_XdlmCardOrderModel;


@interface QYCLA_BeckoningVM : NSObject

///  心跳
+ (void)qyFunc_xdlmHeartbeatWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler;




///  卡片数组
+ (void)qyFunc_xdlmCardListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

///  卡片配置
+ (void)qyFunc_xdlmCardConfigWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

///  支付卡片
+ (void)qyFunc_xdlmMatchPayWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

///  取消订单
+ (void)qyFunc_xdlmCancelOrderWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler;

/// 继续匹配
+ (void)qyFunc_xdlmContinueMatchWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler;


/// 接受订单
+ (void)qyFunc_xdlmAcceptOrderWithOrder:(QYCLA_XdlmCardOrderModel *)orderModel qySucHandler:(void (^)(id responseObject))qySucHandler otherCodeHandler:(void (^)(id responseObject))otherCodeHandler;

/// 挂断通话
+ (void)qyFunc_xdlmHangUpWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler;


/// 换一位小耳朵
+ (void)qyFunc_xdlmChangeTechWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler;

/// 续费订单时长
+ (void)qyFunc_xdlmRenewalWithOrderid:(NSString *)order_id isChange:(BOOL)ischange qySucHandler:(void (^)(id responseObject))qySucHandler;

/// 再来一单
+ (void)qyFunc_xdlmAgainOrderWithOrderid:(NSString *)order_id isChange:(BOOL)ischange qySucHandler:(void (^)(id responseObject))qySucHandler;
	

@end

NS_ASSUME_NONNULL_END
