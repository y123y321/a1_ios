
#import "AppDelegate+ShareSDK.h"
#import <ShareSDKExtension/ShareSDK+Extension.h>



@implementation AppDelegate (ShareSDK)

- (void)qyFunc_initShareSDK {
    
    [ShareSDK registPlatforms:^(SSDKRegister *platformsRegister) {
        
        NSString *linkd = [NSString stringWithFormat:@"https://www.yes8000.com/apple-app-site-association/"];
        [platformsRegister setupQQWithAppId:@"1112168020" appkey:@"06rPGq9s8y4pC6Ye" enableUniversalLink:true universalLink:linkd];
        [platformsRegister setupWeChatWithAppId:@"wx4ee32a6a1733b8a4" appSecret:@"558181e50311a966e54ded099db5e3fd" universalLink:@"https://www.yes8000.com/"];
    }];
}

@end
