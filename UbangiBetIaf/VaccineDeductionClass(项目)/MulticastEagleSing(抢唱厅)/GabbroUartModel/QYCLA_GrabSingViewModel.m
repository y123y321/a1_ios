

#import "QYCLA_GrabSingViewModel.h"
#import "QYCLA_XZGrabSingerBaseVC.h"
#import "QYCLA_XZSingingHallVC.h"
#import "LEEAlert.h"
#import "QYCLA_XZSingingHallVC.h"
#import "QYCLA_VoiceRoomTool.h"

@implementation QYCLA_GrabSingViewModel

+ (instancetype)sharedMusicRoom {
    static QYCLA_GrabSingViewModel *_sharedTXIM = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedTXIM = [[super alloc] init];
    });
    return _sharedTXIM;
}

+ (void)CreatMatchRoomSuccessHandler:(void (^)(id _Nonnull))successHandler {
    
    QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
    if (![model.account_login_method_flg isEqualToString:@"Y"]) {


        [QYCLA_YZEGlobalTool qyFunc_checkBindPhoneWithMessage:@"游客模式需要绑定手机号码~"];
        return;
    }

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/createTeamRoom") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(responseObject);
        }
        
        NSDictionary *d = [responseObject objectForKey:@"d"];


        QYCLA_GameRoomBaseModel *model = [QYCLA_GameRoomBaseModel yy_modelWithJSON:d.yy_modelToJSONString];
        model.room_type = kHMD("team");

        [model.room_user_info  enumerateObjectsUsingBlock:^(XZRoomUserInfoModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if ([obj.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && idx == 0) {
                model.isSelfHomeowner = true;
            }
            
            if ([obj.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] ) {
                model.myInfo = obj;
                model.mySeatNum = idx;
            }
        }];
        
        if ([QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
            XZSharedMusicRoom.roomId = model.team_id;
            QYCLA_XZGrabSingerBaseVC *vc = [[QYCLA_XZGrabSingerBaseVC alloc] init];
            vc.model = model;
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)GetaTeamRoomListPage:(NSInteger)page url:(nonnull NSString *)url qySucHandler:(void (^)(NSArray * _Nonnull,NSString *rule_href))successHandler tableView:(UITableView *)tableView {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSDictionary *d = [responseObject valueForKey:@"d"];


        NSArray *list = [d objectForKey:@"list"];


        
        
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_GameRoomModel class] json:list.yy_modelToJSONString];
        
        if (successHandler) {
            successHandler(arr,[d valueForKey:kHMD("rule_href")]);

        }
        
        if (list.count < qyParm_MCOListMaxcount) {
            [tableView.mj_footer setHidden:true];
            [tableView.mj_footer setHidden:true];
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } showLoading:YES];
}

+ (void)GoTeamRoomWithRoomId:(NSString *)roomId type:(XZGrabSingType)type qySucHandler:(void (^)(NSArray * _Nonnull))successHandler {
    
    QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
    if (![model.account_login_method_flg isEqualToString:@"Y"]) {


        [Toast showTipsViewWithString:@"游客模式暂时无法创建或者进入组队房"];
        return;
    }
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("team_id")] = roomId;

    parameters[kHMD("enter_type")] = [QYCLA_GrabSingViewModel getType:type];

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/enterTeamRoom") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject objectForKey:@"d"];


        QYCLA_GameRoomBaseModel *model = [QYCLA_GameRoomBaseModel yy_modelWithJSON:d.yy_modelToJSONString];
        model.room_type = kHMD("team");

        [model.room_user_info  enumerateObjectsUsingBlock:^(XZRoomUserInfoModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if ([obj.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && idx == 0) {
                model.isSelfHomeowner = true;
            }
            if ([obj.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                model.myInfo = obj;
                model.mySeatNum = idx;
            }
        }];
        
        model.team_id = [NSString stringWithFormat:@"%@",model.team_id];

        XZSharedMusicRoom.roomId = model.team_id;
        kLog(@"xzxz-- %@",XZSharedMusicRoom.roomId);
        QYCLA_XZGrabSingerBaseVC *vc = [[QYCLA_XZGrabSingerBaseVC alloc] init];
        vc.model = model;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
}

+ (void)GetGameUserStatusGameId:(NSString *)gameId qySucHandler:(void (^)(id _Nonnull))successHandler {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("game_id")] = gameId;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/getGameUserStatus") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler([responseObject objectForKey:@"d"]);


        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
}


+ (void)GoGameRoomId:(NSString *)roomId InvitationCode:(NSString *)invitationCode enter_type:(NSString *)enter_type qySucHandler:(void (^)(id _Nonnull))successHandler {
    roomId = [NSString stringWithFormat:@"%@",roomId];

    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("game_id")] = roomId;

    parameters[kHMD("invite_user_id")] = invitationCode;

    parameters[kHMD("enter_type")] = enter_type;

    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    if (JPSEInstance.qyParm_gameId.isNotBlank) {
        JPSEInstance.qyParm_suspensionView = nil;
        JPSEInstance.qyParm_gameId = @"";


        [QYCLA_MGJRouter openURL:kHMD("xz_/backAction") withUserInfo:@{@"type" : kHMD("back")} completion:nil];

    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/enterGameRoom") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject objectForKey:@"d"];


        QYCLA_GameRoomBaseModel *model = [QYCLA_GameRoomBaseModel yy_modelWithJSON:d.yy_modelToJSONString];
        model.myInfo = [XZRoomUserInfoModel yy_modelWithJSON:[QYCLA_UserDefaults qyFunc_getUserModel].yy_modelToJSONString];
        model.room_type = kHMD("game");

        if (enter_type.isNotBlank) {
            model.room_back = kHMD("back");

        }
        [model.game_user enumerateObjectsUsingBlock:^(XZRoomUserInfoModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if ([obj.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] ) {
                model.myInfo = obj;
            }
        }];
        
        if ([model.room_user_type isEqualToString:kHMD("onlookers")]) {

            NSDictionary *userDict = [[QYCLA_UserDefaults qyFunc_getUserModel] yy_modelToJSONObject];
            model.myInfo = [XZRoomUserInfoModel yy_modelWithDictionary:userDict];
        }
        
        if (model.music_question_list.count > 1) {
            [model.music_question_list enumerateObjectsUsingBlock:^(XZMusicQuestionListModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                obj.music_Index = idx;
                if ([obj.music_question_id isEqualToString:model.music_game_question.music_question_id]) {
                    model.music_game_question.music_Index = obj.music_Index;
                }
            }];
        }
        
        if (model.music_question_list.count == 1) {
            model.music_game_question = model.music_question_list.firstObject;
        }
        model.game_id = roomId;
        
        XZSharedMusicRoom.roomId = roomId;
        JPSEInstance.qyParm_gameId = roomId;
        
        if ([[QYCLA_YZEGlobalTool getCurrentUIVC] isKindOfClass:[QYCLA_XZGrabSingerBaseVC class]]) {
            
            QYCLA_XZGrabSingerBaseVC *vc = [QYCLA_YZEGlobalTool getCurrentUIVC];
            [vc loginOutZego];
            
        }
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            QYCLA_XZSingingHallVC *vc = [[QYCLA_XZSingingHallVC alloc] init];
            vc.model = model;
            [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:true];
        });
        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
    
}

+ (void)readyActionWithType:(BOOL)isReady qySucHandler:(void (^)(NSArray * _Nonnull))successHandler {
    
    NSString *type = isReady ? kHMD("ready") : kHMD("not_ready");

    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"type"] = type;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/ready") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:true];
    
}

+ (void)exitTeamRoomSuccessHandler:(void (^)())successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/exitTeamRoom") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler();
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
}

+ (void)exitGameRoomSuccessHandler:(void (^)())successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/exitGameRoom") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler();
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } showLoading:true];
    
}
+ (void)leaveGameRoomSuccessHandler:(void (^)())successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/profile/leaveRoom" pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {


        
        if (successHandler) {
            successHandler();
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } showLoading:true];
    
}

+ (void)QuickStartFastSuccessHandler:(void (^)(id _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/fastMatch") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)NewQuickStartFastSuccessHandler:(void (^)(id _Nonnull))successHandler{
    [QYCLA_BuriedPointTool insertPointType:PointMusicQuickMatch];
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/fastEnterTeam") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(responseObject[@"d"]);


        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];

}

+ (void)teamLeaveSeatSuccessHandler:(void (^)(id _Nonnull))successHandler {

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/teamLeaveSeat") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}


+ (void)teamEnterSeatSuccessHandler:(void (^)(id _Nonnull))successHandler {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/musicgame/teamEnterSeat") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}


+ (void)StartGameSuccessHandler:(void (^)(id _Nonnull))successHandler {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/musicgame/startGame") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}


+ (void)BegainStartSuccessHandler:(void (^)(id _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/match") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)cannleFastSuccessHandler:(void (^)(id _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/cancelMatch") pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}


+ (void)GetInvitationListPage:(NSInteger)page type:(NSString *)type qySucHandler:(void (^)(QYCLA_RecentlyModel *model))successHandler tableView:(UITableView *)tableView {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("get_type")] = type;

    parameters[@"page"] = @(page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/getInviteUserList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        NSDictionary *d = [responseObject valueForKey:@"d"];


        
        QYCLA_RecentlyModel *model = [QYCLA_RecentlyModel yy_modelWithDictionary:d];
        
        if (successHandler) {
            successHandler(model);
        }
        if (model.user_list.count < qyParm_MCOListMaxcount) {
            [tableView.mj_footer setHidden:true];
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } showLoading:YES];
}

+ (void)GetOnlookerListPage:(NSInteger)page gameId:(nonnull NSString *)gameId  qySucHandler:(void (^)(NSArray *wgList))successHandler tableView:(UITableView *)tableView isTeam:(BOOL)isTeam{
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);


    parameters[isTeam?kHMD("team_id"):kHMD("game_id")] = gameId;

    [[RequestManager shareInstance] qyFunc_requestWithPath:isTeam?kHMD("user/musicgame/teamOnlookers"):kHMD("user/Musicgame/onlookersList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        NSDictionary *d = [responseObject valueForKey:@"d"];


        
        NSArray *list = [d valueForKey:@"list"];


        
        NSArray *arr = [NSArray yy_modelArrayWithClass:[XZUserListModel class] json:list.yy_modelToJSONString];
        
        if (successHandler) {
            successHandler(arr);
        }
        if (list.count < qyParm_MCOListMaxcount) {
            [tableView.mj_footer setHidden:true];
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } showLoading:YES];
}

+ (void)GetGameEndRankListWithGame_id:(NSString *)game_id qySucHandler:(void (^)(NSArray * _Nonnull, XZRoomUserInfoModel * _Nonnull,NSDictionary *data))successHandler {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("game_id")] = game_id;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/musicGameRanking") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];


        
        NSArray *game_user = [d valueForKey:kHMD("game_user")];

        
        NSDictionary *myInfo = [d valueForKey:kHMD("my_rank")];

        
        NSArray *dataArr = [NSArray yy_modelArrayWithClass:[XZRoomUserInfoModel class] json:game_user.yy_modelToJSONString];
        
        XZRoomUserInfoModel *my_rank = [XZRoomUserInfoModel yy_modelWithDictionary:myInfo];
        if (successHandler) {
            successHandler(dataArr, my_rank,d);
        }
        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
    
}

+ (void)RemoveTeamUserId:(NSString *)userId qySucHandler:(void (^)(NSArray * _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/removeTeamUser") pamameters:@{kHMD("to_user_id") : userId} qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)SendInvitationWithUserId:(NSString *)userId qySucHandler:(void (^)(id _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/InviteUser") pamameters:@{kHMD("to_user_id") : userId} qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)LockWheatWithUserId:(NSString *)userId type:(BOOL)type qySucHandler:(void (^)(NSDictionary * _Nonnull))successHandler {
    
    NSString *lock_status = type ? @"Y" : @"N";


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/lockSound") pamameters:@{kHMD("to_user_id") : userId,kHMD("lock_status") : lock_status} qySucHandler:^(id  _Nonnull responseObject) {

        
        if (successHandler) {
            successHandler(nil);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)ShareTextPlatform:(SSDKPlatformType)platform text:(NSString *)text qySucHandler:(void (^)(SSDKPlatformType type))successHandler{
    
    
    NSMutableDictionary *params = [NSMutableDictionary dictionary];
    
    
    if (platform == SSDKPlatformTypeSinaWeibo) {
        [params SSDKSetupSinaWeiboShareParamsByText:text
                                              title:nil
                                             images:nil
                                              video:nil
                                                url:nil
                                           latitude:0
                                          longitude:0
                                           objectID:0
                                     isShareToStory:false
                                               type:SSDKContentTypeText];
        
    } else {
        
        [params SSDKSetupShareParamsByText:text images:nil url:nil title:nil type:SSDKContentTypeText];
    }
    
    
    
    
    [ShareSDK share:platform parameters:params onStateChanged:^(SSDKResponseState state, NSDictionary *userData, SSDKContentEntity *contentEntity, NSError *error) {
        
        switch (state) {
            case SSDKResponseStateUpload:
                break;
            case SSDKResponseStateSuccess:
                
                if (successHandler) {
                    successHandler(platform);
                }
                
                break;
            case SSDKResponseStateFail:
            {
                kLog(@"--%@",error.description);
                break;
            }
            case SSDKResponseStateCancel:
                break;
                
            default:
                break;
        }
    }];
    
}

+ (void)GetCodeTeamId:(NSString *)teamId UserId:(NSString *)userId invite:(NSString *)invite qySucHandler:(void (^)(NSDictionary *dict))successHandler {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    
    if (userId.isNotBlank) {
        parameters[@"user_id"] = userId;


    } else {
        parameters[kHMD("invite_code")] = invite;

    }
    parameters[kHMD("team_id")] = teamId;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/inviteCodeUser") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *dict = [responseObject objectForKey:@"d"];


        if (successHandler) {
            successHandler(dict);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)GrabSingQuestion_id:(NSString *)question_id qySucHandler:(void (^)(id _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/grabSing") pamameters:@{kHMD("question_id") : question_id} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *dict = [responseObject objectForKey:@"d"];


        if (successHandler) {
            successHandler(dict);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:false];
}

+ (void)BegainHeartbeatGameId:(NSString *)gameId type:(NSString *)type{
   

    

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/heartbeat") pamameters:@{@"room_id" : gameId , kHMD("room_type") : type} qySucHandler:^(id  _Nonnull responseObject) {


        if ([type isEqualToString:kHMD("musicTeam")]) {

            if ([[responseObject objectForKey:@"d"] objectForKey:kHMD("game_id")]) {


                NSString *str = [NSString stringWithFormat:@"%@",[[responseObject objectForKey:@"d"] objectForKey:@"game_id"]];
                if (str.integerValue > 0) {
                    [QYCLA_MGJRouter openURL:[QYCLA_MGJRouter generateURLWithPattern:kHMD("XZGrabSingerBaseVCGoRoomCloseTime/:game_id") parameters:@[str]]];

                }
            }
        }
        kLog(@"xzxz-游戏房间的心跳正常")
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        kLog(@"xzxz-游戏房间的心跳不正常 --- %@",error);
    }];
}


+ (void)ListBegainHeartbeatType:(NSString *)type{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/pageHeartBeat") pamameters:@{@"category" :type} qySucHandler:^(id  _Nonnull responseObject) {
        kLog(@"xzxz-列表的心跳正常")
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

+ (void)showCardWithUserId:(NSString *)userId qySucHandler:(void (^)(NSDictionary * _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/gameUserInfo") pamameters:@{kHMD("to_user_id"):userId} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *dict = [responseObject objectForKey:@"d"];


        if (successHandler) {
            successHandler(dict);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (NSString *)getType:(XZGrabSingType)type {
    NSString *string = @"";


    switch (type) {
        case XZGrabSingTypeHall:
            string = kHMD("hall");

            break;
        case XZGrabSingTypeCreate:
            string = kHMD("create");

            break;
        case XZGrabSingTypeFastmatch:
            string = kHMD("fast_match");

            break;
        case XZGrabSingTypeProfile:
            string = kHMD("profile");

            break;
        case XZGrabSingTypeShare:
            string = kHMD("share");

            break;
        case XZGrabSingTypeReturn:
            string = kHMD("return");

            break;
        default:
            break;
    }
    return string;
}


+ (void)checkSelfISRoom {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/Musicgame/userMusicRoomInfo") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dict = [responseObject objectForKey:@"d"];


        
        NSString *room_type = [dict valueForKey:kHMD("room_type")];

        NSString *room_id = kstrForMat([dict valueForKey:@"room_id"], @"");


        
        if ([room_type isEqualToString:kHMD("live_room")]) {

            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                LEEAlert.alert.config
                .LeeAddContent(^(UILabel * _Nonnull label) {
                    label.text = @"未结束直播，是否重新进入";
                    label.font = kGlobelRegularFont(12);
                    label.textColor = kTitleColor666;
                })
                .LeeAddAction(^(LEEAction * _Nonnull action) {
                    action.title = @"结束直播";
                    action.titleColor = kTitleColor666;
                    action.font = kGlobelRegularFont(14);
                    action.clickBlock = ^{
                        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/live/end") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

                        } qyFiaHandler:^(NSError * _Nonnull error) {
                        }];
                    };
                })
                .LeeAddAction(^(LEEAction * _Nonnull action) {
                    action.title = @"继续直播";
                    action.titleColor = kThemeColor;
                    action.font = kGlobelRegularFont(14);
                    action.clickBlock = ^{
                        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {


                        }];
                    };
                })
                .LeeQueue(true)
                .LeeShow();
                
            });

            
            
            return;
        }
        
        if ([room_type isEqualToString:kHMD("music_team")] || !room_id.isNotBlank || room_id.intValue <= 0) {

            if ([room_type isEqualToString:kHMD("music_team")]) {

                
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    
                    [QYCLA_GrabSingViewModel exitTeamRoomSuccessHandler:^{
                        
                    }];
                    
                });
            }
            return;
        }
        
        
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            
            LEEAlert.alert.config
            .LeeAddContent(^(UILabel * _Nonnull label) {
                label.text = @"对局未结束，是否尝试重新进入";
                label.font = kGlobelRegularFont(12);
                label.textColor = kTitleColor666;
            })
            .LeeAddAction(^(LEEAction * _Nonnull action) {
                action.title = @"取消";
                action.titleColor = kTitleColor666;
                action.font = kGlobelRegularFont(14);
                action.clickBlock = ^{
                    [QYCLA_GrabSingViewModel leaveGameRoomSuccessHandler:^{
                        
                    }];
                };
            })
            .LeeAddAction(^(LEEAction * _Nonnull action) {
                action.title = @"确认";
                action.titleColor = kThemeColor;
                action.font = kGlobelRegularFont(14);
                action.clickBlock = ^{
                    if ([room_type isEqualToString:kHMD("music_game")]) {

                        
                        [QYCLA_GrabSingViewModel GoGameRoomId:room_id InvitationCode:nil enter_type:kHMD("return") qySucHandler:^(id  _Nonnull model) {

                            
                        }];
                    }
                };
            })
            .LeeShow();
            
        });
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)AddSingerId:(NSString *)SingerId qySucHandler:(void (^)(NSDictionary * _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/music/get") pamameters:@{kHMD("music_question_id") : SingerId} qySucHandler:^(id  _Nonnull responseObject) {

        [Toast showTipsViewWithString:@"已添加到【我的挑战】"];
        
        if (successHandler) {
            successHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:false];
    
}
@end
