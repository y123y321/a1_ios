
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_InputAlertView.h"
#import <ImSDK/ImSDK.h>

#import "QYCLA_YZEUIKit.h"
#import "QYCLA_XZGrabSingerBaseVC.h"

@interface QYCLA_VoiceRoomTool ()



@end

@implementation QYCLA_VoiceRoomTool

+ (void)qyFunc_userEnterRoomWithCurrentController:(UIViewController *)currentVC   room_id:(NSString *)room_id room_password:(NSString *)room_password qySucHandler:(void (^)(void))qySucHandler {
    
    if (JPSEInstance.qyParm_suspensionView == nil && ![[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
        JPSEInstance.qyParm_gameId = nil;
        JPSEInstance.qyParm_currentSuspensionId = nil;
    }
    
    if (JPSEInstance.qyParm_currentSuspensionId.isNotBlank || JPSEInstance.qyParm_gameId.isNotBlank) {
        if ([JPSEInstance.qyParm_currentSuspensionId isEqualToString:room_id]) {
        } else {
            
            kWeakObj(self);
                if (qySucHandler) {
                    qySucHandler();
                }
                if (JPSEInstance.qyParm_gameId.isNotBlank) {
                    [QYCLA_MGJRouter openURL:kHMD("xz_/backAction") withUserInfo:@{@"type" : kHMD("back")} completion:^(id result) {

                    }];
                }
                [self qyFunc_closeSuspensionWithSuccessHandler:^{
                    kStrongObj(self);
                    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel *qyParm_baseModel) {


                    }];
                }];

        }
    }
}
+ (void)qyFunc_userEnterRoomWithCurrentController:(UIViewController *)currentVC inviteUserId:(NSString *)inviteUserId room_id:(NSString *)room_id room_password:(NSString *)room_password qySucHandler:(void (^)(QYCLA_VoiceRoomBaseModel *))qySucHandler {
    if (!room_id.isNotBlank) {
        return;
    }
    if (JPSEInstance.inVoice) {
        [Toast showTipsViewWithString:@"当前正在语音通话，需要先挂断再进行哦~"];
        return;
    }
    if (JPSEInstance.qyParm_suspensionView == nil && ![[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
        JPSEInstance.qyParm_gameId = nil;
        
        BOOL qyParm_isHave = false;
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        for (UIViewController *qyParm_subVC in vc.navigationController.viewControllers) {
            if ([qyParm_subVC isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
                qyParm_isHave = true;
            }
        }
        if (!qyParm_isHave) {
            JPSEInstance.qyParm_currentSuspensionId = nil;
        }
        
    }
    
    if (JPSEInstance.qyParm_gameId.isNotBlank || JPSEInstance.qyParm_currentSuspensionId.isNotBlank) {
        if ([JPSEInstance.qyParm_currentSuspensionId isEqualToString:room_id]) {
            
            for (UIViewController *vc in JPSEInstance.qyParm_navCtr.viewControllers) {
                if (vc == JPSEInstance.qyParm_suspensionView.qyParm_targetVC) {
                    [JPSEInstance.qyParm_navCtr popToViewController:JPSEInstance.qyParm_suspensionView.qyParm_targetVC animated:YES];
                    return;
                }
            }
            
            [JPSEInstance pushViewController:JPSEInstance.qyParm_suspensionView.qyParm_targetVC];
        } else {
            
            
            UINavigationController *navi = (UINavigationController*)(currentVC.navigationController);
            
            
            
            kWeakObj(self);
                if (JPSEInstance.qyParm_gameId.isNotBlank) {
                    [QYCLA_MGJRouter openURL:kHMD("xz_/backAction") withUserInfo:@{@"type" : kHMD("back")} completion:^(id result) {



                        
                    }];
                }
                [self qyFunc_closeSuspensionWithSuccessHandler:^{
                    kStrongObj(self);
                    UIViewController *vc = navi.visibleViewController;
                    [self qyFunc_requestEnterRoomWithCurrentController:vc inviteUserId:inviteUserId room_id:room_id room_password:room_password qySucHandler:qySucHandler];
                }];

            
            
        }
    } else {
        [self qyFunc_requestEnterRoomWithCurrentController:currentVC inviteUserId:inviteUserId room_id:room_id room_password:room_password qySucHandler:qySucHandler];
    }
    
    
}


+ (void)qyFunc_requestEnterRoomWithCurrentController:(UIViewController *)currentVC inviteUserId:(NSString *)inviteUserId room_id:(NSString *)room_id room_password:(NSString *)room_password qySucHandler:(void (^)(QYCLA_VoiceRoomBaseModel *qyParm_baseModel))qySucHandler {
    
    if (JPSEInstance.qyParm_canPush) {
        return;
    }
    JPSEInstance.qyParm_canPush = true;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        JPSEInstance.qyParm_canPush = false;
    });

    
    if ([TIMManager sharedInstance].getLoginStatus != TIM_STATUS_LOGINED) {
        [[QYCLA_YZEUIKit sharedInstance] qyParm_loginIm:^{
            [self qyFunc_requestEnterRoomWithCurrentController:currentVC inviteUserId:inviteUserId room_id:room_id room_password:room_password qySucHandler:qySucHandler];
        }];
        [Toast showTipsViewWithString:@"正在进入房间"];
        return;
    }
    
    
    
    [QYCLA_CommonRequestManager qyFunc_userEnterRoomWithRoom_id:room_id room_password:room_password inviteUserId:inviteUserId qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *d = [responseObject valueForKey:@"d"];




        
        QYCLA_VoiceRoomBaseModel *qyParm_baseModel = [QYCLA_VoiceRoomBaseModel qyFunc_modelWithJson:d];
        qyParm_baseModel.inviteUserId = inviteUserId;
        
        NSArray *qyParm_categoryArray = [QYCLA_YZEGlobalTool qyFunc_getRoomCategoryTypeArray];
        
        
        BOOL needOut = YES;
        for (YZERoomCategoryTypeModel *model in qyParm_categoryArray) {
            
            if ([model.type isEqualToString:qyParm_baseModel.room_category]) {
                
                needOut = NO;
                
            }
        }
        
        if (needOut == YES) {
            
            [Toast showTipsViewWithString:@"版本过低！请升级版本体验房间新玩法"];
            return;
        }
        NSArray *array = qyParm_baseModel.room_seat;
        for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in array) {
            qyParm_seatModel.room_friend_hat_info = qyParm_baseModel.room_friend_hat_info;
            if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                if ([qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
                    qyParm_baseModel.is_onHost = YES;
                    
                } else {
                    qyParm_baseModel.is_onSeat = YES;
                }
                break;
            }
            
        }
        
        qyParm_baseModel.room_seat = array;
        
        
        [self qyFunc_enterRoomWithCurrentController:currentVC room_id:room_id qyParm_baseModel:qyParm_baseModel];
        
        
        if (qySucHandler) {
            qySucHandler(qyParm_baseModel);
        }
        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        if ([[responseObject valueForKey:@"c"] integerValue] == 10011) {




            
            
            [self qyFunc_showPasswordAlertWithCurrentController:currentVC inviteUserId:inviteUserId room_id:room_id qySucHandler:qySucHandler];
            
            
            if (room_password.isNotBlank) {
                [Toast showTipsViewWithString:@"密码输入错误，请重新输入!"];
            }
        }
    }];
    
}


+ (void)qyFunc_enterRoomWithCurrentController:(UIViewController *)currentVC room_id:(NSString *)room_id qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    if ([room_id isEqualToString:JPSEInstance.qyParm_currentSuspensionId]) {
        return;
    }
    JPSEInstance.qyParm_currentSuspensionId = room_id;
    
    QYCLA_VoiceRoomBaseController *vc = [[QYCLA_VoiceRoomBaseController alloc] init];
    vc.qyParm_baseModel = qyParm_baseModel;
    [currentVC.navigationController pushViewController:vc animated:true];
    
    [[TIMGroupManager sharedInstance] joinGroup:room_id msg:@"" succ:^{
        kLog(@"---加入群成功");
    } fail:^(int code, NSString *msg) {
        kLog(@"加入群失败=code=%d+msg=%@", code, msg);
    }];
    
}


+ (void)qyFunc_showPasswordAlertWithCurrentController:(UIViewController *)currentVC inviteUserId:(NSString *)inviteUserId room_id:(NSString *)room_id qySucHandler:(void (^)(QYCLA_VoiceRoomBaseModel *qyParm_baseModel))qySucHandler {
    
    QYCLA_InputAlertView *alert = [QYCLA_InputAlertView qyFunc_alertViewWithTitle:@"请输入房间密码" message:@"" qyParm_placeHolder:@"请输入房间密码"];
    
    YZEInputAlertItem *cancel = [YZEInputAlertItem qyFunc_itemWithTitle:@"取消" handler:^(YZEInputAlertItem * _Nonnull item) {
        
    }];
    
    YZEInputAlertItem *qyParm_sure = [YZEInputAlertItem qyFunc_itemWithTitle:@"确定" titleColor:kThemeColor handler:^(YZEInputAlertItem * _Nonnull item) {
        
        if (item.text.length < 6) {
            [Toast showTipsViewWithString:@"密码小于6位长度"];
            return ;
        }
        
        
        [self qyFunc_userEnterRoomWithCurrentController:currentVC inviteUserId:inviteUserId room_id:room_id room_password:item.text qySucHandler:qySucHandler];
        
    }];
    
    [alert qyFunc_addAlertItem:cancel];
    [alert qyFunc_addAlertItem:qyParm_sure];
    [alert qyFunc_showView];
    
}

+ (void)qyFunc_leaveRoomWithSuccessHandler:(void (^)(void))qySucHandler {
    
    
    [self qyFunc_leaveRoomWithSuccessHandler:qySucHandler needRequest:YES];
    
}

+ (void)qyFunc_leaveRoomWithSuccessHandler:(void (^)(void))qySucHandler needRequest:(BOOL)needRequest {
    
    
    NSString *room_id = JPSEInstance.qyParm_currentSuspensionId;
    
    if (needRequest == YES) {
        if (room_id.isNotBlank) {
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"room_id"] = room_id;



            [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/leave") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

                [self qyFunc_quitGroupWithRoom_id:room_id];
                
                if (qySucHandler) {
                    qySucHandler();
                }
            } qyFiaHandler:^(NSError * _Nonnull error) {
            }];
        }
    } else {
        [self qyFunc_quitGroupWithRoom_id:room_id];
        
        if (qySucHandler) {
            qySucHandler();
        }
        
    }
}




+ (void)qyFunc_closeSuspension {
    
    
    [self qyFunc_closeSuspensionWithSuccessHandler:nil];
    
}


+ (void)qyFunc_closeSuspensionWithSuccessHandler:(void (^)(void))qySucHandler {
    
    [self qyFunc_closeSuspensionWithSuccessHandler:qySucHandler needRequest:YES];

}

+ (void)qyFunc_closeSuspensionWithSuccessHandler:(void (^)(void))qySucHandler needRequest:(BOOL)needRequest {
    
    if (!JPSEInstance.qyParm_currentSuspensionId.isNotBlank) {
        return;
    }
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomCloseBySelfRouter];
    
    JPSEInstance.qyParm_suspensionView = nil;
    
    [self qyFunc_leaveRoomWithSuccessHandler:^{
        
        
        
        JPSEInstance.qyParm_currentSuspensionId = @"";




        
        
        if (qySucHandler) {
            qySucHandler();
        }
    } needRequest:needRequest];
    
}



+ (void)qyFunc_quitGroupWithRoom_id:(NSString *)room_id {
    
    [[TIMGroupManager sharedInstance]quitGroup:room_id succ:^{
        kLog(@"---退出群成功");
        
        
    } fail:^(int code, NSString *msg) {
        kLog(@"---退出群失败=code=%d+msg=@%@", code, msg);
    }];
    
}





@end
