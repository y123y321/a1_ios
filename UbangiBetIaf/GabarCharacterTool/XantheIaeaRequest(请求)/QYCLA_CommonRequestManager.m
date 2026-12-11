
#import "QYCLA_CommonRequestManager.h"

#import "QYCLA_JPSuspensionEntrance.h"

#import "QYCLA_YZEUIKit.h"
#import "QYCLA_YCMenuView.h"


@implementation YZEBasicBannerModel

- (void)setCarousel_target_type:(NSString *)carousel_target_type {
    _carousel_target_type = carousel_target_type;
    
    if ([carousel_target_type isEqualToString:kHMD("recharge")]) {

        self.qyParm_targetType = YZEAppTargetRecharge;
    } else if ([carousel_target_type isEqualToString:kHMD("inviteFriend")]) {

        self.qyParm_targetType = YZEAppTargetShare;
    } else if ([carousel_target_type isEqualToString:kHMD("download")]) {


        self.qyParm_targetType = YZEAppTargetDownload;
    } else if ([carousel_target_type isEqualToString:kHMD("room")]){


        self.qyParm_targetType = YZEAppTargetRoom;
    }else{
        self.qyParm_targetType = YZEAppTargetWeb;
    }
    
}
@end

@implementation QYCLA_CommonRequestManager

+ (void)qyFunc_getCustomerSupportURL:(void (^)(NSString *url))completion {
    if ([QYCLA_UserDefaults qyFunc_getUserModel].key_id.length != 32) {
        [Toast showTipsViewWithString:@"请先登录 App"];
        return;
    }

    [[RequestManager shareInstance] qyFunc_requestWithPath:@"support/entry" pamameters:@{}
        qySucHandler:^(NSDictionary *response) {
            NSDictionary *data = [response[@"d"] isKindOfClass:[NSDictionary class]] ? response[@"d"] : @{};
            NSString *url = [data[@"customer_service_url"] isKindOfClass:[NSString class]]
                ? data[@"customer_service_url"] : @"";
            NSURLComponents *entry = [NSURLComponents componentsWithString:url];
            NSURLComponents *api = [NSURLComponents componentsWithString:YZEApiUrl ?: @""];
            NSString *scheme = entry.scheme.lowercaseString;
            BOOL https = [scheme isEqualToString:@"https"];
            BOOL local = [scheme isEqualToString:@"http"] && [entry.host.lowercaseString isEqualToString:@"a1api.localhost"]
                && [YZEJPushEnvironment isEqualToString:@"dev"];
            NSInteger defaultPort = https ? 443 : 80;
            NSInteger entryPort = entry.port ? entry.port.integerValue : defaultPort;
            NSInteger apiPort = api.port ? api.port.integerValue : defaultPort;
            NSCharacterSet *nonHex = [[NSCharacterSet characterSetWithCharactersInString:@"0123456789abcdef"] invertedSet];
            if ((!https && !local) || ![scheme isEqualToString:api.scheme.lowercaseString] ||
                ![entry.host.lowercaseString isEqualToString:api.host.lowercaseString] || entryPort != apiPort ||
                ![entry.percentEncodedPath isEqualToString:@"/support-ui/index.html"] || entry.user || entry.password ||
                entry.query || entry.percentEncodedFragment.length != 64 ||
                [entry.percentEncodedFragment rangeOfCharacterFromSet:nonHex].location != NSNotFound) {
                [Toast showTipsViewWithString:@"客服页面地址无效"];
                return;
            }
            if (completion) completion(url);
        } qyFiaHandler:^(NSError *error) {} showLoading:YES];
}

+ (void)qyFunc_openCustomerSupport {
    [self qyFunc_getCustomerSupportURL:^(NSString *url) {
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:url];
    }];
}


+ (void)qyFunc_userEditInfoWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(void))successHander {
    [self qyFunc_userEditInfoWithParameters:parameters qySucHandler:successHander otherHandler:^{
    }];;
}


+ (void)qyFunc_userEditInfoWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(void))successHander otherHandler:(void (^)(void))otherHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOUserUpdateInfo pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
          NSDictionary *data = [responseObject valueForKey:@"d"];




            
            QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
            
            QYCLA_UserModel *new = [QYCLA_UserModel qyFunc_modelWithJson:data];
            
        
            qyParm_userModel.user_nickname = new.user_nickname;
            qyParm_userModel.user_avatar = new.user_avatar;
            qyParm_userModel.user_avatar_frame = new.user_avatar_frame;
            qyParm_userModel.user_frame_source = new.user_frame_source;
            qyParm_userModel.user_gender = new.user_gender;
            qyParm_userModel.user_intro = new.user_intro;
            qyParm_userModel.user_voice_intro = new.user_voice_intro;
            qyParm_userModel.user_voice_intro_duration = new.user_voice_intro_duration;
            qyParm_userModel.user_birth = new.user_birth;
            qyParm_userModel.user_constellation = new.user_constellation;
            qyParm_userModel.user_profession = new.user_profession;
            qyParm_userModel.user_city = new.user_city;
            qyParm_userModel.user_enter_room_show_flg = new.user_enter_room_show_flg;
            qyParm_userModel.user_rank_show_flg = new.user_rank_show_flg;
            qyParm_userModel.user_enter_room_info_show_flg = new.user_enter_room_info_show_flg;
            qyParm_userModel.receive_order_demand_notice_flg = new.receive_order_demand_notice_flg;
            qyParm_userModel.user_sound_type = new.user_sound_type;

            [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
            
            QYCLA_UserDetailModel *qyParm_userDetailModel = [QYCLA_UserDetailModel qyFunc_modelWithJson:data];
            [QYCLA_UserDefaults qyFunc_storeUserDetailModel:qyParm_userDetailModel];
            if (successHander) {
                successHander();
            }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        if (otherHandler) {
            otherHandler();
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:nil showLoading:YES];
    
}




+ (void)qyFunc_getBannerwithType:(NSString *)type qySucHandler:(void (^)(NSArray <YZEBasicBannerModel *>* qyParm_bannerArray))qySucHandler {
    [QYCLA_CommonRequestManager qyFunc_getBannerwithTypeBySVGA:type qySucHandler:^(NSArray<YZEBasicBannerModel *> * _Nonnull qyParm_bannerArray, NSString * _Nonnull svga) {
        if (qySucHandler) {
            qySucHandler(qyParm_bannerArray);
        }
    }];
}

+ (void)qyFunc_getBannerwithTypeBySVGA:(NSString *)type qySucHandler:(void (^)(NSArray <YZEBasicBannerModel *>* qyParm_bannerArray,NSString *svga))qySucHandler {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"type"] = type;

    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOBasicBanner pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSArray *array = [data valueForKey:kHMD("carousel")];
        
        NSString *svg = [data valueForKey:kHMD("svga_bg")];

        if (!svg.isNotBlank) {
            svg = @"";

        }
        NSMutableArray *temple = [NSMutableArray array];
        for (NSDictionary *dic in array) {
            YZEBasicBannerModel * model = [YZEBasicBannerModel qyFunc_modelWithJson:dic];
            [temple addObject:model];
        }
        if (qySucHandler) {
            qySucHandler([temple copy],svg);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:NO];
}

+ (void)qyFunc_getSelfUserInfoWithSuccessHandler:(void (^)(void))qySucHandler {
    

    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSelfUserInfo pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
        QYCLA_UserModel *activeUser = [QYCLA_UserDefaults qyFunc_getUserModel];
        if ([qyParm_userModel.user_id isEqualToString:activeUser.user_id]) {
            qyParm_userModel.key_id = activeUser.key_id;
        }
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
      
        if (qySucHandler) {
            qySucHandler();
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

+ (void)qyFunc_getUserInfoWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler qyParm_endRefresh:(void (^)(void))qyParm_endRefresh showLoading:(BOOL)showLoading {

    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = user_id;
    parameters[kHMD("show_gift_list")] = @"N";
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:qyParm_endRefresh showLoading:showLoading];
    
    
}

+ (void)qyFunc_getTechnicianInfoWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler qyParm_endRefresh:(void (^)(void))qyParm_endRefresh showLoading:(BOOL)showLoading {

    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = user_id;

 
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/chatInfo") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:qyParm_endRefresh showLoading:showLoading];
    
    
}


+ (void)qyFunc_getConfigInfoWithSuccessHandler:(void (^)(void))qySucHandler {
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOConfigInfo pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        QYCLA_ConfigModel *qyParm_configModel = [QYCLA_ConfigModel qyFunc_modelWithJson:data];
        qyParm_configModel.decorationAndAvatarScale = 88 * 1.0 / 65;
        [QYCLA_UserDefaults qyFunc_storeConfigModel:qyParm_configModel];
        if (qySucHandler) {
            qySucHandler();
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


+ (void)qyFunc_userEnterRoomWithRoom_id:(NSString *)room_id room_password:(NSString *)room_password inviteUserId:(NSString *)inviteUserId qySucHandler:(void (^)(id responseObject))qySucHandler otherCodeHandler:(void (^)(id responseObject))otherCodeHandler {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    if (room_id.isNotBlank) {
        parameters[@"room_id"] = room_id;



    }
    if (room_password.isNotBlank) {
        parameters[kHMD("room_auth")] = room_password;

    }
    
    if (inviteUserId.isNotBlank) {
        parameters[kHMD("invite_user_id")] = inviteUserId;

    }
    parameters[@"client_send_flg"] = @"Y";




    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCORoomEnter pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
        NSMutableDictionary *parameters2 = [NSMutableDictionary dictionary];

        if (room_id.isNotBlank) {
            parameters2[@"room_id"] = room_id;



        }
        if (inviteUserId.isNotBlank) {
            parameters2[kHMD("invite_user_id")] = inviteUserId;

        }
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/sendJoinPush") pamameters:parameters2 qySucHandler:^(id  _Nonnull responseObject) {

            NSString *send_flg = responseObject[@"d"][kHMD("send_flg")];
            if (![send_flg isEqualToString:@"Y"]) {
                return;
            }
            NSDictionary *data = responseObject[@"d"][kPushData];
            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:data groupId:room_id];

        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        if (otherCodeHandler) {
            otherCodeHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:nil showLoading:YES];
}


+ (void)qyFunc_enterHostSeatWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler qyParm_endRefresh:(void(^)(void))qyParm_endRefresh {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = room_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/enterHostSeat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        if (qyParm_endRefresh) {
            qyParm_endRefresh();
        }
    } showLoading:NO];
    
}


+ (void)qyFunc_enterSeatWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler qyParm_endRefresh:(void(^)(void))qyParm_endRefresh {
    
    parameters[@"client_send_flg"] = @"Y";




    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/enterSeat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        if (responseObject[@"d"][kPushData]) {
            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:responseObject[@"d"][kPushData] groupId:parameters[@"room_id"]];
        }

        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
        if (qyParm_endRefresh) {
            qyParm_endRefresh();
        }
        
    } showLoading:NO];
    
}

+ (void)qyFunc_leaveSeatWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler  {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = room_id;



    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/leaveSeat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

+ (void)qyFunc_leaveSeatSalerWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = room_id;
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/biding_room/bidderApplyQuit") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


+ (void)qyFunc_inviteSeatWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/inviteSeat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}
+ (void)qyFunc_letLeaveSeatWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setLeaveSeat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}

+ (void)qyFunc_openSeatMicWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    parameters[kHMD("voice_flg")] = @"Y";




    [self qyFunc_openOrCloseSeatMicWithParameters:parameters qySucHandler:qySucHandler];
    
}

+ (void)qyFunc_closeSeatMicWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    parameters[kHMD("voice_flg")] = @"N";




    [self qyFunc_openOrCloseSeatMicWithParameters:parameters qySucHandler:qySucHandler];
    
}

+ (void)qyFunc_openOrCloseSeatMicWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
  
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setVoiceFlg") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


+ (void)qyFunc_followUserWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = user_id;

    parameters[kHMD("remove_flg")] = @"N";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/setFollow") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




         
         NSString *room_collect_flg = [data valueForKey:kHMD("room_collect_flg")];

         NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
         
         NSMutableDictionary *object = [NSMutableDictionary dictionary];
         object[@"user_id"] = user_id;



         
         [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOFollowUserSuccessNotification object:object];
         
         if (room_id.isNotBlank && ![room_id isEqualToString:@"0"] && [room_collect_flg isEqualToString:@"N"]) {




             
             [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"关注用户成功！\n是否要收藏TA的聊天室呢？" leftTitle:@"取消"  rightRititle:@"收藏" rightAction:^{
                 [self qyFunc_setCollectionWithRoom_id:room_id qySucHandler:^(id  _Nonnull responseObject) {
                     
                 }];

             }];

             
         }
         
        
         
         if (qySucHandler) {
             qySucHandler(responseObject);
         }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

+ (void)qyFunc_unfollowUserWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = user_id;

    parameters[kHMD("remove_flg")] = @"Y";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/setFollow") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        NSMutableDictionary *object = [NSMutableDictionary dictionary];
        object[@"user_id"] = user_id;



        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOCancelFollowUserNotification object:object];
        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

+ (void)qyFunc_followOrUnfollowUserWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/setFollow") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

+ (void)qyFunc_setAdminWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    parameters[kHMD("remove_flg")] = @"N";




    [self qyFunc_setOrCancelAdminWithParameters:parameters qySucHandler:qySucHandler];
}

+ (void)qyFunc_cancelAdminWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    parameters[kHMD("remove_flg")] = @"Y";

    [self qyFunc_setOrCancelAdminWithParameters:parameters qySucHandler:qySucHandler];
}

+ (void)qyFunc_setOrCancelAdminWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setAdmin") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


+ (void)qyFunc_setForbiddenWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    parameters[kHMD("remove_flg")] = @"N";




    [self qyFunc_setOrCancelForbiddenWithParameters:parameters qySucHandler:qySucHandler];
}

+ (void)qyFunc_cancelForbiddenWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    parameters[kHMD("remove_flg")] = @"Y";




    [self qyFunc_setOrCancelForbiddenWithParameters:parameters qySucHandler:qySucHandler];
}

+ (void)qyFunc_setOrCancelForbiddenWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setChatForbidden") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

+ (void)qyFunc_setKickWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setKick") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

+ (void)qyFunc_roomSetBlackWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    parameters[kHMD("remove_flg")] = @"N";




    [self qyFunc_roomSetOrCancelBlackWithParameters:parameters qySucHandler:qySucHandler];
}

+ (void)qyFunc_roomCancelBlackWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    parameters[kHMD("remove_flg")] = @"Y";




    [self qyFunc_roomSetOrCancelBlackWithParameters:parameters qySucHandler:qySucHandler];
}

+ (void)qyFunc_roomSetOrCancelBlackWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setBlack") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}




+ (void)qyFunc_setCollectionWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = room_id;
    parameters[kHMD("remove_flg")] = @"N";
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setCollect") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

           
           if ([room_id isEqualToString:JPSEInstance.qyParm_currentSuspensionId]) {
                   [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomFollowRoomSuccessNotification object:nil];
   
           }
           
           if (qySucHandler) {
               qySucHandler(responseObject);
           }
           
       } qyFiaHandler:^(NSError * _Nonnull error) {
           
       }];
       
    
}

+ (void)qyFunc_cancelCollectionWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = room_id;



    parameters[kHMD("remove_flg")] = @"Y";




 
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setCollect") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if ([room_id isEqualToString:JPSEInstance.qyParm_currentSuspensionId]) {
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomCancelFollowRoomNotification object:nil];
        }
        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
   
}

+ (void)qyFunc_setOrCancelCollectionWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setCollect") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

+ (void)qyFunc_userSetBlackWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = user_id;

    parameters[kHMD("remove_flg")] = @"N";




    [self qyFunc_userSetOrCancelBlackWithParameters:parameters qySucHandler:qySucHandler];
}

+ (void)qyFunc_userCancelBlackWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = user_id;

    parameters[kHMD("remove_flg")] = @"Y";




    [self qyFunc_userSetOrCancelBlackWithParameters:parameters qySucHandler:qySucHandler];
}


+ (void)qyFunc_userSetOrCancelBlackWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/setBlack") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


+ (void)qyFunc_colloctOrUncolloctWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(void))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/collect") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler();
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
   
}

+ (void)qyFunc_removeAllDialogWithSuccessHandler:(void (^)(void))qySucHandler {
    
    [self qyFunc_removeDialogWithUser_id:@"-1" qySucHandler:qySucHandler];




    
}

+ (void)qyFunc_removeDialogWithUser_id:(NSString *)user_id qySucHandler:(void (^)(void))qySucHandler {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = user_id;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/removeDialog") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler();
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}


+ (void)qyFunc_closeSeatWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    paramter[kHMD("seat_open_flg")] = @"N";




    
    [self qyFunc_openOrCloseSeatWithParameter:paramter qySucHandler:qySucHandler];
    
}

+ (void)qyFunc_openSeatWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    paramter[kHMD("seat_open_flg")] = @"Y";




    
    [self qyFunc_openOrCloseSeatWithParameter:paramter qySucHandler:qySucHandler];
}


+ (void)qyFunc_openOrCloseSeatWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setSeatOpen") pamameters:paramter qySucHandler:^(id  _Nonnull responseObject) {

       
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


+ (void)qyFunc_seatStartCountDownWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    paramter[kHMD("open_flg")] = @"Y";




    
    [self qyFunc_seatStartOrCancelCountDownWithParameter:paramter qySucHandler:qySucHandler];
    
}

+ (void)qyFunc_seatCancelCountDownWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    paramter[kHMD("open_flg")] = @"N";




    
    [self qyFunc_seatStartOrCancelCountDownWithParameter:paramter qySucHandler:qySucHandler];
}


+ (void)qyFunc_seatStartOrCancelCountDownWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/countDown") pamameters:paramter qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


+ (void)qyFunc_clearSeatHoneyWithSeat_number:(NSString *)seat_number room_id:(NSString *)room_id {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = room_id;



    parameters[@"seat_number"] = seat_number;

    parameters[@"client_send_flg"] = @"Y";



    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/resetHeartValue") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (responseObject[@"d"][kPushData]) {

            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:responseObject[@"d"][kPushData] groupId:room_id];

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


+ (void)qyFunc_chooseCoupleWithSeat_number:(NSString *)seat_number room_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = room_id;



    parameters[@"seat_number"] = seat_number;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/selectLikeUser") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

+ (void)qyFunc_guardInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/radio/myGuard") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}

+ (void)qyFunc_buyDecorationWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(BOOL needUpdate))qySucHandler {
    
 
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/buy") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        NSString *user_coin = [NSString stringWithFormat:@"%@", [d valueForKey:@"user_coin"]];
        
        NSString *user_score = [NSString stringWithFormat:@"%@", [d valueForKey:@"user_score"]];
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_coin = user_coin;
        qyParm_userModel.user_score = user_score;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        BOOL needUpdate = [[NSString stringWithFormat:@"%@", [d valueForKey:@"set_flg"]] isEqualToString:@"Y"];
        
        if (qySucHandler) {
            qySucHandler(needUpdate);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}



+(void)qyFunc_userSendSayHiWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(void))successHander{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/sendSayHi") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}




+ (void)qyFunc_requestZoneWithUser_id:(NSString *)user_id posts_id:(NSString *)post_id byView:(UIView *)view{
    [self qyFunc_requestZoneWithUser_id:user_id posts_id:post_id posts_is_selection:@"" byView:view];

}

+ (void)qyFunc_requestZoneWithUser_id:(NSString *)user_id posts_id:(NSString *)post_id posts_is_selection:(NSString *)posts_is_selection byView:(UIView *)view{

//    kWeakObj(view);
    MJWeakSelf
    BOOL qyParm_isPublishBySelf = [[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:user_id];
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = post_id;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/simpleDetail") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
//        kStrongObj(view);

        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSString *is_collect = [NSString stringWithFormat:@"%@", [data valueForKey:@"is_collect"]];
        NSString *qyParm_is_follow = [NSString stringWithFormat:@"%@", [data valueForKey:@"is_follow"]];
        NSString *collectionString;
        if ([is_collect isEqualToString:@"Y"]) {

            collectionString = @"取消收藏";
        } else {
            collectionString = @"收藏";
        }
        
        NSMutableArray *ttitAr = [NSMutableArray array];
        NSMutableArray *blocArr = [NSMutableArray array];
        [ttitAr addObject:collectionString];
        [blocArr addObject:^void() {
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[kHMD("posts_id")] = post_id;
            if ([is_collect isEqualToString:@"Y"]) {

                parameters[kHMD("is_collect")] = @"N";

            } else {
                parameters[kHMD("is_collect")] = @"Y";

            }
            [QYCLA_CommonRequestManager qyFunc_colloctOrUncolloctWithParameters:parameters qySucHandler:^{
                if ([is_collect isEqualToString:@"Y"]) {

                    [Toast showTipsViewWithString:@"取消收藏成功"];
                } else {
                    [Toast showTipsViewWithString:@"收藏成功"];
                }
            }];
        }];

        if (qyParm_isPublishBySelf == YES) {
            [ttitAr addObject:@"删除"];
            [blocArr addObject:^void() {
                NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                parameters[kHMD("posts_id")] = post_id;
                [weakSelf deletePosts:parameters];
            }];
        } else {
            NSString *attentionString = @"关注";
            if ([qyParm_is_follow isEqualToString:@"Y"]) {

                attentionString = @"取消关注";
            }
            [ttitAr insertObject:attentionString atIndex:0];
            [blocArr insertObject:^void() {
                if ([qyParm_is_follow isEqualToString:@"Y"]) {

                    [QYCLA_CommonRequestManager qyFunc_unfollowUserWithUser_id:user_id qySucHandler:^(id  _Nonnull responseObject) {
                        [Toast showTipsViewWithString:@"取消关注成功"];
                    }];
                } else {
                    [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:user_id qySucHandler:^(id  _Nonnull responseObject) {
                        [Toast showTipsViewWithString:@"关注成功"];
                    }];
                }
            } atIndex:0];
            [ttitAr addObject:@"举报"];
            [blocArr addObject:^void() {
                [QYCLA_YZEGlobalTool qyFunc_showTextTitle:@"填写举报理由" content:@"" rightRititle:@"提交举报" rightAction:^(NSString * _Nonnull str) {
                    NSMutableDictionary *parameter2s = [NSMutableDictionary dictionary];
                    parameter2s[kHMD("posts_id")] = post_id;
                    parameter2s[kHMD("report_content")] = str;
                    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/report") pamameters:parameter2s qySucHandler:^(id  _Nonnull responseObject) {
                        [Toast showTipsViewWithString:@"系统已经收到您的举报!"];
                    } otherCodeHandler:^(id  _Nonnull responseObject) {
                    } qyFiaHandler:^(NSError * _Nonnull error) {
                    } qyParm_endRefresh:^{
                    } showLoading:YES];
                }];

            }];
            if (posts_is_selection.isNotBlank) {
                if ([QYCLA_UserDefaults qyFunc_getUserModel].roleType == YZEUserRoleSuperAdmin) {
                    [ttitAr addObject:[posts_is_selection isEqualToString:@"Y"]?@"取消推荐":@"推荐"];
                    [blocArr addObject:^void() {
                        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"sure？" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
                            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                            parameters[kHMD("posts_id")] = post_id;
                            parameters[kHMD("cancel_flg")] = [posts_is_selection isEqualToString:@"Y"]?@"Y":@"N";

                            [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/cancelRecommend") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                                [Toast showTipsViewWithString:@"操作成功~"];
                            } qyFiaHandler:^(NSError * _Nonnull error) {
                            } showLoading:YES];
                        }];
                    }];
                    [ttitAr addObject:@"删除"];
                    [blocArr addObject:^void() {
                        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                        parameters[kHMD("posts_id")] = post_id;
                        [QYCLA_YZEGlobalTool qyFunc_showTextTitle:@"填写删除备注" content:@"" rightRititle:@"删除" rightAction:^(NSString * _Nonnull str) {
                            parameters[kHMD("remark")] = str;
                            [weakSelf deletePosts:parameters];
                        }];

                    }];
                }
            }
            
        }
        
        
        NSMutableArray *arr1 = [NSMutableArray array];
        for (int i = 0; i < ttitAr.count; i++) {
            YCMenuAction *action1 = [YCMenuAction actionWithTitle:ttitAr[i] image:nil handler:^(YCMenuAction *action) {
                void (^click22)(void) = blocArr[i];
                click22();
            }];
            [arr1 addObject:action1];
        }
        if (arr1.count > 0) {
            QYCLA_YCMenuView *qyParm_menuView = [QYCLA_YCMenuView menuWithActions:arr1 width:kScaleWidth(80) relyonView:view];
            qyParm_menuView.qyParm_isReverse = false;
            qyParm_menuView.needBackView = true;
            qyParm_menuView.qyParm_menuColor = kWhiteColor;
            qyParm_menuView.qyParm_menuCellHeight = kScaleWidth(40);
            qyParm_menuView.qyParm_textFont = kGlobelRegularFont(14);
            qyParm_menuView.textColor = kTitleColor222;
            qyParm_menuView.qyParm_cornerRaius = 4;
            [qyParm_menuView show];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

+ (void)deletePosts:(NSDictionary *)parameters {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/delete") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController popViewControllerAnimated:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:YES];
}




+ (void)qyFunc_getSelectInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(NSArray * responseObject))qySucHandler{
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSelectBase pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSString *select = responseObject[@"d"][kHMD("select")];

        if (qySucHandler) {
            qySucHandler([select componentsSeparatedByString:@","]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

+ (void)qyFunc_getLoginCodeWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(NSArray * responseObject))qySucHandler{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("account/verifycode/register") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            qySucHandler(responseObject);
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}



+ (void)qyFunc_settingPwdWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/profile/settingPassword") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        if (qySucHandler) {
            qySucHandler(responseObject);
        }

    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_getCodeByPwdWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler {
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("account/verifycode/settingPassword") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];

}


+ (void)qyFunc_getAlchemyListPage:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/alchemy/getAlchemy") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];




        if (successHandler) {
            successHandler(d);
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];
}


+ (void)qyFunc_getAlchemyRecordPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/alchemy/getAlchemyRecord") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {


        
        
        NSDictionary *d = [responseObject valueForKey:@"d"];


        NSArray *list = [d objectForKey:kHMD("record")];


        NSInteger page = [parm[@"page"] intValue];


        NSInteger pagesize = [parm[kHMD("pagesize")] intValue];


        if (page == 1) {
            tableView.mj_footer.hidden = false;
        }
        if (list.count < pagesize) {
            tableView.mj_footer.hidden = true;
        }
        if (successHandler) {
            successHandler(d);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:true];
}


+ (void)qyFunc_alchemyUpgOrSynGiftWithParameters:(NSDictionary *)parameters isUpg:(BOOL)isUpg qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:isUpg?kHMD("live/alchemy/alchemyUpgradeGift"):kHMD("live/alchemy/alchemySynthesisGift") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}





+ (void)qyFunc_miningInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/mining/info") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_miningBuyHoeWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/mining/buyShovel") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];

}

+ (void)qyFunc_miningDigWithParameters:(NSDictionary *)parameters isLucky:(BOOL)isLucky qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:isLucky?kHMD("live/mining/miningLucky"):kHMD("live/mining/miningDream") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];

}

+ (void)qyFunc_miningRewardWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/mining/rewardLog") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:false];

}

+ (void)qyFunc_miningJackpotListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/mining/ruleConfig") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_getMyMiningListPage:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/mining/myHistory") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];




        if (successHandler) {
            successHandler(d);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];
}


+ (void)qyFunc_getUserGiftListPage:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/userGetGiftLog") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];


        NSArray *list = [d objectForKey:@"list"];

        NSInteger page = [parm[@"page"] intValue];


        NSInteger pagesize = [parm[kHMD("pagesize")] intValue];

        if (page == 1) {
            tableView.mj_footer.hidden = false;
        }
        if (list.count < pagesize) {
            tableView.mj_footer.hidden = true;
        }
        if (successHandler) {
            successHandler(list);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];
}

+ (void)qyFunc_getUserGiftWallList:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh scrollView:(nullable UIScrollView *)tableView {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/user/userGetGiftLog") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];
        NSArray *list = [d objectForKey:@"list"];
        NSInteger page = [parm[@"page"] intValue];
        NSInteger pagesize = [parm[kHMD("pagesize")] intValue];

        if (page == 1) {
            tableView.mj_footer.hidden = false;
        }
        if (list.count < pagesize) {
            tableView.mj_footer.hidden = true;
        }
        if (successHandler) {
            successHandler(d);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];
}

+ (void)qyFunc_getUserGiftDetail:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull responseObject))successHandler {
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/userGetGiftDetail") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {
        if (successHandler) {
            successHandler(responseObject[@"d"]);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

+ (void)qyFunc_rotaryInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/turntable/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_rotaryGetExcGiftList:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/turntable/exchangeList") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_rotaryExcGiftByGift:(BOOL)isGift WithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:isGift?kHMD("user/exchange/giftPatch"):kHMD("user/exchange/ornamentPatch") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_rotaryBuyCouponWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/turntable/buyCoupon") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_rotaryGetRewardDetail:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandle{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/turntable/rewardDetail") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandle) {
            successHandle(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:false];
}


+ (void)qyFunc_rotaryShowGReward:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/turntable/ajaxShowGlobalReward") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_rotaryGetRewardListPage:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/turntable/ajaxRewardList") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];




        if (successHandler) {
            successHandler(d);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];

}


+ (void)qyFunc_rotaryStartCouponWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/turntable/start") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];

}



+ (void)qyFunc_getTechBossRankListPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView{

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/myBossRanking") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *d = [responseObject valueForKey:@"d"];

        NSArray *list = [d objectForKey:@"list"];

        NSInteger page = [parm[@"page"] intValue];

        NSInteger pagesize = [parm[kHMD("pagesize")] intValue];

        if (page == 1) {
            tableView.mj_footer.hidden = false;
        }
        if (list.count < pagesize) {
            tableView.mj_footer.hidden = true;
        }
        if (successHandler) {
            successHandler(d);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];
}



+ (void)qyFunc_giftGetFansLevelByParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/fansgroup/getUserFansGroupLevel") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:false];

}




+ (void)qyFunc_btwGetAllIntWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/intimacyCategoryList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_btwGetUserIntWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/userIntimacyList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:false];
}



+ (void)qyFunc_btwApplyIntWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/applyForBuildRelation") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_btwOperationIntWithParameters:(NSDictionary *)parameters isAccept:(BOOL)isAccept qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:isAccept?kHMD("user/user/acceptBuildRelation"):kHMD("user/user/refuseBuildRelation") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}



+ (void)qyFunc_btwsplitIntWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/splitRelation") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];

}


+ (void)qyFunc_btwAgreeSplitReWithParameters:(NSDictionary *)parameters isAccept:(BOOL)isAccept qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:isAccept?kHMD("user/user/agreeSplitRelation"):kHMD("user/user/disagreeSplitRelation") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_btwUpdateIntSortWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/updateRelationSort") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_btwUpdateRelationDecWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/updateRelationDeclaration") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_roomGetRandomRoomWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/getRandomPartyRoom") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}




+ (void)qyFunc_roomGetMusicListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler tableView:(UITableView *)tableView{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/music/musicList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } showLoading:false];
}

+ (void)qyFunc_roomGetUserMusicListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler tableView:(UITableView *)tableView{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/music/userMusicList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } showLoading:false];
}

+ (void)qyFunc_roomAddDelMusicWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/music/addOrDelMusic") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

+ (void)qyFunc_roomReportMusicWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/music/reportMusic") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


+ (void)qyFunc_cleanUnreadWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/message/cleanUnreadNum") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}


+ (void)qyFunc_newMarketUserListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler tableView:(UITableView *)tableView{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/user/newMarketUserList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = [responseObject[@"d"] objectForKey:@"list"];

        NSInteger page = [parameters[@"page"] intValue];

        NSInteger pagesize = [parameters[kHMD("pagesize")] intValue];

        if (page == 1) {
            tableView.mj_footer.hidden = false;
        }
        if (list.count < pagesize) {
            tableView.mj_footer.hidden = true;
        }
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } showLoading:false];
}


+ (void)qyFunc_newMarketInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/user/newMarketInfo") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

+ (void)qyFunc_newMarketUpdateInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/user/updateNewMarketInfo") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}





+ (void)qyFunc_userPhonographWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/userPhonograph") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

+ (void)qyFunc_updatePhonographWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/updatePhonograph") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}
+ (void)qyFunc_deletePhonographWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/delPhonograph") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


+ (void)qyFunc_phonographInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/phonograph") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}

+ (void)qyFunc_superUserRankingListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id _Nonnull))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/superUserRanking") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:false];
}


+ (void)qyFunc_cleanAllUnreadWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id _Nonnull))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/message/cleanAllUnreadNum") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_cleanMsrAllUnreadWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id _Nonnull))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/message/clearAllUnreadStranger") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}



+ (void)qyFunc_organizationDetailWithID:(NSString *)org_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/organization/organizationDetail") pamameters:@{kHMD("organization_id"):org_id} qySucHandler:^(id  _Nonnull responseObject) {


        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_organizationRedEnvelope:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/organization/redEnvelope") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_organizationJoinWithID:(NSString *)org_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/organization/applyForJoinOrganization") pamameters:@{kHMD("organization_id"):org_id} qySucHandler:^(id  _Nonnull responseObject) {


        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_organizationJoinLogAndExitLog:(BOOL)isJoin parm:(NSDictionary *)parm qySucHandler:(void (^)(id responseObject))qySucHandler  tableView:(UITableView *)tableView{
    [[RequestManager shareInstance]qyFunc_requestWithPath:isJoin ? kHMD("user/organization/applyForJoinLog"):kHMD("user/organization/exitOrganizationLog") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = [responseObject[@"d"] objectForKey:@"list"];

        NSInteger page = [parm[@"page"] intValue];

        NSInteger pagesize = [parm[kHMD("pagesize")] intValue];

        if (page == 1) {
            tableView.mj_footer.hidden = false;
        }
        if (list.count < pagesize) {
            tableView.mj_footer.hidden = true;
        }
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
    } showLoading:false];
}



+ (void)qyFunc_organizationAgreeOrDisagree:(BOOL)isAgree WithID:(NSString *)log_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:isAgree? kHMD("user/organization/agreeJoinOrganization"):kHMD("user/organization/disagreeJoinOrganization") pamameters:@{kHMD("log_id"):log_id} qySucHandler:^(id  _Nonnull responseObject) {


        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}



+ (void)qyFunc_organizationExitWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id _Nonnull))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/organization/exitOrganization") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}



+ (void)qyFunc_organizationRemoveWithID:(NSString *)to_user_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/organization/removeOrganizationUser") pamameters:@{kHMD("to_user_id"):to_user_id} qySucHandler:^(id  _Nonnull responseObject) {


        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)qyFunc_organizationSetMgrWithParm:(NSDictionary *)parm qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"user/organization/organizationRole" pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)qyFunc_organizationUpdateInfo:(NSDictionary *)parm qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/organization/updateOrganization") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


+ (void)qyFunc_organizationRoomInfo:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/organization/organizationRoomStatInfo") pamameters:@{@"room_id":room_id} qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


+ (void)qyFunc_organizationRankingWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/organization/OrganizationRanking") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}




+ (void)qyFunc_homePageTechnicianWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/user/homePageTechnician") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}

+ (void)qyFunc_homePageLiveRoomWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/homePageLiveRoom") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}

+ (void)qyFunc_homepagePartyRoomWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/homePagePartyRoom") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}


+ (void)qyFunc_homepageV3WithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/skill/homeV3") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}




+ (void)qyFunc_CallReadyReleaseOrder:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/order/readyReleaseOrder") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


+ (void)qyFunc_CallGetOrderPriceWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/order/getOrderPrice") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}

+ (void)qyFunc_CallPayReleaseOrderWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/order/payReleaseOrder") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

+ (void)qyFunc_CallCancelReleaseOrderWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/order/cancelReleaseOrder") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


+ (void)qyFunc_CallConfirmAcceptOrderUserWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/order/confirmAcceptOrderUser") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}




+ (void)qyFunc_SetUserRemarkWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/setUserRemark") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


+ (void)qyFunc_MsgSetTopWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/message/setTop") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:false];
}

+ (void)qyFunc_scroreExcStarWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("ornament/ornament/scoreExchangeStars") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        if (qySucHandler) {
            qySucHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}





@end
