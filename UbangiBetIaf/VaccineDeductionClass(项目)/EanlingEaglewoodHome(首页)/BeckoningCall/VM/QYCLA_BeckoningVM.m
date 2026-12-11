//
//  QYCLA_BeckoningVM.m
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BeckoningVM.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_BeckoningCallView.h"
#import "AppDelegate.h"
#import "QYCLA_VoiceRoomTool.h"

@implementation QYCLA_BeckoningVM

///  心跳
+ (void)qyFunc_xdlmHeartbeatWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/voiceCallHeartbeat" pamameters:@{@"order_id":order_id} qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}





///  卡片数组
+ (void)qyFunc_xdlmCardListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/heartbeatCard" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}

///  卡片配置
+ (void)qyFunc_xdlmCardConfigWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/config" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}


///  支付卡片
+ (void)qyFunc_xdlmMatchPayWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/matchTechnician" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


///  取消订单
+ (void)qyFunc_xdlmCancelOrderWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/cancelOrder" pamameters:@{@"order_id":order_id} qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


/// 继续匹配
+ (void)qyFunc_xdlmContinueMatchWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/continueMatch" pamameters:@{@"order_id":order_id} qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


/// 接受订单
+ (void)qyFunc_xdlmAcceptOrderWithOrder:(QYCLA_XdlmCardOrderModel *)orderModel qySucHandler:(void (^)(id responseObject))qySucHandler otherCodeHandler:(void (^)(id responseObject))otherCodeHandler{
    if (JPSEInstance.qyParm_suspensionView != nil && JPSEInstance.qyParm_currentSuspensionId.isNotBlank) {
        if (QYCLA_JPSuspensionEntrance.sharedInstance.inVoice) {
            [Toast showTipsViewWithString:@"当前正在语音通话，需要先挂断再进行哦~"];
            return;
        }
    }
    if (JPSEInstance.qyParm_currentSuspensionId.isNotBlank) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"接单需要离开房间，是否离开" leftTitle:@"取消" rightRititle:@"离开" rightAction:^{
            [QYCLA_VoiceRoomTool qyFunc_closeSuspensionWithSuccessHandler:^{
                [QYCLA_BeckoningVM qyFunc_xdlmAcceptOrderWithOrderRequest:orderModel qySucHandler:qySucHandler otherCodeHandler:otherCodeHandler];
            }];
        }];
        return;
    }

    [QYCLA_BeckoningVM qyFunc_xdlmAcceptOrderWithOrderRequest:orderModel qySucHandler:qySucHandler otherCodeHandler:otherCodeHandler];

}

+ (void)qyFunc_xdlmAcceptOrderWithOrderRequest:(QYCLA_XdlmCardOrderModel *)orderModel qySucHandler:(void (^)(id responseObject))qySucHandler otherCodeHandler:(void (^)(id responseObject))otherCodeHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/acceptOrder" pamameters:@{@"order_id":orderModel.release_order_id} qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
//        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
            
            QYCLA_XdlmCardConfigModel *confmodel = [QYCLA_XdlmCardConfigModel yy_modelWithDictionary:responseObject[@"d"]];
            
            QYCLA_BeckoningCallView *view = [QYCLA_BeckoningCallView new];
            view.isXdlm = [confmodel.order_type isEqualToString:@"normal"];
            view.configModel = confmodel;
            view.frame = CGRectMake(0, kHeight, kWidth, kHeight);
            
            AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
            [delegate.window addSubview:view];

            [UIView animateWithDuration:0.2 animations:^{
                view.mj_y = 0;
            }];
            view.order_id = orderModel.release_order_id;
            QYCLA_UserModel *user = [QYCLA_UserModel yy_modelWithJSON:[orderModel yy_modelToJSONString]];
            [view sucMatch:user];

//        });
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        if (otherCodeHandler) {
            otherCodeHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];

}

/// 挂断通话
+ (void)qyFunc_xdlmHangUpWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/hangUp" pamameters:@{@"order_id":order_id} qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


/// 换一位小耳朵
+ (void)qyFunc_xdlmChangeTechWithOrderid:(NSString *)order_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/changeTechnician" pamameters:@{@"order_id":order_id} qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

/// 续费订单时长
+ (void)qyFunc_xdlmRenewalWithOrderid:(NSString *)order_id isChange:(BOOL)ischange qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/renewalVoiceCall" pamameters:@{@"order_id":order_id,@"exchange_coin_flg":ischange?@"Y":@"N"} qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

/// 再来一单
+ (void)qyFunc_xdlmAgainOrderWithOrderid:(NSString *)order_id isChange:(BOOL)ischange qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/heartbeatorder/againOrder" pamameters:@{@"order_id":order_id,@"exchange_coin_flg":ischange?@"Y":@"N"} qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


@end
