//
//  AppDelegate.m
#import "AppDelegate.h"
#import "AppDelegate+Root.h"
#import "AppDelegate+ShareSDK.h"
#import "AppDelegate+OtherConfig.h"
#import "AppDelegate+Network.h"
#import "AppDelegate+IMSDK.h"
#import "AppDelegate+Jpush.h"
#import <StoreKit/StoreKit.h>
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_GrabSingViewModel.h"
#import "QYCLA_XZMusicRoomPushView.h"
#import "QYCLA_XZQuickLoginTool.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_CallViewModel.h"
#import <IQKeyboardManager.h>
#import "QYCLA_FHHFPSIndicator.h"

#import <JJException.h>
#import "QYCLA_WLogUpTool.h"

#import "LEEAlert.h"
#import "QYCLA_BuriedPointTool.h"

#import <AppTrackingTransparency/AppTrackingTransparency.h>
#import <AlipaySDK/AlipaySDK.h>
#import "WXApi.h"
#import <AliyunIdentityManager/AliyunIdentityPublicApi.h>

#import <Kiwi/Kiwi.h>
//#include "ClinkAPI.hpp"//包含api头文件

#import <QCloudCOSXML/QCloudCOSXML.h>
#ifdef DEBUG // 处于开发阶段
#import <FLEXManager.h>
#endif



@interface AppDelegate ()<WXApiDelegate,JJExceptionHandle>
//后台倒计时
@property (nonatomic,strong) NSTimer *backstageTimer;
@property (nonatomic,assign) NSInteger backstageNumber;
@property(assign, nonatomic)UIBackgroundTaskIdentifier backIden;


@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.

    
    [self crearNavigationView];
    [self removeLaunchScreenCacheIfNeeded];
    [self settingSurroundings:^{
    }];
    [WXApi registerApp:@"wx5015b6ee92d1c04b" universalLink:@"https://www.onevoice.social/"];

    [self tengxunUpdate];
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = YES;
    [IQKeyboardManager sharedManager].shouldShowToolbarPlaceholder = NO;
//#if defined(DEBUG) || defined(_DEBUG)
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//        [[QYCLA_FHHFPSIndicator sharedFPSIndicator] show];
//        [[QYCLA_FHHFPSIndicator sharedFPSIndicator] fpsLabelColor:[UIColor redColor]];
//        [QYCLA_FHHFPSIndicator sharedFPSIndicator].qyParm_fpsLabelPosition = FPSIndicatorPositionBottomCenter;
//
//    });
//#endif
    
    [self qyFunc_checkNetworkStatus];
    [self qyFunc_initJPusApplication:application andLaunchOptions:launchOptions];
    [self qyFunc_initImSdk];
    
    [JJException configExceptionCategory: JJExceptionGuardUnrecognizedSelector | JJExceptionGuardDictionaryContainer | JJExceptionGuardArrayContainer  | JJExceptionGuardNSNotificationCenter | JJExceptionGuardNSStringContainer];  //JJExceptionGuardNSTimer

//    [JJException configExceptionCategory: JJExceptionGuardNone];  //JJExceptionGuardNSTimer
    //
#ifdef DEBUG // 处于开发阶段
    JJException.exceptionWhenTerminate = YES;
#else // 处于发布阶段
    [JJException registerExceptionHandle:self];
#endif
    

    [JJException startGuardException];

//#ifdef DEBUG // 处于开发阶段
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//        [[FLEXManager sharedManager ] showExplorer];
//    });
//#endif
    
    [QYCLA_MGJRouter registerURLPattern:@"xz://RegisterAct" toHandler:^(NSDictionary *routerParameters) {
        BOOL first = [[NSUserDefaults standardUserDefaults] boolForKey:kHMD("first_yinsizhengce")];
        
        NSString *currentString = [[NSUserDefaults standardUserDefaults] objectForKey:@"YZImageSign"] ;
        if ([NSString isBlankString:currentString]) {
            [self settingSurroundings:^{
            }];
        }
        if (first) {
            BOOL qyParm_isActivate = [[NSUserDefaults standardUserDefaults] boolForKey:@"ActivateDeviceKey"];
            if (qyParm_isActivate == NO) {
                [self qyFunc_activateDevice];
            }
        }
    }];
    
    [self qyFunc_registerHeart];
    
    
    //支付认证SDK
//    [ZolozSdk init];
    //初始化
    [QYCLA_CallViewModel sharedCallVM];
    
    [[TABAnimated sharedAnimated] initWithShimmerAnimated];
    [TABAnimated sharedAnimated].shimmerBackColor = kColor(0xF2F2F2);
    //人脸识别
    [AliyunSdk init];
    
    return YES;
}

//腾讯上传
-(void)tengxunUpdate{
    
  QCloudServiceConfiguration* configuration = [QCloudServiceConfiguration new];
       QCloudCOSXMLEndPoint* endpoint = [[QCloudCOSXMLEndPoint alloc] init];
    BOOL qyParm_isDev = [YZEJPushEnvironment isEqualToString:@"dev"] ? YES : NO;

    if (!qyParm_isDev) {
        endpoint.regionName = @"ap-guangzhou";
        //正式服
    }else{
        //测试服
        endpoint.regionName = @"ap-hongkong";
    }
    
   // 使用 HTTPS
   endpoint.useHTTPS = true;
   configuration.endpoint = endpoint;
   // 初始化 COS 服务示例
   [QCloudCOSXMLService registerDefaultCOSXMLWithConfiguration:configuration];
   [QCloudCOSTransferMangerService registerDefaultCOSTransferMangerWithConfiguration:
       configuration];
}

//创建导航栏
-(void)crearNavigationView{
    
    //关闭暗黑模式
//    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
//    if(@available(iOS 13.0,*)){
//        self.window.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
//    }
    
    [GKConfigure setupCustomConfigure:^(GKNavigationBarConfigure * _Nonnull configure) {
        // 导航栏背景色
        configure.backgroundColor = kWhiteColor;
        // 导航栏标题颜色
        configure.titleColor = kTitleColor222;
        // 导航栏标题字体
        configure.titleFont = kGlobelMediumFont(17);
        // 导航栏返回按钮样式
//        configure.backImage = [UIImage backNavBlack];
        configure.blackBackImage = [UIImage imageNamed:@"navigationbar_back_black"];
        configure.whiteBackImage = [UIImage imageNamed:@"navigationbar_back_white"];

        // 导航栏左右item间距
        configure.gk_navItemLeftSpace = 0;
        configure.gk_navItemRightSpace = 10.0f;
        configure.lineHidden = YES;
    }];
    
    [GKGestureConfigure setupCustomConfigure:^(GKGestureHandleConfigure * _Nonnull configure) {
        configure.gk_openScrollViewGestureHandle = YES;
    }];
}

- (void)qyFunc_activateDevice {
    
//    ClinkAPI api;
//    int ret= api.start(suDunYunKey);
    
//    int ret = [Kiwi Init:KiWiKey];
    
    kWeakObj(self)
    [self settingSurroundings:^{
        
        kStrongObj(self)
        [self qyFunc_initOtherConfig];
        
        BOOL qyParm_isActivate = [[NSUserDefaults standardUserDefaults] boolForKey:@"ActivateDeviceKey"];
        if (qyParm_isActivate == NO && self.qyParm_netStatus) {
            [QYCLA_YZEGlobalTool saveAgent];
            [self getIos14down:^(NSDictionary * _Nonnull data, NSString * _Nonnull flg) {
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    
                    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                    NSString* deviceId = [QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier];
                    parameters[kHMD("shumei_device_id")] =deviceId;
                    parameters[kHMD("invite_code")] = @"";
                    parameters[@"ios_ad_flg"] = flg;
                    parameters[@"ios_ad_data"] = data;
                    parameters[@"public_ua"] = [[NSUserDefaults standardUserDefaults] objectForKey:@"qyFunc_kTTWebViewDefaultWebUserAgent"];;
                    parameters[@"public_model"] = [QYCLA_YZEGlobalTool getPlatform];

                    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/activeDevice") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
                        [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"ActivateDeviceKey"];
                    } qyFiaHandler:^(NSError * _Nonnull error) {
                    }];
                });
            }];
        }
    }];
    
//    [self qyFunc_initShareSDK];
    
}


// 为了每次都读取最新的启动图，所以要在有缓存的时候清除缓，
- (void)removeLaunchScreenCacheIfNeeded {
    NSString *filePath = [NSString stringWithFormat:@"%@/Library/SplashBoard", NSHomeDirectory()];
    if ([[NSFileManager defaultManager] fileExistsAtPath:filePath]) {
        NSError *error = nil;
        [[NSFileManager defaultManager] removeItemAtPath:filePath error:&error];
        if (error) {
            kLog(@"清除LaunchScreen缓存失败");
        } else {
            kLog(@"清除LaunchScreen缓存成功");
        }
    }
}

- (UIWindow *)window{
    if (!_window) {
        _window = [[UIWindow alloc]initWithFrame:[[UIScreen mainScreen]bounds]];
    }
    return _window;
}

- (void)handleCrashException:(NSString*)exceptionMessage exceptionCategory:(JJExceptionGuardCategory)exceptionCategory extraInfo:(nullable NSDictionary*)info{
    [LogTool insertLogData:@"crash" withDic:@{@"category":@(exceptionCategory),@"excMsg":exceptionMessage.isNotBlank?exceptionMessage:@""}];//,@"info":info?:@""
}


- (void)applicationWillEnterForeground:(UIApplication *)application {
#pragma mark  集成第二步: 进入前台 打开meiqia服务

    
    [self qyFunc_cancelNotification];
    //结束后台任务
    [self endBack];
    //检查房间
    [self cheackRoomAbnormalities];
    [self startAllHeart];
    
    // 处理音乐过来的数据
    NSString *string = [UIPasteboard generalPasteboard].string;
    if (!string.isNotBlank) {
        return;
    }
    NSArray <NSString *>*arr = [string componentsSeparatedByString:@"#"];
    if (arr.count < 2) {
        return;
    }
    NSString *qyParm_tip = [NSString stringWithBase64EncodedString:arr[1]];
    NSArray *datas = [qyParm_tip componentsSeparatedByString:@"="];
    
    if (datas.count < 4) {
        return;
    }
    
    if ([datas.lastObject isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) return;
    
    [QYCLA_GrabSingViewModel GetCodeTeamId:datas[1] UserId:datas.lastObject invite:nil  qySucHandler:^(NSDictionary * _Nonnull qyParm_dict) {
        
        
        AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
        QYCLA_XZMusicRoomPushView *view = [[QYCLA_XZMusicRoomPushView alloc]initWithFrame:CGRectMake(10, -kScaleWidth(183)-kStatusBarHeight, kWidth - 20, kScaleWidth(120))];
        NSString *cate = qyParm_dict[@"category"];
        if ([cate isEqualToString:@"game"]) {
            view.qyParm_isGame = true;
            view.qyParm_teamId = qyParm_dict[@"game_id"];
        }else{
            view.qyParm_teamId = qyParm_dict[@"team_id"];
        }
        
        [view setViewData:qyParm_dict];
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

- (void)applicationDidEnterBackground:(UIApplication *)application {
#pragma mark  集成第三步: 进入后台 关闭美洽服务

    [self qyFunc_cancelNotification];
    
    _backstageNumber = 0;
    _backstageTimer = [NSTimer scheduledTimerWithTimeInterval:1 target:self selector:@selector(establishRoomTime) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:_backstageTimer forMode: NSRunLoopCommonModes];
    [self beginTask];
    
    TIMBackgroundParam  *param = [[TIMBackgroundParam alloc] init];
    //       [param setC2cUnread:unReadCount];
    [[TIMManager sharedInstance] doBackground:param succ:^() {
        kLog(@"doBackgroud Succ");
    } fail:^(int code, NSString * err) {
        kLog(@"Fail: %d->%@", code, err);
    }];
    [[NSNotificationCenter defaultCenter] postNotificationName:UIApplicationDidEnterBackgroundNotification object:nil];
    
}

- (void)application:(UIApplication *)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken {
#pragma mark  集成第四步: 上传设备deviceToken

    
    /// Required - 注册 DeviceToken
//    [JPUSHService registerDeviceToken:deviceToken];
    /*  swift 项目这样处理
     let devicetokenStr = (NSData.init(data: deviceToken).description as NSString).trimmingCharacters(in: NSCharacterSet(charactersIn: "<>") as CharacterSet).replacingOccurrences(of: " ", with: "", options: .literal, range: nil)
     MQManager.registerDeviceTokenString(devicetokenStr)
     */
    
    
#pragma mark  im
    
    [[NSUserDefaults standardUserDefaults] setValue:deviceToken forKey:@"deviceToken"];
    
}

- (void)applicationWillResignActive:(UIApplication *)application {
    // Sent when the application is about to move from active to inactive state. This qyParm_can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing qyParm_tasks, disable timers, and invalidate graphics rendering callbacks. Games should use this method to pause the qyParm_game.
}




- (void)applicationDidBecomeActive:(UIApplication *)application {
    // Restart qyParm_any qyParm_tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    
    
    BOOL first = [[NSUserDefaults standardUserDefaults] boolForKey:kHMD("first_yinsizhengce")];

    if (first) {
        if (@available(iOS 14, *)) {
            [ATTrackingManager requestTrackingAuthorizationWithCompletionHandler:^(ATTrackingManagerAuthorizationStatus status) {
                NSString *idfa = @"";
                if (status == ATTrackingManagerAuthorizationStatusAuthorized) {
                    idfa = [[ASIdentifierManager sharedManager].advertisingIdentifier UUIDString];
                } else {
                    idfa = [[ASIdentifierManager sharedManager].advertisingIdentifier UUIDString];
                }
            }];
        }
    }


    [[TIMManager sharedInstance] doForeground:^() {
        kLog(@"doForegroud Succ");
    } fail:^(int code, NSString * err) {
        kLog(@"Fail: %d->%@", code, err);
    }];
    
    [[NSNotificationCenter defaultCenter] postNotificationName:UIApplicationDidBecomeActiveNotification object:nil];
}


- (void)applicationWillTerminate:(UIApplication *)application {
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    kLog(@"后台挂掉了");
    
//    [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    [QYCLA_BuriedPointTool uploadPointData];
//    [NSThread sleepForTimeInterval:2];
    
}

- (void)establishRoomTime{
    _backstageNumber++;
    kLog(@"后台运行:%ld秒了",(long)_backstageNumber);
}

//申请后台
-(void)beginTask
{
    kLog(@"begin=============");
    _backIden = [[UIApplication sharedApplication] beginBackgroundTaskWithExpirationHandler:^{
        //在时间到之前会进入这个block，一般是iOS7及以上是3分钟。按照规范，在这里要手动结束后台，你不写也是会结束的（据说会crash）
        kLog(@"将要挂起=============");
        [self endBack];
    }];
}

//注销后台
-(void)endBack
{
    [QYCLA_BuriedPointTool uploadPointData];
    kLog(@"end=============");
    [_backstageTimer invalidate];
    _backstageTimer = nil;
    
    [[UIApplication sharedApplication] endBackgroundTask:_backIden];
    _backIden = UIBackgroundTaskInvalid;
}

///禁用第三方键盘
//- (BOOL)application:(UIApplication*)application shouldAllowExtensionPointIdentifier:(NSString*)extensionPointIdentifier {
//    
//    if ([extensionPointIdentifier isEqualToString:UIApplicationKeyboardExtensionPointIdentifier]) {
//        return NO;
//    }
//    return YES;
// 
//}



- (void)cheackRoomAbnormalities {
    //弹窗消失 roomid 存在 则提示重新进入房间
    if ([LEEAlert getAlertWindow] != nil) {
        return;;
    }
    if (JPSEInstance.qyParm_suspensionView == nil && JPSEInstance.qyParm_currentSuspensionId.isNotBlank ) {
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        for (UIViewController *qyParm_subVC in vc.navigationController.viewControllers) {
            if ([qyParm_subVC isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
                return;
            }
        }
//        ![[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] isKindOfClass:[QYCLA_VoiceRoomBaseController class]]
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"因网络波动导致房间断开，是否进行重连？" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:nil room_id:JPSEInstance.qyParm_currentSuspensionId room_password:nil qySucHandler:^(QYCLA_VoiceRoomBaseModel *qyParm_baseModel) {
                
            }];
        }];
    }
}


- (BOOL)application:(UIApplication *)application openURL:(NSURL *)url sourceApplication:(NSString *)sourceApplication annotation:(id)annotation{
    
    if ([url.host isEqualToString:@"safepay"]) {
//        //跳转支付宝钱包进行支付，处理支付结果
        [[AlipaySDK defaultService] processOrderWithPaymentResult:url standbyCallback:^(NSDictionary *resultDic) {
            kLog(@"result = %@",resultDic.yy_modelDescription);
        }];
    }else if ([WXApi handleOpenURL:url delegate:self]){
        [WXApi handleOpenURL:url delegate:self];
    }
    
  
    
    return YES;
}

- (BOOL)application:(UIApplication *)app openURL:(NSURL *)url options:(NSDictionary<NSString*, id> *)options
{
    if ([url.host isEqualToString:@"safepay"]) {
        //跳转支付宝钱包进行支付，处理支付结果
        [[AlipaySDK defaultService] processOrderWithPaymentResult:url standbyCallback:^(NSDictionary *resultDic) {
            kLog(@"result = %@",resultDic.yy_modelDescription);
        }];
    }else if ([WXApi handleOpenURL:url delegate:self]){
        [WXApi handleOpenURL:url delegate:self];
    }
    
    
    return YES;
}
@end
