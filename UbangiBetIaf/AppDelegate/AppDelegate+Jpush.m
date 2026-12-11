
#import "AppDelegate+Jpush.h"
#import "QYCLA_MessagePrivateChatDetailController.h"

#import "QYCLA_VoiceRoomTool.h"

#import "QYCLA_SystemBaseModel.h"
#import "UIViewController+Extension.h"
#import "QYCLA_RecommendRoomView.h"

#import <AppTrackingTransparency/AppTrackingTransparency.h>

#import <AdServices/AdServices.h>
#import <iAd/iAd.h>

@implementation AppDelegate (Jpush)




- (void)qyFunc_initJPusApplication:(UIApplication *)application andLaunchOptions:(NSDictionary *)launchOptions {
    
    [self qyFunc_registNotification];
    
    
    BOOL apsForProduction = YES;
    
#if defined(DEBUG) || defined(_DEBUG)
    apsForProduction = NO;
#else
    apsForProduction = YES;
#endif
    
    
    
    

    
}

- (void)getIos14down:(void (^)(NSDictionary * data,NSString *flg))handler {
    if (@available(iOS 14.3, *)) {
        NSError *error = nil;
        NSString *str = [AAAttribution attributionTokenWithError:&error];
        if (str != nil && str.isNotBlank) {
            [self attributionWithToken:str :handler];
        }else{
            [self byIos14Down:handler];
        }
    } else {
        [self byIos14Down:handler];
    }
}

- (void)byIos14Down:(void (^)(NSDictionary * data,NSString *flg))handler{
//    if ([[ADClient sharedClient] respondsToSelector:@selector(requestAttributionDetailsWithBlock:)]) {
//        kLog(@"iOS 10 call exists");
//        [[ADClient sharedClient] requestAttributionDetailsWithBlock:^(NSDictionary *attributionDetails, NSError *error) {
//            kLog(@"Attribution Dictionary: %@", attributionDetails);
//            if (attributionDetails == nil) {
//                handler(@{},@"N");
//
//                return;
//            }
//            if (attributionDetails.allKeys.count > 0) {
//                NSDictionary *dic = [attributionDetails objectForKey:attributionDetails.allKeys[0]];
//                NSString *flg = @"N";
//
//                if ([dic boolValueForKey:kHMD("iad-attribution") default:false]) {
//
//                    flg = @"Y";
//
//                }
//                handler(dic,flg);
//            }
//        }];
//    }
}

- (void)attributionWithToken:(NSString *)token :(void (^)(NSDictionary * data,NSString *flg))handler {
    NSURLSessionConfiguration *configuration = [NSURLSessionConfiguration defaultSessionConfiguration];
    NSURLSession *session = [NSURLSession sessionWithConfiguration:configuration delegate:self delegateQueue:nil];
    NSURL *url = [NSURL URLWithString:@"https://api-adservices.apple.com/api/v1/"];

    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url
                                                           cachePolicy:NSURLRequestUseProtocolCachePolicy
                                                       timeoutInterval:60.0];
    [request addValue:@"application/json" forHTTPHeaderField:@"Content-Type"];
    [request setHTTPMethod:kHMD("POST")];

    NSData* postData = [token dataUsingEncoding:NSUTF8StringEncoding];
    [request setHTTPBody:postData];
    MJWeakSelf
    NSURLSessionDataTask *postDataTask = [session dataTaskWithRequest:request completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        if (error) {
            [weakSelf byIos14Down:handler];
        }else{
            NSError *resError;
            NSMutableDictionary *resDic = [NSJSONSerialization JSONObjectWithData:data options:kNilOptions error:&resError];
            kLog(@"%@",resDic);
            NSString *flg = @"N";

            if ([resDic boolValueForKey:kHMD("attribution") default:false]) {

                flg = @"Y";

            }
            handler(resDic,flg);
        }
    }];
    [postDataTask resume];
}


- (void)qyFunc_registNotification {
    
    if (@available(iOS 10.0, *)) { 
        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
        [center requestAuthorizationWithOptions:UNAuthorizationOptionBadge  | UNAuthorizationOptionSound | UNAuthorizationOptionAlert  completionHandler:^(BOOL granted, NSError * _Nullable error) {
            kLog(@"--%@", error);
        }];
    } else {
        UIUserNotificationSettings *setting = [UIUserNotificationSettings settingsForTypes:UIUserNotificationTypeBadge | UIUserNotificationTypeSound | UIUserNotificationTypeAlert categories:nil];
        [[UIApplication sharedApplication] registerUserNotificationSettings:setting];
        

    }
    [[UIApplication sharedApplication] registerForRemoteNotifications];
}


- (void)application:(UIApplication *)application didFailToRegisterForRemoteNotificationsWithError:(NSError *)error {
    
    kLog(@"did Fail To Register For Remote Notifications With Error: %@", error);
}




- (void)application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo fetchCompletionHandler:(void (^)(UIBackgroundFetchResult))completionHandler {
    
    completionHandler(UIBackgroundFetchResultNewData);
    [self pushPrivateVC:userInfo];

}

- (void)application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo {
    
}


- (void)qyFunc_cancelNotification {
    
    [[UIApplication sharedApplication] cancelAllLocalNotifications];
    [UIApplication sharedApplication].applicationIconBadgeNumber = 0;
    
}




- (void)notificationsUserInfo:(NSDictionary *)userInfo{
    [self qyFunc_cancelNotification];
    
    
}

- (void)qyFunc_customerServiceLocalPush {
    
    [self qyFunc_setLocalPush:@{} messageType:kHMD("customer_service")];

    
}






















- (void)pushPrivateVC :(NSDictionary *)user{
    NSString *jsonString = user[kHMD("ext")];

    
    if (jsonString.isNotBlank) {
        NSError *error;
        NSString *outerJson = [NSJSONSerialization JSONObjectWithData:[jsonString dataUsingEncoding:NSUTF8StringEncoding] options:NSJSONReadingAllowFragments error:&error];
        user = [outerJson yy_modelToJSONObject];
    }
    if (user == nil) {
        return;
    }
    if (![user isKindOfClass:[NSDictionary class]]) {
        return;
    }
    if ([user objectForKey:kHMD("target")]) {

        YZEAppTargetType type = [QYCLA_YZEGlobalTool returnTargetType:[user objectForKey:kHMD("target")]];

        if (type == -10) {
            return;
        }
        if (type == YZEAppTargetRoom || type == YZEAppTargetRoomNumber || type == YZEAppTargetRandRoom) {
            
            [QYCLA_BuriedPointTool insertPointRoomType:PointRoomPushEnter];
        }

        if (type == YZEAppTargetRandRoom) {
            [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/recommendEnterRoom") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

                NSArray *arr = [NSArray yy_modelArrayWithClass:[WQWRecommendModel class] json:[[[responseObject objectForKey:@"d"] objectForKey:@"list"]yy_modelToJSONString]];



                if (arr.count > 0) {
                    int i = arc4random()%arr.count;
                    WQWRecommendModel *model = arr[i];
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(QYCLA_VoiceRoomBaseModel * _Nonnull qyParm_baseModel) {



                        }];
                    });
                }
            } qyFiaHandler:^(NSError * _Nonnull error) {
            } showLoading:true];

        }else{
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] qyFunc_gotoTargetWithTargetType:(type) targetUrl:[user objectForKey:kHMD("target_id")] targetID:@"" shareFlg:@"" webCategory:nil];



            });
        }
        return;
    }
    NSString *userID = [user objectForKey:@"user_id"];



    if (!userID.isNotBlank) {
        return;
    }
    QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
    for (UIViewController *vc in [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.viewControllers) {
        if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
            QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
            if ([chat1.user_id isEqualToString:userID]) {
                qyParm_chat = chat1;
                break;
            }
        }
    }
    if (!qyParm_chat) {
        qyParm_chat = [[QYCLA_MessagePrivateChatDetailController alloc] init];
        qyParm_chat.user_id = userID;

        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{

        [[self getCurrentVC].navigationController pushViewController:qyParm_chat animated:YES];
        });

    }

}

- (UIViewController *)getCurrentVC {
    UIViewController  * currentVC = nil;
    UIViewController  * rootVC = [[UIApplication sharedApplication].delegate window].rootViewController;
    if([rootVC isKindOfClass:[UINavigationController class]]){
        currentVC = ((UINavigationController *) rootVC).topViewController;
    }else if ([rootVC isKindOfClass:[UITabBarController class]]){
        UIViewController  * tabBarVC = ((UITabBarController *)rootVC).selectedViewController;
        if([tabBarVC isKindOfClass:[UINavigationController class]]){
            currentVC = ((UINavigationController *) tabBarVC).topViewController;
        }else{
            currentVC = tabBarVC;
        }
    }else{
        currentVC = rootVC;
    }
    return currentVC;
}

@end
