//
//  KSudGameTool.m
//  QYPUCT
//
//  Created by wqw on 2022/5/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "KSudGameTool.h"
#import <SudMGP/SudMGP.h>
#import <SudMGP/ISudAPPD.h>

#define MG_ID_BUMPER           1461227817776713818L //游戏ID:碰碰我最强
#define MG_ID_KNIFE            1461228379255603251L //游戏ID:飞镖达人
#define MG_ID_DRAW_AND_GUESS   1461228410184400899L //游戏ID:你画我猜
#define MG_ID_GOBANG           1461297734886621238L //游戏ID:五子棋
#define MG_ID_LUDO             1468180338417074177L //游戏ID:飞行棋
#define MG_ID_REVERSI          1461297789198663710L //游戏ID:黑白棋
#define MG_ID_SKATING          1468090257126719572L //游戏ID:短道速滑
#define MG_ID_ROLL             1468434637562912769L //游戏ID:数字转轮
#define MG_ID_RSP              1468434723902660610L //游戏ID:石头剪刀布
#define MG_ID_NUMBER_BOMB      1468091457989509190L //游戏ID:数字炸弹


#import "QYCLA_YZEUIKit.h"


@implementation KSudGameTool


+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    static KSudGameTool *instance = nil;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
    });
    return instance;
}

+ (id)allocWithZone:(struct _NSZone *)zone {
    return [self sharedInstance];
}

- (void)initSudSDK:(void (^)(void))sucBlock{
    [SudMGP initSDK:kAppid appKey:kAppKey isTestEnv:kIsTest listener:^(int retCode, const NSString * _Nonnull retMsg) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (retCode == 0) {
                if (sucBlock) {
                    sucBlock();
                }
            } else {
                /// 初始化失败, 可根据业务重试
                NSLog(@"ISudFSMMG:initGameSDKWithAppID:初始化sdk失败 :%@",retMsg);
            }
        });
    }];
}



///// 这个需要释放，否则内存泄漏
//- (int64_t *)getGameIds {
//    int64_t gameMgIdArray[] = {MG_ID_BUMPER, MG_ID_KNIFE, MG_ID_DRAW_AND_GUESS, MG_ID_GOBANG, MG_ID_LUDO, MG_ID_REVERSI, MG_ID_SKATING, MG_ID_ROLL, MG_ID_RSP, MG_ID_NUMBER_BOMB};
//    NSInteger size = 10 * sizeof(int64_t);
//    int64_t * result = malloc(size);
//    memcpy(result, gameMgIdArray, size);
//    return result;
//}


+ (NSDictionary *)getErrorMap {
    return  @{
        // 通用错误
        @"100000" : @"通用错误",
        @"100001" : @"http 缺失code 参数",
        @"100002" : @"http 缺失roomID 参数",
        @"100003" : @"http 缺失appID 参数",
        @"100004" : @"http 缺失openID 参数",
        @"100005" : @"code 效验失败或者过期",
        @"100006" : @"sdk 请求错误",
        @"100007" : @"sdk 参数错误",
        @"100008" : @"数据库查询错误",
        @"100009" : @"数据库插入错误",
        @"100010" : @"数据库修改错误",
        // 业务错误
        @"100100" : @"登陆错误",
        @"100200" : @"加入房间错误",
        @"100201" : @"战斗时房间不能加入",
        @"100202" : @"房间人数已满",
        @"100203" : @"重复加入",
        @"100204" : @"位置上有人",
        @"100300" : @"退出错误",
        @"100301" : @"不在游戏位",
        @"100302" : @"准备或游戏状态不能退出",
        @"100400" : @"准备错误",
        @"100401" : @"取消准备错误",
        @"100500" : @"开始游戏错误",
        @"100501" : @"游戏已开始",
        @"100502" : @"队长才能开始游戏",
        @"100503" : @"有人未准备",
        @"100504" : @"开始游戏的人数不足",
        @"100600" : @"踢人错误",
        @"100601" : @"队长才能踢人",
        @"100602" : @"战斗房间不能踢人",
        @"100700" : @"换队长错误",
        @"100800" : @"逃跑错误",
        @"100801" : @"逃跑时游戏已结束",
        @"100802" : @"逃跑时玩家已不在游戏中",
        @"100900" : @"解散错误",
        @"100901" : @"解散时游戏已结束",
        @"100902" : @"队长才能解散",
    };
}















#pragma mark - 接口请求

+ (void)requsetNewCode:(void (^)(id responseObject))qySucHandler {
    [[QYCLA_RequestManager shareInstance] qyFunc_requestWithPath:@"game/Sud/code" pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

+ (void)changeRoomGameWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    [[QYCLA_RequestManager shareInstance] qyFunc_requestWithPath:@"game/Sud/changeRoom" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
        if ([responseObject[@"d"] objectForKey:KQYRMPushData]) {
            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:responseObject[@"d"][KQYRMPushData] groupId:parameters[@"room_id"]];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

+ (void)requsetGameConfig:(void (^)(id responseObject))qySucHandler {
    [[QYCLA_RequestManager shareInstance] qyFunc_requestWithPath:@"game/Sud/config" pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


@end


@implementation KSudGameModel



@end
