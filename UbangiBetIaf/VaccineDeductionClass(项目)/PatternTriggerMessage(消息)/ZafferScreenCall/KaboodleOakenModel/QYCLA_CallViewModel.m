

#import "QYCLA_CallViewModel.h"
#import <AudioToolbox/AudioToolbox.h>
#import "QYCLA_XZCallBaseVC.h"

@implementation QYCLA_CallViewModel

+ (instancetype)sharedCallVM {
    static QYCLA_CallViewModel *_sharedTXIM = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedTXIM = [[super allocWithZone:NULL] init];
    });
    return _sharedTXIM;
}

+ (instancetype)allocWithZone:(struct _NSZone *)zone {
    return [QYCLA_CallViewModel sharedCallVM];
}

- (id)copyWithZone:(nullable NSZone *)zone {
    return [QYCLA_CallViewModel sharedCallVM];
}

- (id)mutableCopyWithZone:(nullable NSZone *)zone {
    return [QYCLA_CallViewModel sharedCallVM];
}

- (instancetype)init {
    if (self == [super init]) {
        kAdd_Observer(qyParm_XZ_USER_VIDEO_MATCHING, self, pushCallAction:, nil);
        
        kAdd_Observer(qyParm_XZ_MATCHING_ANSWER, self, hangupAction:, nil);
        kAdd_Observer(qyParm_XZ_MATCHING_DECLINE, self, hangupAction:, nil);
        kAdd_Observer(qyParm_XZ_CALL_KILL, self, hangupAction:, nil);
    }
    return self;
}


- (void)pushCallAction:(NSNotification *)info {
    
    AudioServicesPlaySystemSound(1521);
    
    NSDictionary *dict = info.userInfo;
    
    QYCLA_UserModel *sender_match_user = [QYCLA_UserModel yy_modelWithDictionary:dict[kHMD("sender_match_user")]];

    QYCLA_UserModel *recipient_match_user = [QYCLA_UserModel yy_modelWithDictionary:dict[kHMD("recipient_match_user")]];

    NSString *call_id = kstrForMat(dict[kHMD("call_id")], @"");


    XZUserType userType = ![sender_match_user.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] ? XZUserTypeOther : XZUserTypeSelf;
    
    QYCLA_XZCallBaseVC *vc = [[QYCLA_XZCallBaseVC alloc] init];
    vc.qyParm_userType = userType;
    vc.qyParm_userModel = userType == XZUserTypeOther ? sender_match_user : recipient_match_user;
    vc.qyParm_match_call_id = call_id;
    vc.callType = XZCallTypePersonal;
    [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:true];

}

- (void)hangupAction:(NSNotification *)info {
    [QYCLA_MGJRouter openURL:@"gdAction"];

}


- (void)xz_CallToUserId:(NSString *)userId qySucHandler:(void (^)(id  _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/call/index") pamameters:@{kHMD("to_user_id"):userId} qySucHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)xz_RefuseCallId:(NSString *)callId RefuseType:(XZHangupType)refuseType qySucHandler:(void (^)(id _Nonnull))successHandler {
    
    NSString *url = @"";

    switch (refuseType) {
        case XZHangupTypeAuto:
            url = kHMD("user/call/Automatic");

            break;
        case XZHangupTypeSelf:
            url = kHMD("user/call/CallHangUp");

            break;
        case XZHangupTypeAnswerHangUp:
            url = kHMD("user/call/AnswerHangUp");

            break;
        case XZHangupTypeRefuse:
            url = kHMD("user/call/CallDecline");

            break;
        default:
            break;
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:@{kHMD("call_id"):callId} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    
    
}

- (void)xz_AnswerCallId:(NSString *)callId qySucHandler:(void (^)(id _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/call/callAnswer") pamameters:@{kHMD("call_id"):callId} qySucHandler:^(id  _Nonnull responseObject) {
        
        if (successHandler) {
            successHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)xz_CallHeaderBeatId:(NSString *)callId isAfter:(BOOL)isAfter qySucHandler:(void (^)(id _Nonnull))successHandler {
    
    NSString *url = isAfter ? kHMD("user/call/pageHeartBeat") : kHMD("user/call/pageHeartBeatCall");

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:@{kHMD("call_id"):callId} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)xz_CallBegainId:(NSString *)callId qySucHandler:(void (^)(id _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/call/startCall") pamameters:@{kHMD("call_id"):callId} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


@end
