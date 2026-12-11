//
//  QYRoomSudGameVC.m
//  QYPUCT
//
//  Created by wqw on 2022/5/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYRoomSudGameVC.h"
#import "KSudGameTool.h"
#import "WHC_AutoLayout.h"

/// SudMGPSDK
#import <SudMGP/ISudFSMMG.h>
#import <SudMGP/ISudFSTAPP.h>
#import <SudMGP/SudMGP.h>
#import <SudMGP/ISudFSMStateHandle.h>
#import <SudMGP/ISudCfg.h>

#pragma mark - 通用状态-玩家
/// 加入状态
static NSString* MG_COMMON_PLAYER_IN        = @"mg_common_player_in";
/// 准备状态
static NSString* MG_COMMON_PLAYER_READY     = @"mg_common_player_ready";
/// 队长状态
static NSString* MG_COMMON_PLAYER_CAPTAIN   = @"mg_common_player_captain";
/// 游戏状态
static NSString* MG_COMMON_PLAYER_PLAYING   = @"mg_common_player_playing";


@interface QYRoomSudGameVC () <ISudFSMMG>
@property (nonatomic, strong) id<ISudFSTAPP>        fsmAPP2MG;


#pragma mark =======一些需要记录的状态=======
/// 当前用户的游戏id
@property (nonatomic, copy)   NSString *            currentPlayerUserId;
/// 错误码表
@property (nonatomic, strong) NSDictionary *        errorMap;


@end

@implementation QYRoomSudGameVC


- (instancetype)init
{
    self = [super init];
    if (self) {
        self.currentPlayerUserId = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
        [[SudMGP getCfg]setShowLoadingGameBg:false];
    }
    return self;
}

- (void)gamePlay {
    [self.fsmAPP2MG playMG];
}
- (void)gamePause {
    [self.fsmAPP2MG pauseMG];
}



//- (void)viewDidLoad {
//    [super viewDidLoad];
//
//    /// 错误码表初始化
////    self.errorMap = [Common getErrorMap];
//    /// 登录的时候也传了UUID
//    self.currentPlayerUserId = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
////    self.code = @"eadb9d0b249b1f64f871b1235dd0a59a5263e4d448b1b40a01639bdfcf543d2d7f0077e3f85bf92a7ed2a1877ba9d5db29696501afe3e2308d62906e60339e3d";
//
//    /// 登录到接入方服务器
////    [Common loginWithUserId:self.currentPlayerUserId resultCallbckBlock:^(NSString * _Nonnull code, NSError * _Nonnull error, int retCode) {
////        if (retCode == 0) {
////            self.code = code;
////            [self gameSetup];
////        }else {
////            NSLog(@"ISudFSMMG:loginWithUserId:登录到接入方服务器失败:%@",error);
////        }
////    }];
//
//
//    UIButton *butr = [UIButton new];
//    butr.backgroundColor = KQYRMRedColor;
//    [self.view addSubview:butr];
//    butr.whc_SizeWH(30).whc_RightSpace(0).whc_TopSpace(100);
//    [butr addTarget:self action:@selector(clickClose) forControlEvents:UIControlEventTouchUpInside];
//}

- (void)clickClose {
    [self destroyMG];
}


- (void)setMgId:(NSString *)mgId{
    _mgId = mgId;
    [self gameSetup];
    
//    [SudMGP getMGList:^(int retCode, const NSString * _Nonnull retMsg, const NSString * _Nonnull dataJson) {
//
//    }];
}

- (void)gameSetup {

    ///初始化游戏sdk
    [self initGameID:(int64_t)self.mgId.integerValue];//gameMgIdArray[0]];
    
    /// 子视图设置
//    [self subViewSetup];
    
    /// 加入游戏
//    [self notifySelfInState:YES seatIndex:-1];
}

- (void)gameUnsetup {
    [self destroyMG];
//    [self subViewUnSetup];
}

- (void)initGameID:(int64_t)mgID {
    [self loadMG:self.currentPlayerUserId roomId:self.roomId code:self.code mgId:mgID language:@"zh-CN" fsmMG:self rootView:self];
}


/// 销毁MG
- (void)destroyMG {
    [self.fsmAPP2MG destroyMG];
}

/// 加载游戏MG
/// @param userId 用户唯一ID
/// @param roomId 房间ID
/// @param code 游戏登录code
/// @param mgId 游戏ID
/// @param language 支持简体"zh-CN "    繁体"zh-TW"    英语"en-US"   马来"ms-MY"
/// @param fsmMG 控制器
/// @param rootView 游戏根视图
- (void)loadMG: (NSString *)userId roomId: (NSString *)roomId code: (NSString *)code mgId: (int64_t) mgId language: (NSString *)language fsmMG:(id)fsmMG rootView: (UIView*)rootView {
    self.fsmAPP2MG = [SudMGP loadMG:userId roomId:roomId code:code mgId:mgId language:language fsmMG:fsmMG rootView:rootView];
}

/// 更新code
/// @param code 新的code
- (void)updateGameCode:(NSString *)code {
    [self.fsmAPP2MG updateCode:code listener:^(int retCode, const NSString *retMsg, const NSString *dataJson) {
        NSLog(@"ISudFSMMG:updateGameCode retCode=%@ retMsg=%@ dataJson=%@", @(retCode), retMsg, dataJson);
    }];
}




#pragma mark =======ISudFSMMG Delegate=======


/**
 * 获取游戏View信息   游戏布局
 * @param handle 回调句柄
 * @param dataJson {}
 */
-(void)onGetGameViewInfo:(id<ISudFSMStateHandle>)handle dataJson:(NSString*)dataJson {
    CGRect rect = [[UIScreen mainScreen] bounds];
    CGFloat scale = [[UIScreen mainScreen] nativeScale];

    
    CGFloat top = KQYRM_ScaleWidth((self.isLive?273:189)-44) + KQYRMSafeAreaTopHeight - 25;
    CGFloat bot = KQYRM_ScaleWidth((self.isLive?67:114)+79 -34) + KQYRMSafeAreaBottomHeight;
    
    CGFloat width = rect.size.width * scale;
    CGFloat height = rect.size.height * scale;
    NSDictionary *rectDict = [NSDictionary dictionaryWithObjectsAndKeys:@(top* scale), @"top", @(0), @"left", @(bot* scale), @"bottom", @(0), @"right", nil];
    
    NSDictionary *viewDict = [NSDictionary dictionaryWithObjectsAndKeys:@(width), @"width", @(height), @"height", nil];
    NSDictionary *dataDict = [NSDictionary dictionaryWithObjectsAndKeys:@(0), @"ret_code", @"return form APP onGetGameViewInfo", @"ret_msg", viewDict, @"view_size", rectDict, @"view_game_rect", nil];
    /// 回调
    [handle success:[dataDict yy_modelToJSONString]];
}

/**
 * 获取游戏配置
 * @param handle 回调句柄
 * @param dataJson {}
 * 具体配置参考文档：https://github.com/SudTechnology/sud-mgp-doc/blob/main/Client/API/ISudFSMMG/onGetGameCfg.md
 */
-(void)onGetGameCfg:(id<ISudFSMStateHandle>)handle dataJson:(NSString*)dataJson {
    NSDictionary * uidic =   @{@"ping":@{@"hide":@(true)},
                            @"version":@{@"hide":@(true)},
                               @"level":@{@"hide":@(true)}};
    //,@"game_bg":@{@"hide":@(true)}};
    
    NSDictionary * dic =     @{@"gameMode": @(1),
                              @"gameCPU": @(0),
                              @"gameSoundControl": @(0),
                              @"gameSoundVolume": @(50),
                              @"ui": uidic,
                              @"ret_code": @(0),
                              @"ret_msg": @"success"};
;
    [handle success:[dic yy_modelToJSONString]];
}



/**
 * 游戏日志
 */
-(void)onGameLog:(NSString*)dataJson {
    return;
    NSLog(@"ISudFSMMG:onGameLog:%@", dataJson);
    NSDictionary * dic = [NSDictionary qyFunc_modelWithJson:dataJson];
    NSString * msg_string = [dic objectForKey:@"msg"];
    if (!msg_string) {
        return;
    }
    NSLog(@"日志%@",msg_string);
//    NSDictionary * msg = [Common turnStringToDictionary:msg_string];
//    [self handleRetCode:[NSString stringWithFormat:@"%@",[msg objectForKey:@"resultCode"]] errorMsg:[msg objectForKey:@"msg"]];
}

/**
 * 游戏开始
 */
-(void)onGameStarted {
//    NSLog(@"ISudFSMMG:onGameStarted:游戏开始");
//    NSLog(@"%@", [self.fsmAPP2MG getPlayerState:self.currentPlayerUserId state:MG_COMMON_PLAYER_IN]);
//    NSLog(@"%@", [self.fsmAPP2MG getPlayerState:self.currentPlayerUserId state:MG_COMMON_PLAYER_IN]);
}

/**
 * 游戏销毁
 */
-(void) onGameDestroyed {
    NSLog(@"ISudFSMMG:onGameDestroyed:游戏开始");
}

/**
 * Code过期
 * @param dataJson {"code":"value"}
 */
-(void)onExpireCode:(id<ISudFSMStateHandle>)handle dataJson:(NSString*)dataJson {
    // 请求业务服务器刷新令牌
    /// TODO: Code更新

    MJWeakSelf
    [KSudGameTool requsetNewCode:^(id  _Nonnull responseObject) {
        [weakSelf updateGameCode:responseObject[@"code"]];
    }];
    
//     回调结果
    NSDictionary *dict = [NSDictionary dictionaryWithObjectsAndKeys:@(0), @"ret_code", @"success", @"ret_msg", nil];
    [handle success:[dict yy_modelToJSONString]];
}




/**
 * 游戏状态变化
 * @param handle 回调句柄
 * @param state 游戏状态
 * @param dataJson 回调json
 */
-(void)onGameStateChange:(id<ISudFSMStateHandle>) handle state:(NSString*) state dataJson:(NSString*) dataJson {
#if 1
    /// 输出到公屏
    NSString * fullString = [NSString stringWithFormat:@"state:%@-dataJson:%@", state, dataJson];
    NSMutableAttributedString * content = [[NSMutableAttributedString alloc]initWithString:fullString];
//    [self.publicMessageView insertCellWithAttributeString:content];
#endif
    
//    if ([state isEqualToString:MG_COMMON_PUBLIC_MESSAGE]) {
//        NSLog(@"ISudFSMMG:onGameStateChange:游戏->APP:公屏消息");
//        /// 处理公屏消息
//        [self handlePublicMessage:dataJson];
//    } else if ([state isEqualToString:MG_COMMON_KEY_WORD_TO_HIT]) {
//        NSDictionary *dic = [Common turnStringToDictionary:dataJson];
//        NSString *word = [dic objectForKey:@"word"];
//        NSLog(@"ISudFSMMG:onGameStateChange:游戏->APP:你画我猜关键词获取:%@",word);
//        /// 记录你画我猜关键字
//        self.DrawSomethingKeyWord = word;
//        if (word == (id) [NSNull null] || [word isEqualToString:@""]) {
//            /// 隐藏命中按钮
//            self.hitButton.alpha = 0;
//            /// 关闭公屏关键词hit状态
//            self.keyWordHiting = NO;
//            [self.audioCapture stopCapture];
//        } else {
//            /// 添加命中按钮
//            self.hitButton.alpha = 1;
//            /// 开启公屏关键词hit状态
//            self.keyWordHiting = YES;
//            /// 语音采集
//            [self startCaptureAudioToASR];
//        }
//    }else if ([state isEqualToString:MG_COMMON_GAME_SETTLE]) {
//        /// 游戏结算状态
//        /// TODO: 接入方可解析JSON做相应展示
//    }else if ([state isEqualToString:MG_COMMON_SELF_CLICK_JOIN_BTN]) {
//        /// TODO: 接入方业务逻辑添加
//        /// 加入游戏（加入游戏按钮点击）
//        NSDictionary *dic = [Common turnStringToDictionary:dataJson];
//        int seatIndex = -1;
//        if ([dic objectForKey:@"seatIndex"]) {
//            seatIndex = [[dic objectForKey:@"seatIndex"] intValue];
//        }
//        if (seatIndex == -1) {
//            NSLog(@"来自加入按钮%d",seatIndex);
//        }else {
//            NSLog(@"来自麦位+入%d",seatIndex);
//        }
//        [self handleSelfInJoinEventSeatIndex:seatIndex];
//    }else if ([state isEqualToString:MG_COMMON_SELF_CLICK_CANCEL_JOIN_BTN]) {
//        /// TODO: 接入方业务逻辑添加
//        /// 取消加入游戏（退出游戏按钮点击）
//        [self handleSelfInExitEvent];
//    }else if ([state isEqualToString:MG_COMMON_SELF_CLICK_READY_BTN]) {
//        /// TODO: 接入方业务逻辑添加
//        /// 准备（准备按钮点击）
//        [self handleSelfReadyEvent];
//    }else if ([state isEqualToString:MG_COMMON_SELF_CLICK_CANCEL_READY_BTN]) {
//        /// TODO: 接入方业务逻辑添加
//        /// 取消准备（取消准备按钮点击）
//        [self handleSelfCancelReadyEvent];
//    }else if ([state isEqualToString:MG_COMMON_SELF_CLICK_START_BTN]) {
//        /// TODO: 接入方业务逻辑添加
//        /// 开始游戏（开始游戏按钮点击）
//        [self handleGameStartEvent];
//    }else if ([state isEqualToString:MG_COMMON_SELF_CLICK_GAME_SETTLE_CLOSE_BTN]) {
//        /// TODO: 接入方业务逻辑添加
//        /// 结算界面关闭按钮点击状态
//        NSLog(@"ISudFSMMG:onGameStateChange:结算界面关闭按钮点击");
//    }else if ([state isEqualToString:MG_COMMON_SELF_CLICK_GAME_SETTLE_AGAIN_BTN]) {
//        /// TODO: 接入方业务逻辑添加
//        /// 结算界面再来一局按钮点击状态
//        NSLog(@"ISudFSMMG:onGameStateChange:结算界面再来一局按钮点击状态");
//    }else {
//        /// 其他状态
//        NSLog(@"ISudFSMMG:onGameStateChange:游戏->APP:state:%@",MG_COMMON_PUBLIC_MESSAGE);
//    }
}

/**
 * 游戏玩家状态变化
 * @param handle 回调句柄
 * @param userId 用户id
 * @param state  玩家状态
 * @param dataJson 回调JSON
 */
-(void)onPlayerStateChange:(nullable id<ISudFSMStateHandle>) handle userId:(NSString*) userId state:(NSString*) state dataJson:(NSString*) dataJson {
    NSLog(@"ISudFSMMG:onPlayerStateChange:游戏->APP:游戏玩家状态变化:userId: %@ --state: %@ --dataJson: %@", userId, state, dataJson);
    
//#if 1
//    /// 输出到公屏
//    NSString * fullString = [NSString stringWithFormat:@"userId:%@-state:%@-dataJson:%@", userId, state, dataJson];
//    NSMutableAttributedString * content = [[NSMutableAttributedString alloc]initWithString:fullString];
//    [self.publicMessageView insertCellWithAttributeString:content];
//#endif
//    /// 状态解析
    NSString *dataStr = @"";
    if ([state isEqualToString:MG_COMMON_PLAYER_IN]) {
        dataStr = @"玩家: 加入状态";
        [self handleState_MG_COMMON_PLAYER_IN_WithUserId:userId dataJson:dataJson];
    } else if ([state isEqualToString:MG_COMMON_PLAYER_READY]) {
//        dataStr = @"玩家: 准备状态";
//        [self handleState_MG_COMMON_PLAYER_READY_WithUserId:userId dataJson:dataJson];
//    } else if ([state isEqualToString:MG_COMMON_PLAYER_CAPTAIN]) {
//        dataStr = @"玩家: 队长状态";
//        [self handleState_MG_COMMON_PLAYER_CAPTAIN_WithUserId:userId dataJson:dataJson];
//    } else if ([state isEqualToString:MG_COMMON_PLAYER_PLAYING]) {
//        dataStr = @"玩家: 游戏状态";
//        [self handleState_MG_COMMON_PLAYER_PLAYING_WithUserId:userId dataJson:dataJson];
//    } else if ([state isEqualToString:MG_DG_SELECTING]) {
//        dataStr = @"你画我猜 玩家: 选词中";
//        [self handleState_MG_DG_SELECTING_WithUserId:userId dataJson:dataJson];
//    } else if ([state isEqualToString:MG_DG_PAINTING]) {
//        dataStr = @"你画我猜 玩家: 作画中";
//        [self handleState_MG_DG_PAINTING_WithUserId:userId dataJson:dataJson];
//    } else if ([state isEqualToString:MG_DG_ERRORANSWER]) {
//        dataStr = @"你画我猜 玩家: 错误答";
//        [self handleState_MG_DG_ERRORANSWER_WithUserId:userId dataJson:dataJson];
//    } else if ([state isEqualToString:MG_DG_TOTALSCORE]) {
//        dataStr = @"你画我猜 玩家: 总积分";
//        [self handleState_MG_DG_TOTALSCORE_WithUserId:userId dataJson:dataJson];
//    } else if ([state isEqualToString:MG_DG_SCORE]) {
//        dataStr = @"你画我猜 玩家: 本次积分";
//        [self handleState_MG_DG_SCORE_WithUserId:userId dataJson:dataJson];
//    }else {
//        NSLog(@"ISudFSMMG:onPlayerStateChange:未做解析状态:%@", MG_DG_SCORE);
    }
//    NSLog(@"ISudFSMMG:onPlayerStateChange:dataStr:%@", dataStr);
    /// 回调
    NSDictionary *dict = [NSDictionary dictionaryWithObjectsAndKeys:@(0), @"ret_code", @"return form APP onPlayerStateChange", @"ret_msg", nil];
    [handle success:[dict yy_modelToJSONString]];
}






#pragma mark =======处理公屏消息=======
/// 处理公屏消息
/// @param json 公屏消息JSON
- (void)handlePublicMessage:(NSString *)json {
    if (!json) {
        return;
    }
//    NSDictionary * dic = [Common turnStringToDictionary:json];
//    NSLog(@"handlePublicMessage%@",dic);
//    if (!dic) {
//        NSLog(@"ISudFSMMG:handlePublicMessage error dic:%@",dic);
//    }
//    NSMutableAttributedString * result = [[NSMutableAttributedString alloc] init];
//    NSArray * array = [dic objectForKey:@"msg"];
//    if (![array respondsToSelector:@selector(objectAtIndex:)]) {
//        /// 格式不符合
//        return;
//    }
//    for (int i = 0; i < array.count; i ++) {
//        NSDictionary * msgDic = array[i];
//        if ([[msgDic objectForKey:@"phrase"] intValue] == 2) {
//            NSDictionary * userDic = [msgDic objectForKey:@"user"];
//            NSString * userName = [userDic objectForKey:@"name"];
//            NSString * color = [userDic objectForKey:@"color"];
//            [result appendAttributedString:[Common getAttributedStringWithString:userName color:color]];
//        }else if ([[msgDic objectForKey:@"phrase"] intValue] == 1) {
//            NSDictionary * textDic = [msgDic objectForKey:@"text"];
//            NSString * textString = [textDic objectForKey:self.language];
//            NSMutableAttributedString * attributedString = [[NSMutableAttributedString alloc]initWithString:textString];
//            [result appendAttributedString:attributedString];
//        }
//    }
    /// 插入公屏消息
//    [self.publicMessageView insertCellWithAttributeString:result];
}
//#pragma mark =======APP->游戏状态处理=======
///// 状态通知（app to mg）
///// @param state 状态名称
///// @param dataJson 需传递的json
//- (void)notifyStateChange:(NSString *) state dataJson:(NSString*) dataJson {
//    [self.fsmAPP2MG notifyStateChange:state dataJson:dataJson listener:^(int retCode, const NSString *retMsg, const NSString *dataJson) {
//        NSLog(@"ISudFSMMG:notifyStateChange:retCode=%@ retMsg=%@ dataJson=%@", @(retCode), retMsg, dataJson);
//    }];
//}


- (NSDictionary *)yy_dictionaryWithJSON:(id)json {
    if (!json || json == (id)kCFNull) return nil;
    NSDictionary *dic = nil;
    NSData *jsonData = nil;
    if ([json isKindOfClass:[NSDictionary class]]) {
        dic = json;
    } else if ([json isKindOfClass:[NSString class]]) {
        jsonData = [(NSString *)json dataUsingEncoding : NSUTF8StringEncoding];
    } else if ([json isKindOfClass:[NSData class]]) {
        jsonData = json;
    }
    if (jsonData) {
        dic = [NSJSONSerialization JSONObjectWithData:jsonData options:kNilOptions error:NULL];
        if (![dic isKindOfClass:[NSDictionary class]]) dic = nil;
    }
    return dic;
}


#pragma mark =======游戏->APP状态处理=======
- (void)handleState_MG_COMMON_PLAYER_IN_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
    
    NSDictionary * dic = [self yy_dictionaryWithJSON:dataJson];
    /// 加入状态：YES加入，NO退出
    BOOL isIn = NO;
    if (dic) {
        NSInteger retCode = [[dic objectForKey:@"retCode"] integerValue];
        if (retCode != 0) {
            [QYCLA_Toast showTipsViewWithString:[NSString stringWithFormat:@"出错%@,%@",[dic objectForKey:@"msg"],[dic objectForKey:@"retCode"]]];
//            [self handleRetCode:[NSString stringWithFormat:@"%ld",(long)retCode] errorMsg:MG_COMMON_PLAYER_IN];
            return;
        }
        isIn = [[dic objectForKey:@"isIn"] boolValue];
    }
    if ([self.currentPlayerUserId isEqual: userId]) {
        [QYCLA_MGJRouter openURL:@"sudGame_scrollEnabled" withUserInfo:@{@"scroll" : @(!isIn)} completion:nil];
    }


//    if (isIn) {
//        /// 是否是当前用户的userid
//        BOOL isCurrent = NO;
//        if ([self.currentPlayerUserId isEqual: userId]) {
//            isCurrent = YES;
//        }
//        /// 加入麦位,只要是用户就加入id，内部做去重
//        [self.seatView insertSeatWithUserId:userId currentUser:isCurrent];
//        /// 玩家加入
//        [self.seatView setUserId:userId seatState:SeatState_prepare];
//    }else {
//        /// 离开麦位
//        [self.seatView removeSeatWithUserId:userId];
//    }
}

//- (void)handleState_MG_COMMON_PLAYER_READY_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
//    /// 玩家是否准备,YES:已准备，NO:未准备
//    BOOL isReady = NO;
//    NSDictionary * dic = [Common turnStringToDictionary:dataJson];
//    if (dic) {
//        NSInteger retCode = [[dic objectForKey:@"retCode"] integerValue];
//        if (retCode != 0) {
//            [self handleRetCode:[NSString stringWithFormat:@"%ld",(long)retCode] errorMsg:MG_COMMON_PLAYER_READY];
//            return;
//        }
//        isReady = [[dic objectForKey:@"isReady"] boolValue];
//    }
//    if (isReady) {
//        [self.seatView setUserId:userId seatState:SeatState_prepared];
//    }else {
//        [self.seatView setUserId:userId seatState:SeatState_prepare];
//    }
//}
//
//- (void)handleState_MG_COMMON_PLAYER_CAPTAIN_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
//    /// 是否是队长：YES：是队长 NO：不是队长
//    BOOL isCaptain = NO;
//    NSDictionary * dic = [Common turnStringToDictionary:dataJson];
//    if (dic) {
//        /// 错误处理
//        NSInteger retCode = [[dic objectForKey:@"retCode"] integerValue];
//        if (retCode != 0) {
//            [self handleRetCode:[NSString stringWithFormat:@"%ld",(long)retCode] errorMsg:MG_COMMON_PLAYER_CAPTAIN];
//            return;
//        }
//
//        isCaptain = [[dic objectForKey:@"isCaptain"] boolValue];
//    }
//
//    /// 设置队长状态，需要修改麦位状态
//    [self.seatView setUserId:userId isCaptain:isCaptain];
//}
//
//- (void)handleState_MG_COMMON_PLAYER_PLAYING_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
//    /// 是否正在游戏中
//    BOOL isPlaying = NO;
//    NSDictionary * dic = [Common turnStringToDictionary:dataJson];
//    if (dic) {
//        /// 错误处理
//        NSInteger retCode = [[dic objectForKey:@"retCode"] integerValue];
//        if (retCode != 0) {
//            [self handleRetCode:[NSString stringWithFormat:@"%ld",(long)retCode] errorMsg:MG_COMMON_PLAYER_PLAYING];
//            return;
//        }
//
//        isPlaying = [[dic objectForKey:@"isPlaying"] boolValue];
//    }
//    if (isPlaying) {
//        [self.seatView setUserId:userId seatState:SeatState_Playing];
//    }else {
//        if ([self.currentPlayerUserId isEqual: userId]) {
//            if (self.hitButton.alpha == 1) {
//                self.hitButton.alpha = 0;
//            }
//        }
//    }
//}
//
//- (void)handleState_MG_DG_SELECTING_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
//    /// 设置麦位状态为选词中
//    [self.seatView setUserId:userId seatState:SeatState_selecting];
//}
//
//- (void)handleState_MG_DG_PAINTING_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
//    /// 设置麦位状态为作画中
//    NSDictionary * dic = [Common turnStringToDictionary:dataJson];
//    bool isPainting = NO;
//    if (dic) {
//        isPainting = [dic[@"isPainting"] boolValue];
//    }
//    if (isPainting) {
//        [self.seatView setUserId:userId seatState:SeatState_painting];
//    }else {
//        [self.seatView setUserId:userId seatState:SeatState_prepared];
//    }
//}
//
//- (void)handleState_MG_DG_ERRORANSWER_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
//    /// 错误答案
//}
//
//- (void)handleState_MG_DG_TOTALSCORE_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
//    /// 总积分
//}
//
//- (void)handleState_MG_DG_SCORE_WithUserId:(NSString *)userId dataJson:(NSString *)dataJson {
//    /// 本次积分
//}


@end
