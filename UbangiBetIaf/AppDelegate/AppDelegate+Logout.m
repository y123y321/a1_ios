
#import "AppDelegate+Logout.h"
#import "AppDelegate+Root.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_LoginController.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomTool.h"
#import "LEEAlert.h"
#import "A1APIRequestTransport.h"
@implementation AppDelegate (Logout)


-(void)quiteIM{
    [QYCLA_VoiceRoomTool qyFunc_closeSuspensionWithSuccessHandler:^{
        
    } needRequest:NO];
    
    
    [[QYCLA_YZEUIKit sharedInstance] qyParm_logouGroupWithSucc:^{
        kLog(@"---im群组退出成功")
    } fail:^(int code, NSString *msg) {
        
    }];
    
    [[QYCLA_YZEUIKit sharedInstance] qyParm_logoutKit:^{
        
        kLog(@"---im退出成功")
        
    } fail:^(int code, NSString *msg) {
        kLog(@"---im退出失败%@", msg);
    }];
    
    [QYCLA_MGJRouter openURL:kHMD("appdelegate_all_end_heart")];
    
    //退出房间
    [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];

}


- (void)qyFunc_logoutWithTips:(NSString *)qyParm_tips {
    
    
    
    [QYCLA_VoiceRoomTool qyFunc_closeSuspensionWithSuccessHandler:^{
        
    } needRequest:NO];
    
    
    [[QYCLA_YZEUIKit sharedInstance] qyParm_logouGroupWithSucc:^{
        kLog(@"---im群组退出成功")
    } fail:^(int code, NSString *msg) {
        
    }];
    
    [[QYCLA_YZEUIKit sharedInstance] qyParm_logoutKit:^{
        
        kLog(@"---im退出成功")
        
    } fail:^(int code, NSString *msg) {
        kLog(@"---im退出失败%@", msg);
    }];
    
    //如果在房间退出房间
    [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];
    
    [QYCLA_UserDefaults qyFunc_deleteUserModel];
    [[A1APIRequestTransport sharedInstance] cancelRequests];
    
    [UIApplication sharedApplication].applicationIconBadgeNumber = 0;
    
    
    
    [self qyFunc_autoSelectRootWithLoginTips:qyParm_tips animated:YES];
    
    UIViewController * vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    if (qyParm_tips.isNotBlank && ![vc isKindOfClass:[QYCLA_LoginController class]]) {
        LEEAlert.alert.config.LeeTitle(@"警告")
        .LeeAddContent(^(UILabel * _Nonnull label) {
            label.text = qyParm_tips;
            label.font = kGlobelRegularFont(12);
            label.textColor = kTitleColor666;
        })
        .LeeAddAction(^(LEEAction * _Nonnull action) {
            action.title = @"知道了~";
            action.titleColor = kThemeColor;
            action.font = kGlobelRegularFont(14);
        })
        .LeeShow();
        
    }
    [QYCLA_MGJRouter openURL:kHMD("appdelegate_all_end_heart")];

}

@end
