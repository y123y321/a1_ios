
#import "QYCLA_YZEUIKit.h"
#import "AppDelegate+Logout.h"
#import "QYCLA_CZHFileTool.h"
#import "AppDelegate+Jpush.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_PrivateChatDetailManager.h"

#import "QYCLA_YZEOrderPushHeadView.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "QYCLA_XZKnighthoodUpView.h"
#import "LEEAlert.h"
#import "QYCLA_GetUserTitleShowView.h"
#import <AudioToolbox/AudioToolbox.h>
#import "QYCLA_XZMusicRoomPushView.h"
#import "QYCLA_GrabSingViewModel.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_XZMengxinChargePopView.h"

#import "QYCLA_DispatchCenterMainVC.h"
#import "QYCLA_WLogUpTool.h"
#import "QYCLA_UserBackGiftView.h"
#import "KSocketManager.h"

#import "QYCLA_BeckoningCallVC.h"
#import "QYCLA_BeckoningCallView.h"


@interface QYCLA_YZEUIKit ()<TIMRefreshListener, TIMMessageListener, TIMMessageRevokeListener, TIMUploadProgressListener, TIMUserStatusListener, TIMConnListener>
@property (nonatomic, strong) QYCLA_YZEUIKitConfig *config;
@property (nonatomic, assign) NSInteger qyParm_reconnectCount;

@property(nonatomic, assign) BOOL qyParm_canShow;

@property(nonatomic, strong) NSMutableArray * sendGiftArray;
@end

@implementation QYCLA_YZEUIKit



+ (instancetype)sharedInstance
{
    static QYCLA_YZEUIKit *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[QYCLA_YZEUIKit alloc] init];
    });
    return instance;
}

- (void)initKit:(NSInteger)sdkAppId accountType:(NSString *)accountType withConfig:(QYCLA_YZEUIKitConfig *)config {
    
    self.qyParm_reconnectCount = 0;
    self.sendGiftArray = [NSMutableArray array];

    _config = config;
    
    [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGift];
    [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGiftIcon];
    [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeMusic];
    
    NSFileManager *fileManager = [NSFileManager defaultManager];
    if(![fileManager fileExistsAtPath:TUIKit_Image_Path]){
        [fileManager createDirectoryAtPath:TUIKit_Image_Path withIntermediateDirectories:YES attributes:nil error:nil];
    }
    if(![fileManager fileExistsAtPath:TUIKit_Video_Path]){
        [fileManager createDirectoryAtPath:TUIKit_Video_Path withIntermediateDirectories:YES attributes:nil error:nil];
    }
    if(![fileManager fileExistsAtPath:TUIKit_Voice_Path]){
        [fileManager createDirectoryAtPath:TUIKit_Voice_Path withIntermediateDirectories:YES attributes:nil error:nil];
    }
    if(![fileManager fileExistsAtPath:TUIKit_File_Path]){
        [fileManager createDirectoryAtPath:TUIKit_File_Path withIntermediateDirectories:YES attributes:nil error:nil];
    }
    if(![fileManager fileExistsAtPath:TUIKit_DB_Path]){
        [fileManager createDirectoryAtPath:TUIKit_DB_Path withIntermediateDirectories:YES attributes:nil error:nil];
    }
    
    
    
}

- (void)qyFunc_getLoginStatus {
    
    [[TIMManager sharedInstance] getLoginStatus];
    
}

static const NSInteger qyParm_kBid = 32445;
- (void)qyParm_loginIm:(TSucc)succ {
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        [self qyParm_initTIM];
        
        [[QYCLA_YZEUIKit sharedInstance] qyParm_loginWithsucc:^{
            kLog(@"---腾讯im登录成功");
            
            NSData *token = [[NSUserDefaults standardUserDefaults] objectForKey:kHMD("deviceToken")];

            
            TIMTokenParam *tokenParam = [[TIMTokenParam alloc] init];
            
#if DEBUG
            tokenParam.busiId = qyParm_kBid;
#else
            tokenParam.busiId = qyParm_kBid;
#endif
            
            
            [tokenParam setToken:token];
            
            [[TIMManager sharedInstance] setToken:tokenParam succ:^{
                kLog(@"-----> 上传 token 成功 ");
                
                TIMAPNSConfig *cofig = [[TIMAPNSConfig alloc] init];
                cofig.openPush = 1;
                [[TIMManager sharedInstance] setAPNS:cofig succ:^{
                    kLog(@"-----> 设置 APNS 成功");
                    succ();
                } fail:^(int code, NSString *msg) {
                    kLog(@"-----> 设置 APNS 失败 %@",msg);
                }];
                
            } fail:^(int code, NSString *msg) {
                kLog(@"-----> 上传 token 失败 %@",msg);
            }];
            
            self.qyParm_reconnectCount = 0;
            
            [[QYCLA_YZEUIKit sharedInstance] qyParm_loginGroupWithSucc:^{
                kLog(@"---腾讯im群组成功");
            } fail:^(int code, NSString *msg) {
                kLog(@"---腾讯im群组失败%@--%d", msg, code);
            }];
            
            NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
            userInfo[@"type"] = kHMD("txim");
            userInfo[kHMD("txim")] = @"Y";

            [QYCLA_MGJRouter openURL:qyParm_MCOTabbarPushRecommndRoom withUserInfo:[userInfo copy] completion:^(id result) {
            }];

        } fail:^(int code, NSString *msg) {
            
            if (self.qyParm_reconnectCount > 3) {
                [Toast showTipsViewWithString:@"登录IM失败"];
                return ;
            }
            [self qyParm_loginIm:succ];
            self.qyParm_reconnectCount ++;
            kLog(@"---im重新登录%ld次", self.qyParm_reconnectCount);
        }];
        
    });
}

- (void)qyParm_initTIM {
  
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    kLog(@"腾讯云sdk版本---%@", [TIMManager sharedInstance].GetVersion);
    
    TIMSdkConfig *sdkConfig = [[TIMSdkConfig alloc] init];
    sdkConfig.sdkAppId = (int)[qyParm_userModel.tim.app_id integerValue];
    sdkConfig.dbPath = TUIKit_DB_Path;
    sdkConfig.connListener = self;
    sdkConfig.disableLogPrint = YES;
    [[TIMManager sharedInstance] initSdk:sdkConfig];
    
    
    TIMUserConfig *userConfig = [[TIMUserConfig alloc] init];
    userConfig.refreshListener = self;
    userConfig.messageRevokeListener = self;
    userConfig.uploadProgressListener = self;
    userConfig.userStatusListener = self;
    [[TIMManager sharedInstance] setUserConfig:userConfig];
    
    
    [[TIMManager sharedInstance] removeMessageListener:self];
    [[TIMManager sharedInstance] addMessageListener:self];

}


- (void)qyParm_loginWithsucc:(TSucc)succ fail:(TFail)fail
{
    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    TIMLoginParam *param = [[TIMLoginParam alloc] init];
    param.identifier = qyParm_userModel.tim.account;
    param.userSig = qyParm_userModel.tim.sign;
    param.appidAt3rd = @([qyParm_userModel.tim.app_id integerValue]).stringValue;
    
    [[TIMManager sharedInstance] login:param succ:succ fail:fail];
    
    
}



- (void)qyParm_logoutKit:(TSucc)succ fail:(TFail)fail
{
    kLog(@"--getLoginUser=%@", [[TIMManager sharedInstance] getLoginUser]);
    
    if ([[TIMManager sharedInstance] getLoginUser]) {
        [[TIMManager sharedInstance] logout:succ fail:fail];
    }
}

- (void)qyParm_loginGroupWithSucc:(TSucc)succ fail:(TFail)fail {
    [self qyParm_loginGroupByGroupID:[QYCLA_UserDefaults qyFunc_getUserModel].b_chat_room WithSucc:succ fail:fail];
}

- (void)qyParm_loginGroupByGroupID:(NSString *)groupID WithSucc:(TSucc)succ fail:(TFail)fail {
    [[TIMGroupManager sharedInstance] joinGroup:groupID msg:nil succ:succ fail:fail];
}

- (void)qyParm_logouGroupWithSucc:(TSucc)succ fail:(TFail)fail {
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].b_chat_room.isNotBlank) {
        [self qyParm_logouGroupByGroupID:[QYCLA_UserDefaults qyFunc_getUserModel].b_chat_room WithSucc:succ fail:fail];
    }
}

- (void)qyParm_logouGroupByGroupID:(NSString *)groupID WithSucc:(TSucc)succ fail:(TFail)fail {
    [[TIMGroupManager sharedInstance] quitGroup:groupID succ:succ fail:fail];
}

- (void)qyParm_sendCustomImWithData:(NSMutableDictionary *)data groupId:(NSString *)groupId {
    
    [self qyParm_sendCustomImWithData:data groupId:groupId qySucHandler:^{
        
    } failHandler:^(int code, NSString * _Nonnull msg) {
        
    }];
}

- (void)qyParm_sendCustomImWithData:(NSMutableDictionary *)data groupId:(NSString *)groupId qySucHandler:(nonnull void (^)(void))qySucHandler failHandler:(nonnull void (^)(int, NSString * _Nonnull))failHandler {
    
    [self qyParm_sendCustomImWithData:data type:TIM_GROUP receiveId:groupId qySucHandler:qySucHandler failHandler:failHandler];
}

- (void)qyParm_sendCustomImWithData:(NSMutableDictionary *)data userId:(NSString *)userId qySucHandler:(nonnull void (^)(void))qySucHandler failHandler:(nonnull void (^)(int, NSString * _Nonnull))failHandler {
    
    [self qyParm_sendCustomImWithData:data type:TIM_C2C receiveId:userId qySucHandler:qySucHandler failHandler:failHandler];
}


- (void)qyParm_sendCustomImWithData:(NSMutableDictionary *)data type:(TIMConversationType)type receiveId:(NSString *)receiveId qySucHandler:(nonnull void (^)(void))qySucHandler failHandler:(nonnull void (^)(int, NSString * _Nonnull))failHandler {
    
    NSString *dataString = [QYCLA_YZEGlobalTool qyFunc_convertObjectIntoStringWithObject:data];
    
    NSData *send = [dataString dataUsingEncoding:NSUTF8StringEncoding];
    
    
    TIMCustomElem *customElem = [[TIMCustomElem alloc] init];
    customElem.data = send;
    
    TIMMessage *message = [[TIMMessage alloc] init];
    
    [message addElem:customElem];
    TIMConversation *conv = [[TIMManager sharedInstance] getConversation:type receiver:receiveId];
    [conv sendMessage:message succ:^{
        kLog(@"---发群消息成功");
        
        if (qySucHandler) {
            qySucHandler();
        }
        
    } fail:^(int code, NSString *msg) {
        kLog(@"---发群消息失败--code=%d--msg=%@", code, msg);
        
        if (failHandler) {
            failHandler(code, msg);
        }
    }];
    
}


- (void)onRevokeMessage:(TIMMessageLocator *)locator {
    
}

- (void)onUploadProgressCallback:(TIMMessage *)msg elemidx:(uint32_t)elemidx taskid:(uint32_t)taskid progress:(uint32_t)progress {
    
}

- (void)onNewMessage:(NSArray *)msgs
{
    
    for (TIMMessage *mesg in msgs) {
        TIMConversationType  conType = mesg.getConversation.getType;
        switch (conType) {
            case TIM_C2C:{
                kWeakObj(self);
                [self qyParm_parseTimMesag:mesg qySucHandler:^(NSDictionary * _Nonnull dic) {
                    kStrongObj(self);
                    [self rectivedMess:dic msgSeq:mesg.locator.seq];
                }];
                break;
            }
            case TIM_GROUP:{
                kLog(@"腾讯推送消息：%@",msgs);
                
                kWeakObj(self);
                [self qyParm_parseTimMesag:mesg qySucHandler:^(NSDictionary * _Nonnull dic) {
                    kStrongObj(self);
                    [self rectivedMess:dic msgSeq:mesg.locator.seq];
                }];
                
                break;
            }
                
            default:
                break;
        }
    }
    
}

- (void)qyParm_parseTimMesag:(TIMMessage *)mesg qySucHandler:(void (^)(NSDictionary *dic))qySucHandler {
    
    for (int index = 0; index< [mesg elemCount];index++) {
        TIMElem *elem = [mesg getElem:index];
        
        
        
        if ([elem isKindOfClass:[TIMTextElem class]]) {
            TIMTextElem *textElem = (TIMTextElem *)elem;
            NSString *msgText = textElem.text;
            dispatch_async(dispatch_get_main_queue(), ^{
                
                NSDictionary * msgDict = [QYCLA_YZEGlobalTool qyFunc_convertJsonStringIntoObjectWithJsonString:msgText];
                kLog(@"----string=%@----TIM接收消息：%@", msgText, msgDict.yy_modelDescription);
                if (msgDict) {
                    if (qySucHandler) {
                        qySucHandler(msgDict);
                    }
                }
            });
        } else if ([elem isKindOfClass:[TIMCustomElem class]]) {
            TIMCustomElem *customElem = (TIMCustomElem *)elem;
            
            NSData *data = customElem.data;
            NSString *msgText = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            
            dispatch_async(dispatch_get_main_queue(), ^{
                
                NSDictionary * msgDict = [QYCLA_YZEGlobalTool qyFunc_convertJsonStringIntoObjectWithJsonString:msgText];
                kLog(@"----string=%@----TIM接收消息：%@", msgText, msgDict.yy_modelDescription);
                if (msgDict) {
                    if (qySucHandler) {
                        qySucHandler(msgDict);
                    }
                }
            });
        }
    }
    
    
}




- (void)rectivedMess:(NSDictionary *)msgDict msgSeq:(uint64_t)msgSeq
{
    if (!msgDict) {
        return;
    }
    NSString *mesType = [msgDict valueForKey:@"type"];

    NSDictionary *data = [msgDict valueForKey:@"data"];
    
    
  
    NSString *qyParm_team_id = [NSString stringWithFormat:@"%@",[data valueForKey:kHMD("team_id")]];

    NSString *gameid = [NSString stringWithFormat:@"%@",[data valueForKey:kHMD("game_id")]];

    NSString *qyParm_teamId = (qyParm_team_id.isNotBlank && qyParm_team_id.intValue != 0) ? qyParm_team_id : gameid;

    [LogTool insertLogData:kHMD("push") withDic:msgDict?msgDict.mutableCopy:@{}];
    
    

    if ([mesType isEqualToString:@"match_technician_voice_calls"]) {
        SendMessage(@"kmatch_technician_voice_calls", data);
        [self showXDLMOrderCenterView:data];
    }else if ([mesType isEqualToString:@"technician_accept_voice_calls"]) {
        SendMessage(@"ktechnician_accept_voice_calls", data);
    }else if ([mesType isEqualToString:@"hang_up_technician_voice_calls"]) {
        SendMessage(@"khang_up_technician_voice_calls", data);
    }else if ([mesType isEqualToString:@"change_technician_voice_calls"]) {
        SendMessage(@"kchange_technician_voice_calls", data);
    }else if ([mesType isEqualToString:@"renewal_technician_order"]) {
        SendMessage(@"krenewal_technician_order", data);
    }else if ([mesType isEqualToString:kHMD("last_month_super_user_online")]) {
        
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("qyParm_MCOChaohaoshangx") object:data];
        return;
    }else if ([mesType isEqualToString:kHMD("app_notification")]) {

        [QYCLA_YZEGlobalTool qyFunc_showTitle1:@"" content:[data objectForKey:@"content"] btnTitle:@"知道了" rightAction:^{
            NSDictionary *dic = @{@"r":kHMD("read_app_notification"),@"p":@{kHMD("log_id"):[data objectForKey:kHMD("log_id")]}};

            [KwsMgr sendMessage2:[dic yy_modelToJSONString]];
        }];
        return;
    }else if ([mesType isEqualToString:kHMD("go_home_reward")]) {

        QYCLA_UserBackGiftView *view = [QYCLA_UserBackGiftView new];
        [view setDatadic:data];
        [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:true];
        return;
    }else if ([mesType isEqualToString:kHMD("local_log_upload")]) {

        
        [LogTool uploadLogData:data];
        return;;
        
    }else if ([mesType isEqualToString:kHMD("get_first_recharge_reward")]) {

        
//        [self showRechargePopDict:data];
        
    } else if ([mesType isEqualToString:kHMD("doughnut_index_top")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCODiscoveryBaseDoughnutToTopNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("rand_reward_start")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORedPacketStartNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("rand_reward_end")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORedPacketEndNotification object:data];
    }  else if ([mesType isEqualToString:kHMD("rand_reward_show")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORedPacketWillStartNotification object:data];
    } else if ([mesType isEqualToString:kHMD("room_system")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOIMJWNotification object:data];
    }else if ([mesType isEqualToString:kHMD("user_release_order")] || [mesType isEqualToString:kHMD("order_demand")]){


        if ([mesType isEqualToString:kHMD("order_demand")]) {
            if (![data[kHMD("state")]isEqualToString:kHMD("underway")]) {
                return;
            }else{
                data = data[kHMD("order_center")];

            }
        }
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        QYCLA_UnreadModel *unreadModel = qyParm_userModel.unread;
        unreadModel.order_demand_unread ++;
        unreadModel.order_demand_last_content = data[@"content"];


        unreadModel.order_demand_last_time = [NSString stringWithFormat:kHMD("%ld"), (long)[[NSDate date] timeIntervalSince1970]];
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOOrderDemandMsgNotification object:data];
        if ([mesType isEqualToString:kHMD("user_release_order")]) {

            [self showOrderCenterView:data];
        }
    }else if ([mesType isEqualToString:kHMD("red_envelope_coming")]){
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomRedBagComingMsgNotification object:data];
        NSString *get_type = [data valueForKey:kHMD("get_type")];

        if ([get_type isEqualToString:kHMD("all")]) {



            kLog(@"全服红包通知");
            [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("YZERoomFullRedBagNotification") object:data];

        }
    }else if ([mesType isEqualToString:kHMD("get_user_title")]){

//        [self showGetUserTitleView:data];
    }else if ([mesType isEqualToString:kHMD("notify_fans")]){

        [self showLiveYQView:data];
    }else if([mesType isEqualToString:kHMD("turntable_reward")]){

    }else if([mesType isEqualToString:kHMD("quick_match_success")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("quick_match_success") object:data];

    }else if([mesType isEqualToString:qyParm_MCORoomNewUserGiftCardRouter]){
        [QYCLA_MGJRouter openURL:qyParm_MCORoomNewUserGiftCardRouter withUserInfo:data completion:nil];
    }else if([mesType isEqualToString:kHMD("hang_up_notify")]){

        [QYCLA_YZEGlobalTool qyFunc_showTitle1:data[kHMD("title")] content:data[@"content"] btnTitle:data[kHMD("btn_text")] rightAction:^{

        }];
    } else if ([mesType isEqualToString:kHMD("all_platform_broadcast")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("qyParm_all_platform_broadcast") object:data];

    } else if ([mesType isEqualToString:kHMD("mining_change")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("qyParm_all_mining_change") object:data];

    }else if ([mesType isEqualToString:kHMD("mining_lucky_special_gift")]) {

        

    }else if ([mesType isEqualToString:kHMD("mining_dream_special_gift")]) {

        

    }else if ([mesType isEqualToString:kHMD("alchemy_upgrade_special_gift")] || [mesType isEqualToString:kHMD("alchemy_synthesis_special_gift")]) {

        
    }else if ([mesType isEqualToString:kHMD("room_system_notify")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("qyParm_room_system_notify") object:data];

    }else if ([mesType isEqualToString:kHMD("treasure_swtich")]) {
        
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("qyParm_treasure_swtich_notify") object:data];

    }else if ([mesType isEqualToString:kHMD("system_notify")]) {

        NSString *room_type = [NSString stringWithFormat:@"%@",[data objectForKey:@"content"]];
        if (room_type.isNotBlank) {
            [QYCLA_YZEGlobalTool qyFunc_showAlertTipsView:room_type];
        }
    }else if ([mesType isEqualToString:kpConst_Accept_Order]) {
        SendMessage(kpConst_Accept_Order, data);
    }else if ([mesType isEqualToString:@"room_forest_start_notify"] || [mesType isEqualToString:@"room_forest_rewards_notify"]){
            //茶会游戏里面的推送
        [[NSNotificationCenter defaultCenter] postNotificationName:@"qyParm_room_forest_start_notify" object:data];
        
    }else if ([mesType isEqualToString:@"room_forest_boss_percent_ninety_notify"]){
    }else if ([mesType isEqualToString:@"room_forest_win_gift_notify"]){
    }else if([mesType isEqualToString:@"capsule_toys_reward"]){
    }else if ([mesType isEqualToString:@"room_spacetravel_win_gift_notify"]){
    }else if ([mesType isEqualToString:@"lasso_cattle_grand_prize"]){
    }else if ([mesType isEqualToString:@"room_dragon_win_gift_notify"]){
    }else if ([mesType isEqualToString:@"send_game_reward"]){
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomGameInfoGiftNotification object:data];
    }

    
    NSInteger qyParm_gameId = gameid.intValue;

    if ([data valueForKey:@"room_id"] && qyParm_gameId <= 0) {
        if ([data valueForKey:@"room_id"]) {

            NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
            if ([mesType isEqualToString:kHMD("break_special_egg_gift")] || [mesType isEqualToString:kHMD("send_super_gift")]) {

            } else {
                kLog(@"--%@",JPSEInstance.qyParm_currentSuspensionId);
                if (![room_id isEqualToString:JPSEInstance.qyParm_currentSuspensionId]) {
                    return;
                }
            }
        }
    }
    
    #pragma mark - 房间推送
    
    
    
    if ([mesType isEqualToString:@"switch_change_game"]) {
        SendMessage(@"Kswitch_change_game", data);
    }else if ([mesType isEqualToString:@"jungle_star_gift"]) {
        SendMessage(@"jungle_star_gift", data);
    }else if ([mesType isEqualToString:kHMD("room_pk_step")]) {
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("PK-TypeAction") object:nil userInfo:data];
    } else if ([mesType isEqualToString:kHMD("room_pk_value_change")]) {
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_pk_value_change") object:nil userInfo:data];
    }  else if ([mesType isEqualToString:kHMD("room_pk_apply_skip")]) {
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_pk_apply_skip") object:nil userInfo:data];
    } else if ([mesType isEqualToString:kHMD("room_pk_invite")]) {
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_pk_invite") object:nil userInfo:data];
    } else if ([mesType isEqualToString:kHMD("room_pk_invite_refuse")]) {
        [QYCLA_MGJRouter openURL:kHMD("xz_/tipAction") withUserInfo:data completion:nil];
    } else if ([mesType isEqualToString:kHMD("room_pk_cut_short")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_pk_cut_short") object:nil userInfo:data];


    } else if ([mesType isEqualToString:kHMD("room_pk_refuse_skip")]) {

        [QYCLA_MGJRouter openURL:kHMD("xz_/tipAction/cf") withUserInfo:data completion:nil];


    } else if ([mesType isEqualToString:kHMD("room_pk_voice_change")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_pk_voice_change") object:nil userInfo:data];

    } else if ([mesType isEqualToString:kHMD("room_pk_refuse_cut_short")]) {

        [QYCLA_MGJRouter openURL:kHMD("xz_/tipAction/Refuse") withUserInfo:data completion:nil];


    }else if ([mesType isEqualToString:kHMD("send_pk_reward_notify")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("send_pk_reward_notify") object:nil userInfo:data];

    }else if ([mesType isEqualToString:kHMD("send_pk_live_status")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("send_pk_live_status") object:nil userInfo:data];

    }
    
    if ([mesType isEqualToString:kHMD("user_kill_online")]) {

        
        NSString *msg = [msgDict valueForKey:kHMD("msg")];

        
        NSString *device_id = [data valueForKey:kHMD("device_id")];

        
        if ([device_id isEqualToString:[QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier]]) {
            [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_logoutWithTips:msg];
        }
        
    } else if ([mesType isEqualToString:kHMD("join")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOJoinRoomNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("invite_on_seat")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOInviteOnSeatNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("leave")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLeaveRoomNotification object:data];
        
        
    } else if ([mesType isEqualToString:kHMD("update_notice")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOUpdateNoticeSuccessNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("update_room")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOResetRoomSuccessNotification object:data];
        
        
    } else if ([mesType isEqualToString:kHMD("add_room_seat")]) {
        if ([[data valueForKey:@"seat_number"] integerValue] == 0) {
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOEnterHostSeatNotification object:data];
        } else {
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOEnterNoramlSeatNotification object:data];
        }
    } else if ([mesType isEqualToString:kHMD("leave_room_seat")]) {
        if ([[data valueForKey:@"seat_number"] integerValue] == 0) {
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLeaveHostSeatNotification object:data];
        } else {
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLeaveNormalSeatNotification object:data];
        }
    } else if ([mesType isEqualToString:kHMD("change_room_seat")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOChangeSeatNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("enter_seat_wait")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOEnterSeatQueueNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("leave_seat_wait")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLeaveSeatQueueNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("clear_seat_wait")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOClearSeatQueueNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("room_seat_voice_flg")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOChangeSeatMicStatusNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("prohibit_talk")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOProhibitTalkNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("cancel_prohibit_talk")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOCancelProhibitTalkNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("kick")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOKickOutRoomNotification object:data];
    } else if ([mesType isEqualToString:kHMD("add_admin")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomAddAdminNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("cancel_admin")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomCancelAdminNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("room_public_msg")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomPublicMessageNotification object:data];
    } else if ([mesType isEqualToString:kHMD("send_room_chat")]) {
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomPublicMessageNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("send_room_chat_expression_draw_lots")]){
        
        [data setValue:@"drawlot" forKey:@"type"];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomPublicMessageDrawLotsNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("room_chat_expression_game_dice")]){
        
        [data setValue:@"dice" forKey:@"type"];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomPublicMessageDrawLotsNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("room_chat_expression_game_rock_paper_scissors")]){
        
        [data setValue:@"finger" forKey:@"type"];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomPublicMessageDrawLotsNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("send_room_chat_expression")]) {
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomPublicMessageNotification object:data];
    } else if ([mesType isEqualToString:kHMD("send_music_room_expression")]) {
        SendMessage(qyParm_MCOMusicRoomPublicMessageNotification, data);
    } else if ([mesType isEqualToString:kHMD("add_collect_room")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomCollectionNotification object:data];
        
    } else if ([mesType isEqualToString:@"send_gift"]) {

        if(!([data objectForKey:@"old_treasure_show"] && [[data objectForKey:@"old_treasure_show"] isEqualToString:@"Y"])){
            
            NSString *curretn_gift_group_log_id = [NSString stringWithFormat:@"%@",data[@"gift_group_log_id"]];
            if (![NSString isBlankString:curretn_gift_group_log_id]) {
                for (NSDictionary * dic in self.sendGiftArray) {
                    NSString *gift_group_log_id = [NSString stringWithFormat:@"%@",dic[@"gift_group_log_id"]];
                    if ([gift_group_log_id isEqualToString:curretn_gift_group_log_id]) {
                        return;
                    }
                }
                if (self.sendGiftArray.count >= 10) {
                    [self.sendGiftArray removeFirstObject];
                }
                [self.sendGiftArray addObject:data];
            }
           
            if (qyParm_gameId > 0) {
                [QYCLA_MGJRouter openURL:qyParm_MCORoomMusicSendGiftNotification withUserInfo:data completion:nil];
            } else {
                [QYCLA_MGJRouter openURL:qyParm_MCORoomSendGiftNotification withUserInfo:data completion:nil];
            }
            
        }
        
        
    } else if ([mesType isEqualToString:@"send_treasure_user"]) {
        
        [QYCLA_MGJRouter openURL:qyParm_MCORoomSendGiftNotification2 withUserInfo:data completion:nil];
        
    }else if ([mesType isEqualToString:kHMD("room_forbidden")]) {
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomForbiddenNotification object:data];
        
    } else if ([mesType isEqualToString:@"room_clear_public"]){
        
        [[NSNotificationCenter defaultCenter] postNotificationName:@"room_more_function_room_clear" object:data];
        
    }else if ([mesType isEqualToString:@"violation_prompt"]){
        
        [QYCLA_MGJRouter openURL:@"room_violation_prompt" withUserInfo:data completion:nil];

        
    }else if ([mesType isEqualToString:kHMD("invite_room_seat")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomBeInvitedNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("send_room_seat_emoticon")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomSeatEmoticonNotification object:data];
        NSMutableDictionary *mudicdata = [NSMutableDictionary dictionaryWithDictionary:data];




        
        [mudicdata setObject:data forKey:@"fuser"];


        [mudicdata setObject:data[kHMD("seat_emoticon_gif")] forKey:@"content"];

        [mudicdata setObject:kHMD("expression") forKey:kHMD("content_type")];

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomPublicMessageNotification object:mudicdata];



    } else if ([mesType isEqualToString:kHMD("seat_user_change_info")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSeatUserChangeInfoNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("send_room_seat_open_flg")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOOpenOrCloseSeatNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("break_egg_gift")]) {

        
    } else if ([mesType isEqualToString:kHMD("break_special_egg_gift")]) {

        
    }  else if ([mesType isEqualToString:kHMD("batch_leave_room_seat")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomBatchLevelRoomSeatNotification object:data];
        
    }  else if ([mesType isEqualToString:kHMD("batch_change_room_seat")]) { //拍拍房间送礼批量更新麦位IM消息
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomBatchChangeRoomSeatNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("patted_binding_info")]){ //绑定关系通知
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomPattedBindingInfoNotification object:data];

    } else if ([mesType isEqualToString:kHMD("host_selection_relationship")]){ //主持设置绑定关系的弹框
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomHostSelectionRelationshipNotification object:data];

    }else if ([mesType isEqualToString:kHMD("next_room_step")]) { //房间下一步 //拍卖房开始竞拍
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomNextStepNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("patted_express_finish")]) { //拍拍房约会成功
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomChangePattedStepNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("add_patted_express_count_down")]) { //拍拍房新增时间
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomNextStepNotification object:data];
        
    }
    
    
    else if ([mesType isEqualToString:kHMD("biding_config_set")]) { //拍卖房设置拍卖关系
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomBidingConfigSetNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("biding_config_cancel")]) { //取消设置参数拍卖关系
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomBidingConfigSetNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("biding_add_count_down")]) { //拍卖房增加拍卖倒计时
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomNextStepNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("biding_finish")]) { //拍卖倒计时结束
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomChangePattedStepNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("biding_bind_relationship")]) { //拍卖绑定拍卖关系IM
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomBidingBindingInfoNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("biding_apply_quit")]) { //拍卖者退出麦位
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomBidingApplyQuitNotification object:data];
        
    }else if ([mesType isEqualToString:kHMD("biding_refuse_quit")]) { //拍卖者拒绝
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomBidingRefuseQuitNotification object:data];

    }else if ([mesType isEqualToString:kHMD("biding_batch_change_room_seat")]) { //拍卖房送礼批量更新麦位
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomBidingBatchChangeRoomSeatNotification object:data];
    }
    
    
    
    else if ([mesType isEqualToString:kHMD("select_like_user")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomChooseCoupleNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("friend_finish")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomAnnounceDatingResultNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("team_battles_finish")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomAnnounceBattleResultNotification object:data];
        
    } else if ([mesType isEqualToString:@"privateMsg"]) {

        [self showOrderHeadView:data messageType:mesType];
        
        [self qyFunc_localPushNotification:data messageType:mesType];
        
        
        NSMutableDictionary *dic = [NSMutableDictionary dictionaryWithDictionary:data];
        dic[kHMD("msgSeq")] = @(msgSeq);

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPrivateChatSendByOtherSuccessNotification object:dic];
        
    } else if ([mesType isEqualToString:kHMD("send_super_gift")]) {


        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomSuperGiftNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("seat_count_down")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomCountDownNotification object:data];
    } else if ([mesType isEqualToString:kHMD("reset_heart_value")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomClearSeatHoneyNotification object:data];
    } else if ([mesType isEqualToString:kHMD("buy_radio_guard")]) {

        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOBuyGuardSuccessNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("system")]) {

        
        [self qyFunc_localPushNotification:data messageType:mesType];
        
        NSString *type = [data valueForKey:@"type"];

        
        if ([type isEqualToString:kHMD("recharge")]) {

            
            NSDictionary *extra = [data valueForKey:kHMD("extra")];

            NSString *user_coin = [NSString stringWithFormat:@"%@", [extra valueForKey:@"user_coin"]];
            
            QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
            userInfo.user_coin = user_coin;
            [QYCLA_UserDefaults qyFunc_storeUserModel:userInfo];
            
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORechargeCoinSuccessNotification object:nil];
            
        }
        
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        QYCLA_UnreadModel *unreadModel = qyParm_userModel.unread;
        
        unreadModel.system_message_unread++;
        unreadModel.system_message_last_content = data[@"content"];
        unreadModel.system_message_last_time =  kstrForMat(data[kHMD("create_time")], @"");
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSystemMessageNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("app_system_notify")]) {

        NSArray *arr = [data valueForKey:kHMD("app_flg")];

        BOOL qyParm_can = false;
        if (arr.count > 0) {
            for (NSString *str in arr) {
                if ([str isEqualToString:qyParm_MCOPackageName]) {
                    qyParm_can = true;
                    break;
                }
            }
        }
        if (qyParm_can) {
        
        [self qyFunc_localPushNotification:data messageType:mesType];
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        QYCLA_UnreadModel *unreadModel = qyParm_userModel.unread;
        
        unreadModel.system_notify_unread++;
        unreadModel.system_notify_last_content = data[@"content"];


        unreadModel.system_notify_last_time = kstrForMat(data[kHMD("create_time")], @"");




        
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSystemAnnounceNotification object:data];
        }
    } else if ([mesType isEqualToString:kHMD("notification_msg")]) {

        
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        QYCLA_UnreadModel *unreadModel = qyParm_userModel.unread;
        
        unreadModel.follow_unread++;
        
        unreadModel.dynamic_message_unread++;
        
        unreadModel.dynamic_message_last_content = data[@"content"];


        unreadModel.dynamic_message_last_time = kstrForMat(data[kHMD("create_time")], @"");




        
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOInteractMessageNotification object:data];
    } else if ([mesType isEqualToString:kHMD("posts_message")]) {

        
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        QYCLA_UnreadModel *unreadModel = qyParm_userModel.unread;
        
        unreadModel.posts_unread++;
        
        unreadModel.dynamic_message_unread++;
        unreadModel.dynamic_message_last_content = data[@"content"];


        unreadModel.dynamic_message_last_time = kstrForMat(data[kHMD("create_time")], @"");




        
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCODynamicMessageNotification object:data];
    } else if ([mesType isEqualToString:kHMD("message_forbid")]) {

        
        NSInteger MsgSeq = [[NSString stringWithFormat:@"%@", [data valueForKey:@"MsgSeq"]] integerValue];
        NSString *from_user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"from_user_id"]];
        NSString *qyParm_to_user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"to_user_id"]];
        
        if ([from_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            [QYCLA_PrivateChatDetailManager qyFunc_revokeWithUser_id:qyParm_to_user_id msgSeq:MsgSeq];
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOMessageDeletedByServiceNotification object:data];
        }
        
        if ([qyParm_to_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            [QYCLA_PrivateChatDetailManager qyFunc_revokeWithUser_id:from_user_id msgSeq:MsgSeq];
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOMessageDeletedByServiceNotification object:data];
        }
        
        
    } else if ([mesType isEqualToString:kHMD("public_chat")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPublicHotChatNotification object:data];
    } else if ([mesType isEqualToString:kHMD("public_top_msg_change")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPublicHotChatHeadlineNotification object:data];
    } else if ([mesType isEqualToString:kHMD("gift_top_msg_change")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPublicHotGiftHeadlineNotification object:data];
    } else if ([mesType isEqualToString:kHMD("my_nobility_level_up")] || [mesType isEqualToString:kHMD("my_nobility_hide")]) {

        NSMutableDictionary *qyParm_dict = [NSMutableDictionary dictionaryWithDictionary:data];
        [qyParm_dict setValue:mesType forKey:kHMD("ts_type")];

        [self showLevelJwPopDict:qyParm_dict];
    }  else if ([mesType isEqualToString:kHMD("room_order_demand")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomOrderDemandMsgNotification object:data];
        
    } else if ([mesType isEqualToString:kHMD("nobility_level_up")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_XZKnighthoodNotification object:data];
//    } else if ([mesType isEqualToString:kHMD("red_envelope_coming")]){
//
//        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomRedBagComingMsgNotification object:data];
    } else if ([mesType isEqualToString:kHMD("red_envelope_change")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomRedBagChangeMsgNotification object:data];
    } else if ([mesType isEqualToString:@"open_treasure"]){


        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomOpenTreasureMsgNotification object:data];
    } else if ([mesType isEqualToString:kHMD("room_hot_change")]) { 

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_XZRoomHotChangeNotification object:data];
    } else if ([mesType isEqualToString:kHMD("room_hot_result")]) {

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_XZRoomHotSettlementeNotification object:data];
    } else if ([mesType isEqualToString:kHMD("music_game_enter")]) { 

        SendMessage(qyParm_MCOMatchSuccesNotification, data);
    } else if ([mesType isEqualToString:kHMD("music_team_match_failure")]) { 

        SendMessage(qyParm_MCOMatchfailureNotification, data);
    } else if ([mesType isEqualToString:kHMD("music_game_match_user_list")]) {

        SendMessage(qyParm_XZMatchProgress, data);
    } else if ([mesType isEqualToString:kHMD("music_game_end")]) { 

        SendMessage(qyParm_XZGAMEEND, data);
    } else if ([mesType isEqualToString:kHMD("music_team_list_delete")]){

           SendMessage(qyParm_XZMusicListRoomRemove, data);
    } else if ([mesType isEqualToString:kHMD("end_live")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveRoomEndLive object:data];
    } else if ([mesType isEqualToString:kHMD("start_live")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveRoomStartLive object:data];
        
        
    }else if ([mesType isEqualToString:kHMD("select_room_topic")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveRoomSelectTopic object:data];
    }else if ([mesType isEqualToString:kHMD("switch_next_room_topic")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveRoomNextTopic object:data];
    }else if ([mesType isEqualToString:kHMD("change_room_topic_status")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveRoomChangeTopic object:data];
    }else if([mesType isEqualToString:kHMD("reject_upper_seat")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveRoomRejectUpperSeat object:data];

    }else if ([mesType isEqualToString:kHMD("live_host_leave")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveHostLeaveNotif object:data];
    } else if ([mesType isEqualToString:kHMD("live_host_enter")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveHostEnterNotif object:data];
    } else if ([mesType isEqualToString:kHMD("update_room_background")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOLiveUpdateRoomBackgroundNotif object:data];
    } else if ([mesType isEqualToString:kHMD("follow_anchor")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomLiveFollowNotification object:data];
    } else if([mesType isEqualToString:kHMD("room_naming")]){

        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomNamingNotification object:data];
    }
    else if ([mesType isEqualToString:kHMD("user_voice_matching")]) {

        SendMessage(qyParm_XZ_USER_VIDEO_MATCHING, data);
    } else if ([mesType isEqualToString:kHMD("call_answer")]) {

        SendMessage(qyParm_XZ_CALLANSWER, data);
    } else if ([mesType isEqualToString:kHMD("start_timing")]) {

        SendMessage(qyParm_XZ_START_TIMING, data);
    } else if ([mesType isEqualToString:kHMD("matching_answer")]) {

        SendMessage(qyParm_XZ_MATCHING_ANSWER, data);
    } else if ([mesType isEqualToString:kHMD("matching_decline")]) {

        SendMessage(qyParm_XZ_MATCHING_DECLINE, data);
    } else if ([mesType isEqualToString:kHMD("call_kill")]) {

        SendMessage(qyParm_XZ_CALL_KILL, data);
    }else if ([mesType isEqualToString:kHMD("join_fans_group_notify")]){

        SendMessage(qyParm_W_join_fans_not, data);
    }else if ([mesType isEqualToString:kHMD("fans_group_upgrade_notify")]){

        SendMessage(qyParm_W_fans_group_upgrade_notify, data);
    }
    
    


    
    kLog(@"xz 目前房间的ID:%@  接受房间的ID:%@",XZSharedMusicRoom.roomId,qyParm_teamId);
    if (![XZSharedMusicRoom.roomId isEqualToString:qyParm_teamId]) {
        return;
    }
    
    
    
    

    if ([mesType isEqualToString:kHMD("music_team_ready")]) { 

        SendMessage(qyParm_XZMusicReadyType, data);
    } else if ([mesType isEqualToString:kHMD("music_team_match")]) { 

        SendMessage(kHMD("BegainPP"), data);

    } else if ([mesType isEqualToString:kHMD("music_team_cancel_match")]) { 

        SendMessage(kHMD("CannlePP"), data);

    } else if ([mesType isEqualToString:kHMD("music_game_immediate_enter")]) { 

        SendMessage(qyParm_XZMusicGame_immediate, data);
    } else if ([mesType isEqualToString:kHMD("music_team_exit")]) { 

        SendMessage(qyParm_XZMusicLoginOut, data);
    } else if ([mesType isEqualToString:kHMD("music_team_enter")]) { 

        SendMessage(qyParm_XZMusicGoTeam, data);
    } else if ([mesType isEqualToString:kHMD("music_team_enter_user")]){

        SendMessage(qyParm_XZMusicInRoomWait, data);
    } else if ([mesType isEqualToString:kHMD("music_team_remove_user")]) { 

        SendMessage(qyParm_XZMusicRemoveUser, data);
    } else if ([mesType isEqualToString:kHMD("send_music_room_chat")]) { 

        SendMessage(qyParm_MCOMusicRoomPublicMessageNotification, data);
    } else if ([mesType isEqualToString:kHMD("music_game_room_enter")]) { 

        SendMessage(qyParm_XZGoGameROOMNotification, data);
    } else if ([mesType isEqualToString:kHMD("music_game_exit")]) { 

        SendMessage(qyParm_XZGoOUTGameROOMNotification, data);
    } else if ([mesType isEqualToString:kHMD("music_game_grab_mike")]) { 

        SendMessage(qyParm_XZGameGrabROOMNotification, data);
    } else if ([mesType isEqualToString:kHMD("music_game_all_failure")]) { 

        SendMessage(qyParm_XZCompletely_annihilat, data);
    } else if ([mesType isEqualToString:kHMD("music_game_ai_failure")]) { 

        SendMessage(qyParm_XZJiechang_failure, data);
    } else if ([mesType isEqualToString:kHMD("music_game_ai_success")]) { 

        SendMessage(qyParm_XZJiechang_success, data);
    } else if ([mesType isEqualToString:kHMD("music_game_ai_check")]){ 

        SendMessage(qyParm_XZAI_success, data);
    }  else if ([mesType isEqualToString:kHMD("music_team_lock_sound")]) {

        SendMessage(kHMD("music_team_lock_sound"), data);

    } else if ([mesType isEqualToString:kHMD("music_game_user_status")]) {

        SendMessage(kHMD("music_game_user_status"), data);

    }
}

- (void)qyFunc_localPushNotification:(NSDictionary *)data messageType:(NSString *)messageType {
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    
}
- (void)showOrderHeadView:(NSDictionary *)data messageType:(NSString *)messageType {
    
    if ([[data objectForKey:@"msgType"] isEqualToString: @"order"]) {



        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPrivateChatOrderRefreshNotification object:nil];
        
        
        if ([[[data objectForKey:kHMD("toUser")] objectForKey:@"user_id"] isEqualToString: [QYCLA_UserDefaults qyFunc_getUserModel].user_id] && [[[data objectForKey:@"order"] objectForKey:kHMD("order_status")]integerValue]==1) {


            [self showOrderView:data :false];
        }
    } else if ([[data objectForKey:@"msgType"] isEqualToString: kHMD("team_room_invite")]) {



        
        if (![[[data objectForKey:kHMD("toUser")] objectForKey:@"user_id"] isEqualToString: [QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {



            return;
        }
        
        [self showYQView:data];
    }else{
        if (![[[data objectForKey:@"fromUser"] objectForKey:@"user_id"] isEqualToString: [QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {


            [self showOrderView:data :true];
            
        }

    }
}

- (BOOL)isCallView {
    for (UIView *subView in [UIApplication sharedApplication].keyWindow.subviews) {
        if ([subView isKindOfClass:[QYCLA_BeckoningCallView class]]) {
            return true;;
        }
    }
    return false;
}
- (BOOL)isCall:(UIViewController *)vc {
    if ([vc isKindOfClass:[QYCLA_BeckoningCallVC class]]) {
        return true;
    }
    return false;
}

- (void)showXDLMOrderCenterView:(NSDictionary *)data{
    UIViewController *curvc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    if (self.qyParm_canShow || [self isCallView] || [self isCall:curvc] || [curvc isKindOfClass:[QYCLA_DispatchCenterMainVC class]]) {
        return;
    }
    
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    QYCLA_YZEOrderPushHeadView *view = [[QYCLA_YZEOrderPushHeadView alloc]initWithFrame4:CGRectMake(kScaleWidth(16), -kScaleWidth(96)-kStatusBarHeight, kScaleWidth(343), kScaleWidth(146))];
    
    [view setViewData4:data];
    
    [delegate.window addSubview:view];
    [UIView animateWithDuration:0.2 animations:^{
        [view setMj_y:kStatusBarHeight+5];
    }];
    self.qyParm_canShow = true;
    MJWeakSelf
    [view setCanshowBlock:^(BOOL canshow) {
        weakSelf.qyParm_canShow = !canshow;
    }];
}

//+ (void)qyParm_hideTips {
//    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
//    [Toast qyFunc_hideTipsFromeView:app.window];
//}
//
//+ (void)qyFunc_hideTipsFromeView:(UIView *)view {
//
//    for (UIView *subView in view.subviews) {
//        if ([subView isKindOfClass:[Toast class]]) {
//            [UIView animateWithDuration:0.3 animations:^{
//                subView.alpha = 0;
//            } completion:^(BOOL finished) {
//                [subView removeFromSuperview];
//            }];
//        }
//    }
//}
//
//- (void)show {
//    [[UIApplication sharedApplication].keyWindow addSubview:self];
//}

- (void)showOrderCenterView:(NSDictionary *)data{
    UIViewController *currentVC = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    if ([currentVC isKindOfClass:[QYCLA_DispatchCenterMainVC class]] || [self isCall:currentVC]) {
        return;
    }else if ([currentVC isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
        if (((QYCLA_VoiceRoomBaseController *)currentVC).qyParm_baseModel.is_MyLive) {
            return;
        }
    }
    
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    QYCLA_YZEOrderPushHeadView *view = [[QYCLA_YZEOrderPushHeadView alloc]initWithFrame3:CGRectMake(kScaleWidth(12), -kScaleWidth(96)-kStatusBarHeight, kScaleWidth(351), kScaleWidth(84))];
    [view setViewData3:data];
    [delegate.window addSubview:view];
    [UIView animateWithDuration:0.2 animations:^{
        [view setMj_y:kStatusBarHeight+5];
    }];
    self.qyParm_canShow = true;
    MJWeakSelf
    [view setCanshowBlock:^(BOOL canshow) {
        weakSelf.qyParm_canShow = !canshow;
    }];

}

- (void)showOrderView:(NSDictionary *)data :(BOOL)isMsg {
    
    UIViewController *currentVC = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    if ([currentVC isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
        QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)currentVC;
        if ([chat1.user_id isEqualToString:[[data objectForKey:@"fromUser"] objectForKey:@"user_id"]]) {
            return;
        }
    }else if ([currentVC isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
        if (((QYCLA_VoiceRoomBaseController *)currentVC).qyParm_baseModel.is_MyLive) {
            return;
        }
    }
    if (isMsg) {
        if ([data objectForKey:@"is_stranger"] && [[data objectForKey:@"is_stranger"] isEqualToString:@"Y"]) {
            return;
        }
    }
    
    if (self.qyParm_canShow || [self isCall:currentVC]) {
        return;
    }
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    QYCLA_YZEOrderPushHeadView *view ;
    if (isMsg) {
        view = [[QYCLA_YZEOrderPushHeadView alloc]initWithFrame2:CGRectMake(kScaleWidth(6), -kScaleWidth(96)-kStatusBarHeight, kScaleWidth(363), kScaleWidth(96))];
        [view setViewData2:data];
    }else{
        view = [[QYCLA_YZEOrderPushHeadView alloc]initWithFrame:CGRectMake(kScaleWidth(6), -kScaleWidth(96)-kStatusBarHeight, kScaleWidth(363), kScaleWidth(96))];
        [view setViewData:data];
    }
    [delegate.window addSubview:view];
    [UIView animateWithDuration:0.2 animations:^{
        [view setMj_y:kStatusBarHeight+5];
    }];
    self.qyParm_canShow = true;
    MJWeakSelf
    [view setCanshowBlock:^(BOOL canshow) {
        weakSelf.qyParm_canShow = !canshow;
    }];
}


- (void)showLiveYQView:(NSDictionary *)data {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    if ([vc isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
        if (((QYCLA_VoiceRoomBaseController *)vc).qyParm_baseModel.is_MyLive) {
            return;
        }
    }
    if ([self isCall:vc]) {
        return;
    }
    
    NSString *str =  data[kHMD("send_time")];

    
    NSDate *datenow = [NSDate date];
    NSInteger qyParm_timeStr = [datenow timeIntervalSince1970];
    if (qyParm_timeStr > [str integerValue]+60*60*2) {
        return;
    }
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    QYCLA_XZMusicRoomPushView *view = [[QYCLA_XZMusicRoomPushView alloc]initWithFrame:CGRectMake(10, -kScaleWidth(183)-kStatusBarHeight, kWidth - 20, kScaleWidth(120))];
    view.qyParm_teamId = data[@"room_id"];



    [view setViewData2:data];
    if (view.qyParm_canShow) {
        [delegate.window addSubview:view];
        [UIView animateWithDuration:0.2 animations:^{
            [view setMj_y:kStatusBarHeight+5];
        }];
    }else{
        view = nil;
    }
}
- (void)showYQView:(NSDictionary *)data {
    
    [QYCLA_GrabSingViewModel GetCodeTeamId:[data objectForKey:kHMD("team_room_id")] UserId:[[data objectForKey:kHMD("toUser")] objectForKey:@"user_id"] invite:nil  qySucHandler:^(NSDictionary * _Nonnull qyParm_dict) {



       AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
       QYCLA_XZMusicRoomPushView *view = [[QYCLA_XZMusicRoomPushView alloc]initWithFrame:CGRectMake(10, -kScaleWidth(183)-kStatusBarHeight, kWidth - 20, kScaleWidth(120))];
       NSString *cate = qyParm_dict[@"category"];



       if ([cate isEqualToString:kHMD("game")]) {

           view.qyParm_isGame = true;
           view.qyParm_teamId = qyParm_dict[kHMD("game_id")];

       }else{
           view.qyParm_teamId = qyParm_dict[kHMD("team_id")];

       }
       [view setViewData:[data valueForKey:@"fromUser"]];

       if (view.qyParm_canShow) {
           [delegate.window addSubview:view];
           [UIView animateWithDuration:0.2 animations:^{
               [view setMj_y:kStatusBarHeight+5];
           }];
       }else{
           view = nil;
       }
    }];
}

- (void)showGetUserTitleView:(NSDictionary *)qyParm_dict {
    QYCLA_GetUserTitleShowView *qyParm_cardView = [[QYCLA_GetUserTitleShowView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(390))];
    [qyParm_cardView setGiftSource:[qyParm_dict objectForKey:kHMD("ornament_source")]];

    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
        LeeHeaderColor([UIColor clearColor])
    .LeeMaxWidth(qyParm_cardView.qyParm_bgImgView.width)
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = qyParm_cardView;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeClickBackgroundClose(YES)
    .LeeCloseComplete(^{
    })
    .LeeShow();
}


- (void)showLevelJwPopDict:(NSDictionary *)qyParm_dict {
    
    QYCLA_XZKnighthoodUpView *view = [[QYCLA_XZKnighthoodUpView alloc] init];
    view.model = qyParm_dict;
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .LeeHeaderColor([UIColor clearColor])
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = view;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeMaxWidth(kScaleWidth(290))
    .LeeClickBackgroundClose(YES)
    .LeeShow();
}





- (void)onConnSucc {
    kLog(@"--IM连接成功");
    [QYCLA_YZEUIKit sharedInstance].qyParm_netStatus = TNet_Status_Succ;
    
    self.qyParm_imNetReconnectCount = 0;
    
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOIMNetStatusChangeNotification object:nil];
}




- (void)onConnFailed:(int)code err:(NSString*)err {
    kLog(@"--IMonConnFailed--code=%d--err=%@", code, err);
    [QYCLA_YZEUIKit sharedInstance].qyParm_netStatus = TNet_Status_ConnFailed;
    [Toast showTipsViewWithString:@"由于网络波动，房间消息服务已断开，请检测网络并重新进入房间。"];
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOIMNetStatusChangeNotification object:nil];
}




- (void)onDisconnect:(int)code err:(NSString*)err {
    kLog(@"--IM网络连接断开--code=%d--err=%@", code, err);
    [QYCLA_YZEUIKit sharedInstance].qyParm_netStatus = TNet_Status_Disconnect;
    
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOIMNetStatusChangeNotification object:nil];
}





- (void)onConnecting {
    kLog(@"--IM连接中");
    [QYCLA_YZEUIKit sharedInstance].qyParm_netStatus = TNet_Status_Connecting;
    
    self.qyParm_imNetReconnectCount += 1;
    
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOIMNetStatusChangeNotification object:nil];
    
    if (self.qyParm_imNetReconnectCount >=3) {
        [Toast showTipsViewWithString:@"由于网络波动，房间消息服务已断开，请检测网络并重新进入房间。"];
    }
    
}

- (QYCLA_YZEUIKitConfig *)getConfig
{
    return _config;
}


- (void)sendLocalIMData:(NSMutableDictionary *)data groupId:(NSString *)groupId{
    MJWeakSelf
    [self qyParm_sendCustomImWithData:data groupId:groupId qySucHandler:^{
        [weakSelf rectivedMess:data msgSeq:0];
    } failHandler:^(int code, NSString * _Nonnull msg) {
        [Toast showTipsViewWithString:msg];
    }];
}

@end
