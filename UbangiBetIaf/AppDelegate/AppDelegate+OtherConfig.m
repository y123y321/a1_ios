
#import "AppDelegate+OtherConfig.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import <Bugly/Bugly.h>
#import <ImSDK/ImSDK.h>
#import "QYCLA_CoinRechargeManger.h"

#import <UMCommon/UMCommon.h>
#import <UMAPM/UMCrashConfigure.h>

@implementation AppDelegate (OtherConfig)


- (void)qyFunc_initOtherConfig {
    
    
    
    
    NSSetUncaughtExceptionHandler(&uncaughtExceptionHandler);
    

    [QYCLA_CommonRequestManager qyFunc_getConfigInfoWithSuccessHandler:^{
        
    }];
    
    [self qyFunc_initBugly];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [[QYCLA_CoinRechargeManger shareSIAPManager] qyFunc_addTransactionObserver];
    });
}

void uncaughtExceptionHandler(NSException*exception){
    kLog(@"CRASH: %@", exception);
    kLog(@"Stack Trace: %@",[exception callStackSymbols]);
}

- (void)qyFunc_initBugly {
    [Bugly startWithAppId:@"291e6541fb"];
}


@end
