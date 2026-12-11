//
//  QYCLA_LiveJungleBagVM.m
//  QYPUCT
//
//  Created by wqw on 2022/4/19.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_LiveJungleBagVM.h"
#import "QYCLA_YZEUIKit.h"

@implementation QYCLA_LiveJungleBagVM





+ (void)qyFunc_openLuckyBagWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"room/live/openLuckyBag" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
        if ([responseObject[@"d"] objectForKey:@"jungle_push_data"]) {
            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:responseObject[@"d"][@"jungle_push_data"] groupId:responseObject[@"d"][@"jungle_push_data"][@"data"][@"room_id"]];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


+ (void)qyFunc_openLuckyBagLogWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"room/live/openLuckyBagLog" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}

+ (void)qyFunc_luckyBagConfigWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"room/live/luckyBagConfig" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}


@end
