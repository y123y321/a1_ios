
#import "QYCLA_YZEGlobalTool.h"
#import "QYCLA_YZEKeyChain.h"
#import "AppDelegate+Root.h"
#include <sys/sysctl.h>
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_MyCoinController.h"
#import "QYCLA_BindPhoneController.h"
#import "QYCLA_GlobalSingletonModel.h"
#import <AdSupport/AdSupport.h>
#import "QYCLA_TaskMainVC.h"
#import "QYCLA_SignInPopView.h"
#import "AppDelegate.h"
#import "QYCLA_HomeNewbieGuidanceView.h"
#import "QYCLA_TeanagerTipsView.h"
#import "QYCLA_UpdateView.h"
#import "QYCLA_XZQuickLoginTool.h"
#import "QYCLA_Loading.h"
#import "LEEAlert.h"
#import "QYCLA_WebBaseController.h"
#import "QYCLA_XZSkillCerMainVC.h"
#import "QYCLA_SkillModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_NewCerVC.h"
#import "QYCLA_PerfectVC.h"
#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "HWPanModal.h"

#import "QYCLA_NewSkillReqVC.h"
#import "QYCLA_AllSkillVC.h"

static NSString *const DEVICE_UNIQUE_ID = @"uuidName";
static NSString *const OPERATION_STSTEM = @"ios";

@implementation YZERoomCategoryTypeModel


+ (instancetype)qyFunc_modelWithTitle:(NSString *)title type:(NSString *)type titleColor:(UIColor *)titleColor backgroundColor:(UIColor *)backgroundColor{
    
    YZERoomCategoryTypeModel *model = [[YZERoomCategoryTypeModel alloc] init];
    model.title = title;
    model.type = type;
    model.titleColor = titleColor;
    model.backgroundColor = backgroundColor;
    return model;
}


@end

@implementation QYCLA_YZEGlobalTool

+ (void)qyFunc_autoChooseRoot {
    
    [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_autoSelectRoot];
    
}

+ (void)qyFunc_autoChooseRootWithLoginTips:(NSString *)sweet_tips {
    
    [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_autoSelectRootWithLoginTips:sweet_tips animated:YES];
    
}

+ (void)qyFunc_autoChooseRootWithLoginTips:(NSString *)sweet_tips animated:(BOOL)animated{
    
    [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_autoSelectRootWithLoginTips:sweet_tips animated:animated];
    
}

+ (NSDictionary *)qyFunc_getPublicParameters {
    
    
    NSString *timeStamp = [NSString qyFunc_getCurrentTimeStamp];
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("public_app_os")] = OPERATION_STSTEM;
    
    parameters[kHMD("public_app_flg")] = qyParm_MCOPackageName;
    
    parameters[kHMD("public_app_version")] = [self qyFunc_getAppVersion];
    
    parameters[kHMD("public_app_version_code")] = APP_BUILD;
    
    parameters[kHMD("public_device_id")] = [self qyFunc_getDeviceUniqueIdentifier];
    
    parameters[kHMD("timestamp")] = timeStamp;
    
    parameters[kHMD("public_idfa")] = [[[ASIdentifierManager sharedManager] advertisingIdentifier] UUIDString];
    
    parameters[kHMD("public_app_channel")] = kVOICEAPPLE;
    
    
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    NSString *access_token;
    if (qyParm_userModel != nil && qyParm_userModel.access_token.isNotBlank) {
        access_token = qyParm_userModel.access_token;
        parameters[kHMD("access_token")] = qyParm_userModel.access_token;
    } else {
        access_token = @"";
    }
    
    NSString *sign = [NSString stringWithFormat:@"%@_%@_%@" ,access_token ,timeStamp, kHMD("xAVldX55t1bRybFk")];
    NSString *signMD5 = [sign md5String];
    parameters[kHMD("sign")] = signMD5;
    
//    kLog(@"---public_idfa=%@---公共参数--%@", [[[ASIdentifierManager sharedManager] advertisingIdentifier] UUIDString], parameters);
    
    return [parameters copy];
    
}




+ (UIViewController *)qyFunc_findNoAlertCurrentViewControllor{
    
    UIViewController* vc = [UIApplication sharedApplication].keyWindow.rootViewController;
    while (1)
    {
        kLog(@"---qyParm_findNoAlertCurrentViewControllor%@", vc);
        if ([vc isKindOfClass:[UITabBarController class]]) {
            vc = ((UITabBarController*)vc).selectedViewController;
            kLog(@"---qyParm_findNoAlertCurrentViewControllor%@", vc);
        }
        if ([vc isKindOfClass:[UINavigationController class]]) {
            vc = ((UINavigationController*)vc).visibleViewController;
            kLog(@"---qyParm_findNoAlertCurrentViewControllor%@", vc);
        } else{
            break;
        }
    }
    kLog(@"---qyParm_findNoAlertCurrentViewControllor%@", vc);
    return vc;
    
}





+ (UIViewController *)qyFunc_findCurrentViewControllor{
    
    UIViewController* vc = [UIApplication sharedApplication].keyWindow.rootViewController;
    while (1)
    {
        if ([vc isKindOfClass:[UITabBarController class]]) {
            vc = ((UITabBarController*)vc).selectedViewController;
        }
        if ([vc isKindOfClass:[UINavigationController class]]) {
            vc = ((UINavigationController*)vc).visibleViewController;
        }
        if (vc.presentedViewController) {
            vc = vc.presentedViewController;
        }else{
            break;
        }
    }
    return vc;
    
}

+ (UIViewController *)qyFunc_getCurrentDisplayController {
    __block UIWindow *normalWindow = [[UIApplication sharedApplication] keyWindow];
    NSArray *windows = [[UIApplication sharedApplication] windows];
    if (normalWindow.windowLevel != UIWindowLevelNormal) {
        [windows enumerateObjectsUsingBlock:^(__kindof UIWindow * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (obj.windowLevel == UIWindowLevelNormal) {
                normalWindow = obj;
                *stop        = YES;
            }
        }];
    }
    
    return [self cpx_getTopViewController:normalWindow.rootViewController];
}
+ (UIViewController *)cpx_getTopViewController:(UIViewController *)inViewController {
    while (inViewController.presentedViewController) {
        inViewController = inViewController.presentedViewController;
    }
    
    if ([inViewController isKindOfClass:[UITabBarController class]]) {
        UIViewController *selectedVC = [self cpx_getTopViewController:((UITabBarController *)inViewController).selectedViewController];
        return selectedVC;
    } else if ([inViewController isKindOfClass:[UINavigationController class]]) {
        UIViewController *selectedVC = [self cpx_getTopViewController:((UINavigationController *)inViewController).visibleViewController];
        return selectedVC;
    } else {
        return inViewController;
    }
}



+ (NSString *)qyFunc_convertObjectIntoStringWithObject:(id)object {
    NSError *error;
    
    if (object == nil) {
        return @"";


        
        
    }
    
    if (![object isKindOfClass:[NSDictionary class]] && ![object isKindOfClass:[NSArray class]]) {
        return @"";


        
        
    }
    
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:object options:NSJSONWritingPrettyPrinted error:&error];
    
    NSString *jsonString;
    
    if (!jsonData) {
        
        kLog(@"%@",error);
        
    }else{
        
        jsonString = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
        
    }
    
    NSMutableString *mutStr = [NSMutableString stringWithString:jsonString];
    
    NSRange range = {0,jsonString.length};
    
    
    [mutStr replaceOccurrencesOfString:@" " withString:@"" options:NSLiteralSearch range:range];


    
    
    
    NSRange range2 = {0,mutStr.length};
    
    
    [mutStr replaceOccurrencesOfString:@"\n" withString:@"" options:NSLiteralSearch range:range2];


    
    
    
    return mutStr;
    
}

+ (id)qyFunc_convertJsonStringIntoObjectWithJsonString:(NSString *)jsonString {
    if (jsonString == nil) {
        return nil;
    }
    
    NSData *jsonData = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
    NSError *err;
    NSDictionary *dic = [NSJSONSerialization JSONObjectWithData:jsonData
                                                        options:NSJSONReadingMutableContainers
                                                          error:&err];
    if(err)
    {
        kLog(@"json解析失败：%@",err);
        return nil;
    }
    return dic;
}

+ (BOOL)qyFunc_isNewDevice{
    NSString * strUUID = (NSString *)[QYCLA_YZEKeyChain qyParm_loadWithIdentifier:DEVICE_UNIQUE_ID];
    return !strUUID.isNotBlank;
}



+ (NSString *)qyFunc_getDeviceUniqueIdentifier {
    
    
    NSString * strUUID = (NSString *)[QYCLA_YZEKeyChain qyParm_loadWithIdentifier:DEVICE_UNIQUE_ID];
    
    
    if (!strUUID.isNotBlank)
        
    {
        
        CFUUIDRef uuidRef = CFUUIDCreate(kCFAllocatorDefault);
        
        strUUID = (NSString *)CFBridgingRelease(CFUUIDCreateString (kCFAllocatorDefault,uuidRef));
        
        strUUID = [strUUID stringByReplacingOccurrencesOfString:@"-" withString:@""];


        
        
        
        [QYCLA_YZEKeyChain qyParm_storeWithIdentifier:DEVICE_UNIQUE_ID data:strUUID];
        
    }
    
    kLog(@"---strUUID=%@---bundleid=%@", strUUID ,[[[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleIdentifier"]);
    
    return [strUUID lowercaseString];
    
}




+ (NSString *)qyFunc_getAppVersion {
    NSDictionary *infoDictionary = [[NSBundle mainBundle] infoDictionary];
    NSString *app_Version = [infoDictionary objectForKey:kHMD("CFBundleShortVersionString")];
    
    return app_Version;
}

+ (NSString *)qyFunc_getBuildVersion {
    NSDictionary *infoDictionary = [[NSBundle mainBundle] infoDictionary];
    NSString *buildersion = [infoDictionary objectForKey:kHMD("CFBundleVersion")];
    
    return buildersion;
}

+ (NSString *)getPlatform {
    size_t size;
    sysctlbyname("hw.machine", NULL, &size, NULL, 0);
    char *answer = malloc(size);
    sysctlbyname("hw.machine", answer, &size, NULL, 0);
    NSString *results = [NSString stringWithCString:answer encoding: NSUTF8StringEncoding];
    free(answer);
    return results;
}

+ (void)saveAgent {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        static WKWebView *webView = nil;
        webView = [[WKWebView alloc] init];
        [webView evaluateJavaScript:kHMD("navigator.userAgent") completionHandler:^(id _Nullable result, NSError * _Nullable error) {

            [[NSUserDefaults standardUserDefaults] setObject:result forKey:kHMD("qyFunc_kTTWebViewDefaultWebUserAgent")];

            [[NSUserDefaults standardUserDefaults] synchronize];
            webView = nil;
        }];
    });
}

+ (NSArray <YZERoomCategoryTypeModel *>*)qyFunc_getRoomCategoryTypeArray {
    
    YZERoomCategoryTypeModel *normal = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"交友" type:qyParm_MCORoomTagNormal titleColor:kColor(0x08D5B2) backgroundColor:kColor(0xD2FFEA)];
    
    YZERoomCategoryTypeModel *qyParm_radio = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"电台" type:qyParm_MCORoomTagRadio titleColor:kColor(0xFFAF30) backgroundColor:kColor(0xFFF8C9)];
    
    YZERoomCategoryTypeModel *friend = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"速配" type:qyParm_MCORoomTagFriend titleColor:kPinkColor backgroundColor:kColor(0xFFE1EF)];
    
    
    YZERoomCategoryTypeModel *music = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"音乐" type:qyParm_MCORoomTagMusic titleColor:kColor(0x17BEEE) backgroundColor:kColor(0xCEF4FF)];
    
    YZERoomCategoryTypeModel *battle = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"团战" type:qyParm_MCORoomTagBattle titleColor:kThemeColor backgroundColor:kColor(0xE6E4FF)];
    
    YZERoomCategoryTypeModel *order = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"派单" type:qyParm_MCORoomTagOrder titleColor:kColor(0xffffff) backgroundColor:kColor(0xFFB440)];
    
    
    YZERoomCategoryTypeModel *qyParm_live = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"直播" type:qyParm_MCORoomTagLive titleColor:kColor(0xffffff) backgroundColor:kColor(0xFFB440)];
    
    YZERoomCategoryTypeModel *qyParm_live2 = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"小圈厅" type:qyParm_MCORoomTagCircle titleColor:kColor(0xffffff) backgroundColor:kColor(0xFFB440)];
    
    YZERoomCategoryTypeModel *patted = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"拍拍厅" type:qyParm_MCORoomTagPatted titleColor:kColor(0xffffff) backgroundColor:kColor(0xFFB440)];

    YZERoomCategoryTypeModel *sale = [YZERoomCategoryTypeModel qyFunc_modelWithTitle:@"拍卖厅" type:qyParm_MCORoomTagBiding titleColor:kColor(0xffffff) backgroundColor:kColor(0xFFB440)];

    return @[friend,normal,qyParm_radio,music,battle,order,qyParm_live,qyParm_live2,patted,sale];
    
}

+ (void)qyFunc_showPhotoAlertWithCameraHandler:(void (^)(void))cameraHandler albumHandler:(void (^)(void))albumHandler {
    
    [QYCLA_YZEGlobalTool qyFunc_showSheet:@[@"拍照",@"从相册选择照片"] blockArray:@[^{
        if (cameraHandler) {
            cameraHandler();
        }
    },^{
        if (albumHandler) {
            albumHandler();
        }
    }]];

    
    
}

+ (NSArray *)ttvoiceFc_qyFunc_returnRoomBackgroundModelArrayWithRoom_category:(NSString *)room_category {
    
    YZESetRoomBackgroundBaseModel *qyParm_backgroundBaseModel = [QYCLA_GlobalSingletonModel shareInstance].backgroundBaseModel;
    
    if ([room_category isEqualToString:qyParm_MCORoomTagNormal]) {
        return qyParm_backgroundBaseModel.normalArray;
    } else if ([room_category isEqualToString:qyParm_MCORoomTagRadio]) {
        return qyParm_backgroundBaseModel.radioArray;
    } else if ([room_category isEqualToString:qyParm_MCORoomTagFriend]) {
        return qyParm_backgroundBaseModel.friendArray;
    } else if ([room_category isEqualToString:qyParm_MCORoomTagMusic]) {
        return qyParm_backgroundBaseModel.musicArray;
    } else if ([room_category isEqualToString:qyParm_MCORoomTagBattle]) {
        return qyParm_backgroundBaseModel.battleArray;
    } else {
        return qyParm_backgroundBaseModel.normalArray;
    }
    
}


+ (NSString *)ttvoiceFc_qyFunc_returnRoomBackgroundImageWithRoom_category:(NSString *)room_category room_background:(NSString *)room_background {
    
    
    
    NSArray *moedlArray = [self ttvoiceFc_qyFunc_returnRoomBackgroundModelArrayWithRoom_category:room_category];
    
    NSInteger backgroundIndex = [room_background integerValue];
    
    if (backgroundIndex <= 0) {
        backgroundIndex = 1;
    }
    
    if (backgroundIndex > moedlArray.count) {
        backgroundIndex = moedlArray.count;
    }
    
    YZESetRoomBackgroundModel *model = moedlArray[backgroundIndex - 1];
    
    return model.imageName;
    
}

+ (UIImage *)qyFunc_returnImageFromCache:(NSString *)imageName {
    
    return [[[QYCLA_YZEUIKit sharedInstance] getConfig] getResourceFromCache:TUIKitResource(imageName)];
    
}

+ (void)qyFunc_gotoTaskWithTitle:(NSString *)title message:(NSString *)message cancelHandler:(void (^)(void))cancelHandler sureHandler:(void (^)(void))sureHandler {
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:title content:message leftTitle:@"取消" leftAction:^{
        if (cancelHandler) {
            cancelHandler();
        }
        
    }  rightRititle:@"赚积分" rightAction:^{
        if (sureHandler) {
            sureHandler();
        }
        
    }];
}

+ (void)qyFunc_gotoTaskWithTitle:(NSString *)title message:(NSString *)message qyParm_rechargeSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler {
    kWeakObj(self);
    [self qyFunc_gotoTaskWithTitle:title message:message cancelHandler:^{
        
    } sureHandler:^{
        
        kStrongObj(self);
        [self qyFunc_gotoTaskWithRechargeSuccessHandler:sweet_rechargeSuccessHandler];
    }];
    
}

+ (void)qyFunc_gotoTaskWithRechargeSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler {
    QYCLA_TaskMainVC *taskCenter = [[QYCLA_TaskMainVC alloc] init];
    
    taskCenter.qyParm_updateHandler = ^{
        
        if (sweet_rechargeSuccessHandler) {
            sweet_rechargeSuccessHandler();
        }
    };
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    [vc.navigationController pushViewController:taskCenter animated:YES];
    
}


+ (void)qyFunc_gotoRechargeWithTitle:(NSString *)title message:(NSString *)message cancelHandler:(void (^)(void))cancelHandler sureHandler:(void (^)(void))sureHandler {
    
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:title content:message leftTitle:@"取消" leftAction:^{
        if (cancelHandler) {
            cancelHandler();
        }
        
    }  rightRititle:@"去充值" rightAction:^{
        if (sureHandler) {
            sureHandler();
        }
        
    }];
    
}



+ (void)qyFunc_gotoRechargeWithTitle:(NSString *)title message:(NSString *)message qyParm_rechargeSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler {
    kWeakObj(self);
    [self qyFunc_gotoRechargeWithTitle:title message:message cancelHandler:^{
        
        
    } sureHandler:^{
        kStrongObj(self);
        [self qyFunc_gotoRechargeWithRechargeSuccessHandler:sweet_rechargeSuccessHandler];
        
    }];
    
}
+ (void)qyFunc_gotoRechargeWithRechargeSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler {
    QYCLA_MyCoinController *myCoin = [[QYCLA_MyCoinController alloc] init];
    
    myCoin.qyParm_rechargeSuccessHandler = ^{
        
        if (sweet_rechargeSuccessHandler) {
            sweet_rechargeSuccessHandler();
        }
        
    };
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    
    [vc.navigationController pushViewController:myCoin animated:YES];
    
}

+ (UIImage *)qyFunc_createQrCodeImageWithUrl:(NSString *)url withSize:(CGFloat)size {
    
    CIFilter *filter = [CIFilter filterWithName:kHMD("CIQRCodeGenerator")];
    
    [filter setDefaults];
    
    NSData *data = [url dataUsingEncoding:NSUTF8StringEncoding];
    [filter setValue:data forKey:kHMD("inputMessage")];
    
    CIImage *outputImage = [filter outputImage];
    CGRect extent = CGRectIntegral(outputImage.extent);
    CGFloat scale = MIN(size/CGRectGetWidth(extent), size/CGRectGetHeight(extent));
    size_t width = CGRectGetWidth(extent) * scale;
    size_t height = CGRectGetHeight(extent) * scale;
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceGray();
    CGContextRef bitmapRef = CGBitmapContextCreate(nil, width, height, 8, 0, cs, (CGBitmapInfo)kCGImageAlphaNone);
    CIContext *context = [CIContext contextWithOptions:nil];
    CGImageRef bitmapImage = [context createCGImage:outputImage fromRect:extent]; CGContextSetInterpolationQuality(bitmapRef, kCGInterpolationNone); CGContextScaleCTM(bitmapRef, scale, scale); CGContextDrawImage(bitmapRef, extent, bitmapImage);
    CGImageRef scaledImage = CGBitmapContextCreateImage(bitmapRef);
    CGContextRelease(bitmapRef);
    CGImageRelease(bitmapImage);
    return [UIImage imageWithCGImage:scaledImage];
}


+ (BOOL)qyFunc_isUserNotificationEnable {
    BOOL qyParm_isEnable = NO;
    
    UIUserNotificationSettings *setting = [[UIApplication sharedApplication] currentUserNotificationSettings];
    qyParm_isEnable = (UIUserNotificationTypeNone == setting.types) ? NO : YES;
    
    
    return qyParm_isEnable;
}

+ (void)qyFunc_goToAppSystemSetting {
    UIApplication *application = [UIApplication sharedApplication];
    NSURL *url = [NSURL URLWithString:UIApplicationOpenSettingsURLString];
    if ([application canOpenURL:url]) {
        if ([application respondsToSelector:@selector(openURL:options:completionHandler:)]) {
            if (@available(iOS 10.0, *)) {
                [application openURL:url options:@{} completionHandler:nil];
            } else {
                [application openURL:url];
            }
        } else {
            [application openURL:url];
        }
    }
}

static NSArray *_qyParm_colorArray;
+ (void)load {
    _qyParm_colorArray = @[kColor(0xfffff3), kColor(0xf3fff3), kColor(0xf3f4ff), kColor(0xfff3f5)];
    
    
}



+ (UIColor *)qyFunc_randomPlaceholderColor {
    
    NSUInteger r = arc4random_uniform(((int)_qyParm_colorArray.count));
    
    return _qyParm_colorArray[r];
    
}

+ (void)qyFunc_showCountDownOptionWithArray:(NSArray <YZEVoiceRoomBaseCountDownListModel *>*)array seat_number:(NSString *)seat_number room_id:(NSString *)room_id qyParm_room_seat_count_down_duration:(NSInteger)sweet_room_seat_count_down_duration {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = room_id;

    
    
    parameters[@"seat_number"] = seat_number;
    
    
    if (sweet_room_seat_count_down_duration > 0) {
        
        [QYCLA_CommonRequestManager qyFunc_seatCancelCountDownWithParameter:parameters qySucHandler:^(id  _Nonnull responseObject) {
            
        }];
        
    } else {

        
        NSMutableArray *tittArr = [NSMutableArray array];
        NSMutableArray *blockArr = [NSMutableArray array];
        for (YZEVoiceRoomBaseCountDownListModel *model in array) {
            [tittArr addObject:model.title];
            [blockArr addObject:^void() {
                parameters[kHMD("count_down_second")] = model.duration;
                [QYCLA_CommonRequestManager qyFunc_seatStartCountDownWithParameter:parameters qySucHandler:^(id  _Nonnull responseObject) {
                }];
            }];
        }
        [QYCLA_YZEGlobalTool qyFunc_showSheet:tittArr blockArray:blockArr];
    }
}

+ (void)qyFunc_clearSeatHoneyWithSeat_number:(NSString *)seat_number room_id:(NSString *)room_id {
    
    if ([seat_number isEqualToString:@"-1"]) {

        [QYCLA_CommonRequestManager qyFunc_clearSeatHoneyWithSeat_number:seat_number room_id:room_id];
        return;
    }
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认清空当前麦位甜心值？" leftTitle:@"取消" leftAction:^{
        
    }  rightRititle:@"清空" rightAction:^{
        [QYCLA_CommonRequestManager qyFunc_clearSeatHoneyWithSeat_number:seat_number room_id:room_id];
        
    }];
    
    
    
}

+ (void)qyFunc_checkBindPhoneWithMessage:(NSString *)message {
    [LEEAlert closeWithCompletionBlock:nil];
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:message leftTitle:@"取消" leftAction:^{
        
    }  rightRititle:@"去绑定" rightAction:^{
        [self qyFunc_removeWindowView];
        [QYCLA_YZEGlobalTool qyFunc_pushBindPhoneVC];
        
    }];
    
    
}
+ (void)qyFunc_removeWindowView {
    
    AppDelegate *delegate = (AppDelegate *)[UIApplication sharedApplication].delegate;
    
    for (UIView *view in delegate.window.subviews) {
        
        if ([view isKindOfClass:[QYCLA_SignInPopView class]] || [view isKindOfClass:[QYCLA_HomeNewbieGuidanceView class]] || [view isKindOfClass:[QYCLA_TeanagerTipsView class]] || [view isKindOfClass:[QYCLA_UpdateView class]]) {
            
            [view removeFromSuperview];
        }
        
    }
    
}


+ (BOOL)qyFunc_touchVoiceOrRecordVoiceToast {
    
    if (QYCLA_JPSuspensionEntrance.sharedInstance.qyParm_suspensionView != nil && QYCLA_JPSuspensionEntrance.sharedInstance.qyParm_currentSuspensionId.isNotBlank) {
        if (QYCLA_JPSuspensionEntrance.sharedInstance.inVoice) {
            [Toast showTipsViewWithString:@"当前正在语音通话，需要先挂断再进行哦~"];
            return NO;
        }
        [Toast showTipsViewWithString:@"当前正在聊天室中，需要先关闭聊天室再进行哦~"];
        return NO;
    } else {
        return YES;
    }
    
}


+ (UIColor *)qyFunc_getUserAgeDataBackgroundColor {
    return kColor(0xFFE1EF);
}

+ (UIColor *)qyFunc_getUserAgeDataTextColor {
    return kPinkColor;
}


+ (UIColor *)qyFunc_getUserZodiacDataBackgroundColor {
    return kColor(0xD2FFEA);
}

+ (UIColor *)qyFunc_getUserZodiacDataTextColor {
    return kColor(0x08D5B2);
}

+ (UIColor *)qyFunc_getUserProfessionDataBackgroundColor {
    return kColor(0xCEF4FF);
}

+ (UIColor *)qyFunc_getUserProfessionDataTextColor {
    return kColor(0x17BEEE);
}

+ (UIColor *)qyFunc_getUserCityDataBackgroundColor {
    return kColor(0xFFF8C9);
}

+ (UIColor *)qyFunc_getUserCityDataTextColor {
    return kColor(0xFFAF30);
}



+ (NSMutableAttributedString *)qyFunc_markString:(NSString *)str color:(UIColor *)color font:(UIFont *)font
{
    
    if ([self isNull:str]) {
        str = @"";

    }
    NSMutableAttributedString *attributedString_M = [[NSMutableAttributedString alloc] initWithString:str ];
    
    if ([self isNull:str]) {
        return attributedString_M;
    }
    if (![self isNull:color]) {
        [attributedString_M addAttribute:NSForegroundColorAttributeName
                                   value:color
                                   range:NSMakeRange(0, str.length)];
    }
    if (![self isNull:font]) {
        [attributedString_M addAttribute:NSFontAttributeName
                                   value:font
                                   range:NSMakeRange(0, str.length)];
    }
    
    return attributedString_M;
}

+ (BOOL)isNull:(id)obj
{
    if ([obj isKindOfClass:[NSString class]]) {
        return obj == nil || [obj isEqual:[NSNull null]] || [obj isEqualToString:kHMD("<null>")] || [self isEmpty:obj];
        
    } else {
        return obj == nil || [obj isEqual:[NSNull null]];
    }
}

+ (BOOL)isEmpty:(NSString *)str
{
    if (!str) {
        return YES;
    } else {
        NSCharacterSet *set = [NSCharacterSet whitespaceAndNewlineCharacterSet];
        
        NSString *trimedString = [str stringByTrimmingCharactersInSet:set];
        
        if ([trimedString length] == 0) {
            return YES;
        } else {
            return NO;
        }
    }
}



+ (void)qyFunc_gotoTaskPlaceOrderByUserid:(NSString *)userId WithSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler {
    
    if ([userId isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        [Toast showTipsViewWithString:@"不能给自己下单哦~"];
        return;
    }
    
    if (sweet_rechargeSuccessHandler) {
        sweet_rechargeSuccessHandler();
    }
}




+ (NSMutableAttributedString *)qyFunc_stringWithHighLightSubstring:(NSString *)totalString substring:(NSString *)substring {
    NSMutableAttributedString * attributedString = [[NSMutableAttributedString alloc] initWithString:totalString];
    NSString * copyTotalString = totalString;
    NSMutableString * replaceString = [NSMutableString stringWithCapacity:0];
    for (int i = 0; i < substring.length; i ++) {
        [replaceString appendString:@" "];


        
        
    }
    while ([copyTotalString rangeOfString:substring].location != NSNotFound) {
        NSRange range = [copyTotalString rangeOfString:substring];
        [attributedString addAttribute:NSForegroundColorAttributeName value:kRedColor range:range];
        copyTotalString = [copyTotalString stringByReplacingCharactersInRange:range withString:replaceString];
    }
    return attributedString;
}

+ (NSMutableAttributedString *)qyFunc_stringWithHighLightSubstring:(NSString *)totalString substring:(NSString *)substring color:(UIColor *)color {
    NSMutableAttributedString * attributedString = [[NSMutableAttributedString alloc] initWithString:totalString];
    NSString * copyTotalString = totalString;
    NSMutableString * replaceString = [NSMutableString stringWithCapacity:0];
    for (int i = 0; i < substring.length; i ++) {
        [replaceString appendString:@" "];


        
        
    }
    while ([copyTotalString rangeOfString:substring].location != NSNotFound) {
        NSRange range = [copyTotalString rangeOfString:substring];
        [attributedString addAttribute:NSForegroundColorAttributeName value:color range:range];
        copyTotalString = [copyTotalString stringByReplacingCharactersInRange:range withString:replaceString];
    }
    return attributedString;
}

+(NSAttributedString *)setLabelSpace:(UILabel*)label withSpace:(CGFloat)space withFont:(UIFont*)font substring:(NSString *)substring color:(UIColor *)color {
    
    
    NSMutableAttributedString * attributedString = [[NSMutableAttributedString alloc] initWithString:label.text];
    NSString * copyTotalString = label.text;
    NSMutableString * replaceString = [NSMutableString stringWithCapacity:0];
    for (int i = 0; i < substring.length; i ++) {
        [replaceString appendString:@" "];


        
        
    }
    while ([copyTotalString rangeOfString:substring].location != NSNotFound) {
        NSRange range = [copyTotalString rangeOfString:substring];
        [attributedString addAttribute:NSForegroundColorAttributeName value:color range:range];
        copyTotalString = [copyTotalString stringByReplacingCharactersInRange:range withString:replaceString];
    }
    
    
    NSMutableParagraphStyle *paraStyle = [[NSMutableParagraphStyle alloc] init];
    paraStyle.alignment = NSTextAlignmentCenter;
    paraStyle.lineSpacing = space;
    NSDictionary *dic = @{NSFontAttributeName:font, NSParagraphStyleAttributeName:paraStyle
    };
    
    [attributedString addAttributes:dic range:NSMakeRange(0, label.text.length)];
    
    return attributedString;
}

+(BOOL)isBindPhoneNum:(YZEBindPhoneType)type{
    QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
    NSString *showStr = @"为了您的账户安全，请绑定手机号";
    switch (type) {
        case YZEBindPhoneMyRoom:
            showStr = @"绑定手机才能创建自己的房间哦～";
            break;
        case YZEBindPhoneComment:
            showStr = @"绑定手机才能评论哦～";
            break;
        case YZEBindPhoneReleaseNews2:
            showStr = @"绑定手机才能发布心情哦～";
            break;
        case YZEBindPhoneReleaseNews:
            showStr = @"绑定手机才能发布动态哦～";
            break;
        case YZEBindPhoneRecharge:
            showStr = @"绑定手机才能充值哦～";
            break;
        case YZEBindPhoneLoginOut:
            showStr = @"当前为游客模式登录，请绑定手机号以防账号丢失，账号内的金币，收益将无法找回！";
            break;
        case YZEBindPhoneSingGame:
            
            showStr = @"绑定手机才能创建自己的房间哦～";
            break;
        case YZEBindPhoneGoSingGame:
            showStr = @"绑定手机才能进入组队游戏的房间哦～";
            break;
        case YZEBindPhonePwd:
            showStr = @"绑定手机才能设置密码哦～";
            break;
        case YZEBindPhonePrivate:
            showStr = @"绑定手机才能发送私信哦～";
            break;
        default:
            break;
    }
    
    switch (type) {
        case YZEBindPhonePay:
        case YZEBindPhoneRecharge:
        case YZEBindPhoneLoginOut:{
            if ([model.account_login_method_flg isEqualToString:@"Y"]) {


                
                
                return true;
            }
        }
            break;
        default:
            break;
    }
    
    if (model.user_phone.length == 0) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:showStr leftTitle:@"取消" leftAction:^{
            
        }  rightRititle:@"去绑定" rightAction:^{
            [QYCLA_YZEGlobalTool qyFunc_pushBindPhoneVC];
            
        }];
        return false;
    }
    return true;
}


+ (void)qyFunc_pushBindPhoneVC {
    MJWeakSelf
    UIViewController *showVC = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    [[QYCLA_XZQuickLoginTool sharedInstance] showQuickLoginViewByVC2:showVC loginBlock:^(NSString * _Nonnull token, NSString * _Nonnull accessToken) {
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("token")] = token;
        
        parameters[kHMD("accessToken")] = accessToken;
        
        parameters[kHMD("device_no")] = [QYCLA_YZEGlobalTool qyFunc_getDeviceUniqueIdentifier];
        parameters[kHMD("businessid")] = BUSINESS_ID;

        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/bindPhoneByToken") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            
            NSDictionary *data = [responseObject valueForKey:@"d"];

            QYCLA_UserModel *qyParm_userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
            
            QYCLA_UserModel *usermode = [QYCLA_UserDefaults qyFunc_getUserModel];
            usermode.user_phone = qyParm_userModel.user_phone;
            usermode.account_login_method_flg = @"Y";

            [QYCLA_UserDefaults qyFunc_storeUserModel:usermode];

            [Toast showTipsViewWithString:@"手机绑定成功!"];
            [[QYCLA_XZQuickLoginTool sharedInstance] qyFunc_closeQuickView];
        } qyFiaHandler:^(NSError * _Nonnull error) {
            [[QYCLA_XZQuickLoginTool sharedInstance] qyFunc_closeQuickView];
        } showLoading:true];
    }qyParm_failBlock:^{
        dispatch_async(dispatch_get_main_queue(), ^{
            QYCLA_BindPhoneController *vc = [[QYCLA_BindPhoneController alloc] init];
            vc.isQuick = true;
            [showVC presentPanModal:vc];
        });
    }isLogin:false];
}


+ (NSArray<UIImage *> *)getTagBg {
    NSInteger index = arc4random() % 4;
    NSString *icon = [NSString stringWithFormat:kHMD("img_default_0%d"),index];
    
    NSString *iconbg = [NSString stringWithFormat:kHMD("img_bg_0%d"),index];
    
    return @[[UIImage imageNamed:icon],[UIImage imageNamed:iconbg]];
}

+ (void)qyFunc_showTitle1:(NSString *)titile content:(NSString *)content btnTitle:(NSString *)btnTitle rightAction:(void (^)(void))rightAction {
    LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
        label.text = titile;
        label.font = kGlobelMediumFont(16);
        label.textColor = kTitleColor222;
    })
    .LeeAddContent(^(UILabel * _Nonnull label) {
        label.text = content;
        label.font = kGlobelRegularFont(14);
        label.textColor = kTitleColor666;
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 60, 20, 60);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kThemeColor;
        action.title = btnTitle;
//        action.backgroundColor = kThemeColor;
        action.backgroundImage = [UIImage  backGradualImageBySize:CGSizeMake(300, 40)];

        action.titleColor = kWhiteColor;
        action.font = kGlobelMediumFont(14);
        action.clickBlock = ^{
            if (rightAction) {
                rightAction();
            }
        };
    })
    .LeeQueue(true)
    .LeePriority(100)
    .LeeShow();
}


+ (void)qyFunc_showTitle:(NSString *)titile content:(NSString *)content leftTitle:(NSString *)leftTitlt rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction {
    
    [self qyFunc_showTitle:titile content:content leftTitle:leftTitlt leftAction:^{
        
    } rightRititle:rightRititle rightAction:rightAction];
}

+ (void)qyFunc_showTitle:(NSString *)titile content:(NSString *)content leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction {
    
    [self qyFunc_showTitle:titile content:content attrContent:nil leftTitle:leftTitl leftAction:leftAction rightRititle:rightRititle rightAction:rightAction];
}

+ (void)qyFunc_showSalerTitle:(NSString *)titile content:(NSString *)content leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction {
    
    LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
        label.text = titile;
        label.font = kGlobelMediumFont(16);
        label.textColor = kWhiteColor;
    })
    .LeeAddContent(^(UILabel * _Nonnull label) {
        
        label.text = content;
        label.font = kGlobelRegularFont(14);
        label.textColor = kColor(0xB48670);
        
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 20, 20, 10);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kColor(0xFFCD9D);
        action.title = leftTitl;
        action.titleColor = kWhiteColor;
        action.backgroundHighlightColor = kColor(0x513323);
        action.font = kGlobelMediumFont(14);
        action.borderPosition = LEEActionBorderPositionTop | LEEActionBorderPositionBottom | LEEActionBorderPositionLeft | LEEActionBorderPositionRight;
        action.backgroundColor = kColor(0x513323);
        action.clickBlock = ^{
            if (leftAction) {
                leftAction();
            }
        };
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 10, 20, 20);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kColor(0xFFCD9D);
        action.title = rightRititle;
        action.titleColor = kWhiteColor;
        action.backgroundHighlightColor = kColor(0x513323);
        action.font = kGlobelMediumFont(14);
        action.borderPosition = LEEActionBorderPositionTop | LEEActionBorderPositionBottom | LEEActionBorderPositionLeft | LEEActionBorderPositionRight;
        action.backgroundColor = kColor(0x513323);
        action.clickBlock = ^{
            if (rightAction) {
                rightAction();
            }
        };
    })
    .LeeQueue(true)
    .LeeHeaderColor(kColor(0x513323))
    .LeePriority(100)
    .LeeShow();
}
+ (void)qyFunc_showSalerContent:(NSString *)content leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction{
    
    LEEAlert.alert.config.LeeAddContent(^(UILabel * _Nonnull label) {
        label.text = content;
        label.font = kGlobelRegularFont(14);
        label.textColor = kWhiteColor;
        
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
            action.insets = UIEdgeInsetsMake(20, 20, 20, 10);
            action.height = 40;
            action.cornerRadius = 20;
            action.borderColor = kColor(0xFFCD9D);
            action.title = leftTitl;
            action.titleColor = kWhiteColor;
            action.backgroundHighlightColor = kColor(0x513323);
            action.font = kGlobelMediumFont(14);
            action.borderPosition = LEEActionBorderPositionTop | LEEActionBorderPositionBottom | LEEActionBorderPositionLeft | LEEActionBorderPositionRight;
            action.backgroundColor = kColor(0x513323);
            action.clickBlock = ^{
                if (leftAction) {
                    leftAction();
                }
            };
        })
    .LeeQueue(true)
    .LeeHeaderColor(kColor(0x513323))
    .LeePriority(100)
    .LeeShow();
}



+ (void)qyFunc_showTitle:(NSString *)titile content:(NSString *)content attrContent:(NSAttributedString *)attrContent leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction {
    
    LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
        label.text = titile;
        label.font = kGlobelMediumFont(16);
        label.textColor = kTitleColor222;
    })
    .LeeAddContent(^(UILabel * _Nonnull label) {
        if(attrContent != nil){
            label.attributedText = attrContent;
        }else{
            label.text = content;
            label.font = kGlobelRegularFont(14);
            label.textColor = kTitleColor666;
        }
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 20, 20, 10);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kLineColor;
        action.title = leftTitl;
        action.font = kGlobelMediumFont(14);
        action.titleColor = kTitleColor666;
        action.backgroundColor = kLineColor;
        action.clickBlock = ^{
            if (leftAction) {
                leftAction();
            }
        };
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 10, 20, 20);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kThemeColor;
        action.title = rightRititle;
//        action.backgroundColor = kThemeColor;
        action.backgroundImage = [UIImage  backGradualImageBySize:CGSizeMake(120, 40)];
        action.titleColor = kWhiteColor;
        action.font = kGlobelMediumFont(14);
        action.clickBlock = ^{
            if (rightAction) {
                rightAction();
            }
        };
    })
//    .LeeClickBackgroundClose(false)
    .LeeQueue(true)
    .LeePriority(100)
    .LeeShow();
    
}


+ (void)qyFunc_showTextTitle:(NSString *)titile content:(NSString *)content rightRititle:(NSString *)rightRititle rightAction:(void (^)(NSString *))rightAction {
    UIView *view = [UIView new];
    view.size = CGSizeMake(kScaleWidth(290), kScaleWidth(110 + 40));
    
    UILabel *titleLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    titleLab.text = titile;
    [view addSubview:titleLab];
    

    __block YYTextView *tex  = [YYTextView new];
    tex.font = kGlobelRegularFont(14);
    tex.textColor = kTitleColor666;
    tex.placeholderText = content.isNotBlank?content:@"请填写";
    tex.contentInset = UIEdgeInsetsMake(5, 7, 7, 7);
    [view addSubview:tex];
    tex.backgroundColor = kLineColor;
    tex.layer.cornerRadius = 10;
    
    UIImageView *rightImg = [UIImageView qyFunc_markImageByName:@"room_mw_wg_icon"];
    [view addSubview:rightImg];
    
    rightImg.whc_BottomSpaceToView(0, tex).whc_RightSpace(kScaleWidth(23));
    
    
    titleLab.whc_CenterX(0).whc_TopSpace(0).whc_Height(kScaleWidth(48));
    [tex whc_AutoSize:15 top:kScaleWidth(45) right:15 bottom:0];
    LEEAlert.alert.config
    .LeeHeaderInsets(UIEdgeInsetsZero)
    .LeeItemInsets(UIEdgeInsetsZero)
    .LeeAddCustomView(^(LEECustomView * _Nonnull custom) {
        custom.view = view;
    })
    .LeeMaxWidth(kScaleWidth(295))
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, kScaleWidth(40), 20, 10);
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kLineColor;
        action.title = @"取消";
        action.font = kGlobelMediumFont(14);
        action.titleColor = kTitleColor666;
        action.backgroundColor = kLineColor;
    })
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, 10, 20, kScaleWidth(40));
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kThemeColor;
        action.title = rightRititle;
        action.backgroundImage = [UIImage backGradualImageBySize:CGSizeMake(120, 40)];
        action.titleColor = kWhiteColor;
        action.font = kGlobelMediumFont(14);
        action.clickBlock = ^{
            if (rightAction) {
                rightAction(tex.text);
            }
        };
    })
    .LeeQueue(true)
    .LeePriority(100)
    .LeeShow();
    
}


+ (void)qyFunc_showSheet:(NSArray *)titileArray blockArray:(NSArray *)blockArray{
    [self qyFunc_showSheet:titileArray blockArray:blockArray andTitle:@""];


}

+ (void)qyFunc_showSheet:(NSArray *)titileArray blockArray:(NSArray *)blockArray andTitle:(NSString *)title{
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(50 *titileArray.count )+24)];
    CGFloat y = 12;
    CGFloat h = kScaleWidth(50);
    
    if (title.isNotBlank) {
        view.height += kScaleWidth(48);
        UILabel *title2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(16)];
        title2.textAlignment = NSTextAlignmentCenter;
        title2.text = title;
        [view addSubview:title2];
        title2.whc_Height(kScaleWidth(54)).whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0);
        [title2 whc_AddBottomLine:1 lineColor:kLineColor];
        y = kScaleWidth(54);
    }
    
    for (int i = 0; i<titileArray.count; i++) {
        UIButton *but = [UIButton newBtnByPram:kTitleColor222 font:kGlobelRegularFont(16) title:titileArray[i]];
        [view addSubview:but];
        but.whc_TopSpace(y).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(h);
        [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [LEEAlert closeWithCompletionBlock:blockArray[i]];
        }];
        y += h;
    }
    LEEAlert.actionsheet.config
    .LeeHeaderColor([UIColor clearColor])
    .LeeCustomView(view)
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(0, kScaleWidth(68), 6, kScaleWidth(68));
        action.height = 40;
        action.cornerRadius = 20;
        action.title = @"取消";
        action.font = kGlobelMediumFont(14);
        action.titleColor = kWhiteColor;
        action.backgroundImage = [UIImage backGradualImageBySize:CGSizeMake(300, 40)];
    })
    .LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0))
    .LeeHeaderColor([UIColor clearColor])
    .LeeActionSheetBottomMargin(0.0f)
    .LeeActionSheetBackgroundColor([UIColor whiteColor])
    .LeeCornerRadii(CornerRadiiMake(18, 18, 0, 0))
    .LeeMaxWidth(kWidth)
    .LeeQueue(true)
    .LeePriority(100)
    .LeeShow();

}

+ (void)qyFunc_showSheetCustomView:(UIView *)view{
    [self qyFunc_showSheetCustomView:view isClickClose:true];
}

+ (void)qyFunc_showSheetCustomView:(UIView *)view isClickClose:(BOOL)isClickClose{
    LEEAlert.actionsheet.config
    .LeeHeaderColor([UIColor clearColor])
    .LeeCustomView(view)
    .LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0))
    .LeeHeaderColor([UIColor clearColor])
    .LeeActionSheetBottomMargin(0.0f)
    .LeeActionSheetBackgroundColor([UIColor whiteColor])
    .LeeCornerRadii(CornerRadiiMake(18, 18, 0, 0))
    .LeeAvoidKeyboard(false)
    .LeeIsScrollEnabled(view.size.height > kHeight - kNavigationBarHeight)
    .LeeMaxWidth(kWidth)
    .LeeQueue(true)
    .LeePriority(100)
    .LeeClickBackgroundClose(isClickClose)
    .LeeShow();
}

+ (void)qyFunc_showSheetCustomView:(UIView *)view black:(BOOL)black{
    [self qyFunc_showSheetCustomView:view isClickClose:true black:black];
}

+ (void)qyFunc_showSheetCustomView:(UIView *)view isClickClose:(BOOL)isClickClose black:(BOOL)black{
    LEEAlert.actionsheet.config
    .LeeHeaderColor([UIColor clearColor])
    .LeeCustomView(view)
    .LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0))
    .LeeHeaderColor([UIColor clearColor])
    .LeeActionSheetBottomMargin(0.0f)
    .LeeActionSheetBackgroundColor([UIColor whiteColor])
    .LeeCornerRadii(CornerRadiiMake(18, 18, 0, 0))
    .LeeAvoidKeyboard(false)
    .LeeIsScrollEnabled(view.size.height > kHeight - kNavigationBarHeight)
    .LeeMaxWidth(kWidth)
    .LeeQueue(true)
    .LeePriority(100)
    .LeeClickBackgroundClose(isClickClose)
    .LeeShow();
}


+ (void)qyFunc_showAlertCenterCustomView:(UIView *)view isClickClose:(BOOL)isClickClose{
    view.layer.cornerRadius = 18;
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .LeeHeaderColor([UIColor clearColor])
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = view;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeMaxWidth(view.width)
    .LeeClickBackgroundClose(isClickClose)
    .LeeQueue(true)
    .LeePriority(110)
    .LeeShow();
}

+ (void)qyFunc_closeLee{
    [LEEAlert closeWithCompletionBlock:^{
    }];
}

+ (void)qyFunc_showAlertTipsView:(NSString *)str{
    UIView *view1 = [UIView new];
    view1.backgroundColor = kWhiteColor;
    UIImageView *Img1 = [UIImageView qyFunc_markImageByName:kHMD("live_main_list_null")];

    [view1 addSubview:Img1];
    Img1.whc_Size(kScaleWidth(120), kScaleWidth(94)).whc_CenterX(0).whc_TopSpace(kScaleWidth(35));
    UILabel *lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab.numberOfLines = 0;
    lab.textAlignment = NSTextAlignmentCenter;
    
    [view1 addSubview:lab];
    lab.whc_LeftSpace(kScaleWidth(20)).whc_RightSpace(kScaleWidth(20)).whc_TopSpaceToView(15, Img1).whc_HeightAuto();
    lab.text = str;
    CGSize hei = [str qyFunc_sizeWithFont:kGlobelRegularFont(14) maxW:kScaleWidth(200)];
    view1.size = CGSizeMake(kScaleWidth(240), kScaleWidth(180)+hei.height);
    [self qyFunc_showAlertCenterCustomView:view1 isClickClose:true];
}




+(UIViewController *)getCurrentUIVC
{
    UIViewController  *superVC = [self getCurrentVC];
    if ([superVC isKindOfClass:[UITabBarController class]]) {
        UIViewController  *tabSelectVC = ((UITabBarController*)superVC).selectedViewController;
        if ([tabSelectVC isKindOfClass:[UINavigationController class]]) {
            return ((UINavigationController*)tabSelectVC).viewControllers.lastObject;
        }
        return tabSelectVC;
    } else
        if ([superVC isKindOfClass:[UINavigationController class]])
            return ((UINavigationController*)superVC).viewControllers.lastObject;
    
    return superVC;
}

+(UIViewController *)getCurrentVC{
    
    UIViewController *result = nil;
    UIWindow * window = [[UIApplication sharedApplication] keyWindow];
    if (window.windowLevel != UIWindowLevelNormal) {
        NSArray *windows = [[UIApplication sharedApplication] windows];
        for(UIWindow * tmpWin in windows) {
            if (tmpWin.windowLevel == UIWindowLevelNormal) {
                window = tmpWin;
                break;
            }
        }
    }
    
    UIView *frontView = [[window subviews] objectAtIndex:0];
    id nextResponder = [frontView nextResponder];
    if ([nextResponder isKindOfClass:[UIViewController class]]) {
        result = nextResponder;
    } else {
        result = window.rootViewController;
    }
    return result;
    
}

+ (UIButton *)qyFunc_createCustomButton:(NSString *)title font:(UIFont *)font color:(UIColor *)textColor{
    UIButton *but = [UIButton new];
    [but setTitleColor:textColor forState:UIControlStateNormal];
    [but.titleLabel setFont:font];
    [but setTitle:title forState:UIControlStateNormal];
    return but;
}

+ (NSString *)ChangeTime:(NSString *)sweet_callDuration {
    
    int hour = sweet_callDuration.integerValue / 3600;
    int m = (sweet_callDuration.integerValue - hour * 3600) / 60;
    int s = sweet_callDuration.integerValue - hour * 3600 - m * 60;
    
    if (hour > 0) {
        return [NSString stringWithFormat:
                @"%.2i:%.2i:%.2i", hour, m, s];
        
    } else if(m > 0) {
        return [NSString stringWithFormat:
                @"%.2i:%.2i", m, s];
        
    } else {
        return [NSString stringWithFormat:
                @"00:%.2i", s];
        
    }
    
}


+ (YZEAppTargetType)returnTargetType:(NSString *)type{
    if ([type isEqualToString:kHMD("recharge")]) {
        
        return YZEAppTargetRecharge;
    } else if ([type isEqualToString:kHMD("withdraw")] || [type isEqualToString:kHMD("withdraw_fail")]) {
        
        return YZEAppTargetWithdrawRecord;
    } else if ([type isEqualToString:kHMD("report")]) {
        
        return  YZEAppTargetReport;
    } else if ([type isEqualToString:kHMD("general")] || [type isEqualToString:kHMD("externally")]) {
        
        return YZEAppTargetWeb;
    }  else if ([type isEqualToString:kHMD("image_check")]) {
        
        return YZEAppTargetImageCheck;
    }  else if ([type isEqualToString:kHMD("avatar_check")]) {
        
        return YZEAppTargetAvatarCheck;
    }  else if ([type isEqualToString:kHMD("user_number")]) {
        
        return YZEAppTargetUserNumber;
    }  else if ([type isEqualToString:kHMD("room_number")]) {
        
        return YZEAppTargetRoomNumber;
    }  else if ([type isEqualToString:kHMD("organization_invite")]||[type isEqualToString:kHMD("profile")]) {
        
        return YZEAppTargetOrganizationInvite;
    } else if ([type isEqualToString:kHMD("love_wall")]) {
        
        return YZEAppTargetLove_wall;
    }  else if ([type isEqualToString:kHMD("music_game")]) {
        
        return YZEAppTargetMusic_Game;
    }else if ([type isEqualToString:kHMD("certification_anchor")]||[type isEqualToString:@"certification"]){
        
        return YZEAppTargetCertification;
    }else if ([type isEqualToString:kHMD("room")]){

        
        return YZEAppTargetRoom;
    }else if ([type isEqualToString:kHMD("rand_room")]){
        
        return YZEAppTargetRandRoom;
    }else if ([type isEqualToString:kHMD("inviteFriend")]){
        
        return YZEAppTargetInviteFriend;
    }else if ([type isEqualToString:kHMD("todaySignIn")]){
        
        return YZEAppTargetTodaySignIn;
    }else if ([type isEqualToString:kHMD("send_posts")]){
        
        return YZEAppTargetSendPosts;
    }else if ([type isEqualToString:kHMD("user_dress")] || [type isEqualToString:kHMD("mydress")]){

        
        return YZEAppTargetUserDress;
    }else if ([type isEqualToString:kHMD("dynamic_Square")]){
        
        return YZEAppTargetDynamicSquare;
    }else if ([type isEqualToString:kHMD("technician")]){
        return YZEAppTargetTechnician;
    }else if ([type isEqualToString:kstrForMat(kHMD("technician"), kHMD("_say_hi"))]){

        return YZEAppTargetTechnicianSayHi;
    }else if ([type isEqualToString:kHMD("apply_for_join_organization")]){
        
        return YZEAppTargetGuildMgr;
    }
    return -10;
}

+ (void)cofigSkillVCModel:(XZSkillDetailModel *)model {
    
//    if ([QYCLA_UserDefaults qyFunc_getUserModel].skill_intro_url.isNotBlank) {
//        QYCLA_WebBaseController *vc = [[QYCLA_WebBaseController alloc] init];
//        vc.qyParm_isBack = true;
//        vc.qyParm_backUrl = ^{
//
//            NSString *url = [QYCLA_UserDefaults qyFunc_getUserModel].technician_answer[kHMD("question_url")];
//
//            if (url.isNotBlank) {
//                QYCLA_WebBaseController *vc = [[QYCLA_WebBaseController alloc] init];
//                vc.qyParm_isBack = true;
//                vc.url = url;
//                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
//                vc.qyParm_backUrl = ^{
//                    if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"N"] || [[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"R"]) {
//
//
//
//                        QYCLA_NewCerVC *vc = [[QYCLA_NewCerVC alloc] init];
//
//                        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
//
//                        return;
//                    }
//
//
//                    if ([[QYCLA_UserDefaults qyFunc_getUserModel].is_perfect_data isEqualToString:@"Y"]) {
//
//
//                        QYCLA_PerfectVC *vc = [QYCLA_PerfectVC new];
//                        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
//                        return;
//                    }
//
//                };
//                return;
//            }
//
//            if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"N"] || [[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"R"]) {
//
//
//
//                QYCLA_NewCerVC *vc = [[QYCLA_NewCerVC alloc] init];
//
//                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
//                return;
//            }
//
//            if ([[QYCLA_UserDefaults qyFunc_getUserModel].is_perfect_data isEqualToString:@"Y"]) {
//
//
//                QYCLA_PerfectVC *vc = [QYCLA_PerfectVC new];
//                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
//                return;
//            }
//
//
//
//            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController popViewControllerAnimated:false];
//            QYCLA_XZSkillCerMainVC *vc = [QYCLA_XZSkillCerMainVC new];
//
//            if (model) {
//                vc.qyParm_skillModel = model;
//            }
//
//            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
//        };
//        vc.url = [QYCLA_UserDefaults qyFunc_getUserModel].skill_intro_url;
//        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
//        });
//    } else
        
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"N"] || [[QYCLA_UserDefaults qyFunc_getUserModel].user_certification_flg isEqualToString:@"R"]) {

        QYCLA_NewCerVC *vc = [[QYCLA_NewCerVC alloc] init];
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
    } else if ([model.certification_flg isEqualToString:@"C"] || (![[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"Y"] && [[QYCLA_UserDefaults qyFunc_getUserModel].technician_check_flg isEqualToString:@"Y"])) {


        QYCLA_NewSkillReqVC *vc = [QYCLA_NewSkillReqVC new];
        if (model) {
            vc.qyParm_skillModel = model;
        }
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
        
    } else if ([[QYCLA_UserDefaults qyFunc_getUserModel].is_perfect_data isEqualToString:@"Y"]) {


        
        QYCLA_PerfectVC *vc = [QYCLA_PerfectVC new];
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
        
    } else if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"N"]) {

        QYCLA_AllSkillVC *vc = [QYCLA_AllSkillVC new];
        vc.qyParm_isCer = @"certification";
        vc.qyParm_isFullScreen = true;
        vc.titleName =  @"技能管理";
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
    }

}


+ (void)qyFunc_pushUserHomePage:(NSString *)user_id{
    if (!user_id.isNotBlank || [user_id isEqualToString:@"0"] || [user_id isEqualToString:kHMD("-999")]) {

        return;
    }
    QYCLA_HomePageBaseController *persionVC = [[QYCLA_HomePageBaseController alloc] init];
    persionVC.user_id = user_id;
    [[self qyFunc_findCurrentViewControllor].navigationController pushViewController:persionVC animated:YES];

}

+ (void)qyFunc_pushWebVC:(NSString *)url{
    if (!url.isNotBlank) {
        return;;
    }
    QYCLA_WebBaseController *vc = [[QYCLA_WebBaseController alloc] init];
    vc.url = url;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
}


+ (QYCLA_MessagePrivateChatDetailController *)qyFunc_pushPrivateChat:(NSString *)user_id{
    QYCLA_MessagePrivateChatDetailController *qyParm_chat = [[QYCLA_MessagePrivateChatDetailController alloc] init];
    qyParm_chat.user_id = user_id;
//    qyParm_chat.user_nickname = userModel.user_nickname;
//    qyParm_chat.user_avatar = userModel.user_avatar;

    [[self qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_chat animated:YES];
    return qyParm_chat;
}


+ (void)qyFunc_startTabAnimated:(UITableView *)tableView cell:(Class)calss cellHeight:(CGFloat)height adjustBlock:(void (^)(TABTableAnimated *ani))adjustBlock{
    tableView.tabAnimated = [TABTableAnimated animatedWithCellClass:calss cellHeight:height];
    tableView.tabAnimated.superAnimationType = TABViewSuperAnimationTypeShimmer;
    if (adjustBlock) {
        adjustBlock(tableView.tabAnimated);
    }
    [tableView tab_startAnimation];
}



+ (NSAttributedString *)qyFunc_backPrivacyUrlAttr {
    return [self qyFunc_backPrivacyUrlAttr2:@"我已阅读并同意" :kGlobelRegularFont(11)];
}

+ (NSAttributedString *)qyFunc_backPrivacyUrlAttr2:(NSString *)firstStr :(UIFont *)strFont {
    NSMutableAttributedString *registAttri = [[NSMutableAttributedString alloc] init];
    
    UIColor *titleColor = kColor(0xA7A6AD);
    
    NSMutableAttributedString *one = [[NSMutableAttributedString alloc] initWithString:firstStr];
    one.yy_font = strFont;
    one.yy_color = titleColor;
    
    MJWeakSelf
    NSMutableAttributedString *rule = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat: @"《用户协议》"]];
    rule.yy_font = strFont;
    rule.yy_color = titleColor;
    [rule yy_setTextHighlightRange:[rule.string rangeOfString:rule.string] color:kThemeColor backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        [LEEAlert closeWithCompletionBlock:^{
            QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
            qyParm_web.url = [qyParm_MCORegistPtotocol qyFunc_returnWebUrl];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_web animated:YES];
        }];
    }];
    
    NSMutableAttributedString *and = [[NSMutableAttributedString alloc] initWithString:@"和"];
    and.yy_font = strFont;
    and.yy_color = titleColor;
    
    NSMutableAttributedString *protocol = [[NSMutableAttributedString alloc] initWithString:@"《隐私政策》"];
    protocol.yy_font = strFont;
    protocol.yy_color = titleColor;
    [protocol yy_setTextHighlightRange:[protocol.string rangeOfString:protocol.string] color:kThemeColor backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        [LEEAlert closeWithCompletionBlock:^{
            QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
            qyParm_web.url = [qyParm_MCOPrivacyPtotocol qyFunc_returnWebUrl];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_web animated:YES];
        }];
    }];
    [registAttri appendAttributedString:one];
    [registAttri appendAttributedString:rule];
    [registAttri appendAttributedString:and];
    [registAttri appendAttributedString:protocol];
    registAttri.yy_lineSpacing = 6;
    return registAttri;
}

+ (CABasicAnimation *)qyFunc_backRoteAnimationByDuration:(NSInteger)duc{
    CABasicAnimation *rotateAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation")];

    rotateAnimation.fromValue = [NSNumber numberWithFloat:0.0];
    rotateAnimation.toValue = [NSNumber numberWithFloat:M_PI * 2];
    rotateAnimation.duration = duc;
    rotateAnimation.removedOnCompletion = NO;
    rotateAnimation.fillMode = kCAFillModeForwards;
    rotateAnimation.repeatCount = MAXFLOAT;
    return rotateAnimation;
}

+ (CABasicAnimation *)qyFunc_backRoteAnimation{
    return [self qyFunc_backRoteAnimationByDuration:3];
}



+ (void)showCustomView:(UIView *)newView{
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    [vc.view addSubview:newView];
}


+(CGFloat)qyFunc_getStatusBarHeight{
    
    CGFloat statusBarHeight = 0;
    if (@available(iOS 13.0, *)) {
       UIStatusBarManager *statusBarManager = [UIApplication sharedApplication].windows.firstObject.windowScene.statusBarManager;
       statusBarHeight = statusBarManager.statusBarFrame.size.height;
    }
    else {
       statusBarHeight = [UIApplication sharedApplication].statusBarFrame.size.height;
        
    }
    return statusBarHeight;
}

@end
