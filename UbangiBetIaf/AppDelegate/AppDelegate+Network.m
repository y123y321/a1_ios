
#import "AppDelegate+Network.h"
#import <AFNetworking.h>
#import "KSocketManager.h"
#import "NSString+AES.h"
#import <Kiwi/Kiwi.h>

@implementation AppDelegate (Network)

- (void)qyFunc_checkNetworkStatus {
    
    
    [[AFNetworkReachabilityManager sharedManager] startMonitoring];
    [[AFNetworkReachabilityManager sharedManager] setReachabilityStatusChangeBlock:^(AFNetworkReachabilityStatus status) {
        
        if (status == AFNetworkReachabilityStatusReachableViaWWAN || status == AFNetworkReachabilityStatusReachableViaWiFi) {
            
            if (status == AFNetworkReachabilityStatusReachableViaWWAN) {
                kLog(@"手机网络");
            } else {
                kLog(@"wifi网络");
            }
            
            self.qyParm_netStatus = YES;
            [QYCLA_MGJRouter openURL:@"xz://RegisterAct"];

        }else{
            self.qyParm_netStatus = NO;
            kLog(@"没网");
        }
    }];
}


- (void)qyFunc_registerHeart {
    [QYCLA_MGJRouter registerURLPattern:kHMD("appdelegate_all_end_heart") toHandler:^(NSDictionary *routerParameters) {

        [self endAllHeart];
    }];

    [QYCLA_MGJRouter registerURLPattern:kHMD("appdelegate_all_start_heart") toHandler:^(NSDictionary *routerParameters) {

        [self startAllHeart];
    }];
    [self startAllHeart];

}

- (void)endAllHeart {
    [self.allHeartTimer invalidate];
    self.allHeartTimer = nil;
    self.wsUrl = @"";

    [KwsMgr close];
}
- (void)startAllHeart {
    if ([QYCLA_UserDefaults qyFunc_getUserModel].user_id.isNotBlank && ![[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:@"0"]) {

//        [NSObject cancelPreviousPerformRequestsWithTarget:self];
        [self performSelector:@selector(allheart) afterDelay:10];
        self.allHeartTimer = [YYTimer timerWithTimeInterval:30 target:self selector:@selector(allheart) repeats:true];
    }else{
        [self endAllHeart];
    }
}
- (void)allheart {
    if (self.wsUrl.isNotBlank) {
        if (KwsMgr.status == HXSocketStatusConnected) {
            NSDictionary *dic = @{@"r":kHMD("global_heartbeat"),@"p":@{kHMD("public_app_os"):@"ios"}};

            [KwsMgr sendMessage:[dic yy_modelToJSONString]];
            return;
        }
    }
//    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/profile/getWebSocketConnection") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
//
//        self.wsUrl = responseObject[@"d"][kHMD("url")];
//
//        KwsMgr.urlString = self.wsUrl;
//        [KwsMgr connect];
//    } qyFiaHandler:^(NSError * _Nonnull error) {
//    }];
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/pageHeartBeat") pamameters:@{@"category" :kHMD("all")} qySucHandler:^(id  _Nonnull responseObject) {

    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}




- (void)settingSurroundings:(void (^)(void))handler {
    BOOL qyParm_isDev = [YZEJPushEnvironment isEqualToString:@"dev"] ? YES : NO;

    if (!qyParm_isDev) {
        
        //正是服务器
        NSString *api1 = @"https://uuacf-api.xinyuem.cn/";
        NSString *api2 = @"https://p4adcs-h5.xinyuem.cn/";
        NSString *api3 = @"https://7kds-show.xinyuem.cn/";
        NSString *api4 = @"https://c1-static.xinyuem.cn/";
        NSString *api5 = [NSString stringWithFormat:@"%@qcloud.php?action=createSignature",api4];
        NSString *api6 = @"https://files.xinyuem.cn/";//files
        NSString *api7 = @"http://uudk-game.xinyuem.cn/";
        
        NSString * path = [[NSUserDefaults standardUserDefaults] objectForKey:@"YZEFilesApiUrl"];

        [[NSUserDefaults standardUserDefaults] setObject:api1 forKey:@"YZEApiUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:api2 forKey:@"YZEWebApiUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:api3 forKey:@"YZEShowUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:api4 forKey:@"YZEStaticUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:api5 forKey:@"KFUploadURL"];
        
        if ([NSString isBlankString:path]) {
            path = api6;
            [[NSUserDefaults standardUserDefaults] setObject:api6 forKey:@"YZEFilesApiUrl"];
        }
        [[NSUserDefaults standardUserDefaults] setObject:api7 forKey:@"YZGameUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:@"1661113155" forKey:@"sdkAppid"];
        [[NSUserDefaults standardUserDefaults] setObject:@"0c551bb3209de2d9c04862f401a40f08a358ad284b3fcf67a30033e1a9c08716" forKey:@"AgoraKey"];
        [[NSUserDefaults standardUserDefaults] setObject:@"product" forKey:@"YZEJPushEnvironment"];
        
    } else {
        
//      B1_test 哒哒、声动星球、派对
        
        NSString *api1 = @"http://a1api.localhost/";
#if DEBUG
        NSString *override = NSProcessInfo.processInfo.environment[@"A1API_BASE_URL"];
        if (override.length) api1 = [override hasSuffix:@"/"] ? override : [override stringByAppendingString:@"/"];
#endif
        NSString *api2 = @"https://simple-h5.b1test.top/";
        NSString *api3 = @"https://static.b1test.top/qcloud.php?action=createSignature";
        NSString *api4 = @"https://files.b1test.top/";
        NSString *api5 = @"https://game.b1test.top/";
        
        [[NSUserDefaults standardUserDefaults] setObject:api1 forKey:@"YZEApiUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:api2 forKey:@"YZEWebApiUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:api3 forKey:@"KFUploadURL"];
        [[NSUserDefaults standardUserDefaults] setObject:api4 forKey:@"YZEFilesApiUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:api5 forKey:@"YZGameUrl"];
        [[NSUserDefaults standardUserDefaults] setObject:@"1359535140" forKey:@"sdkAppid"];
        [[NSUserDefaults standardUserDefaults] setObject:@"428d101b3d17a93f82de90415595bddde66e8189712c2a71723036b0adf586d2" forKey:@"AgoraKey"];
        [[NSUserDefaults standardUserDefaults] setObject:@"dev" forKey:@"YZEJPushEnvironment"];
    }
    [[NSUserDefaults standardUserDefaults] synchronize];
    if (handler) handler();
}

@end
