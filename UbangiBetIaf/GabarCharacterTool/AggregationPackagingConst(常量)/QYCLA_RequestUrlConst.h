
#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

#define YZEApiUrl (NSString *)[[NSUserDefaults standardUserDefaults] objectForKey:@"YZEApiUrl"]
#define YZEWebApiUrl (NSString *)[[NSUserDefaults standardUserDefaults] objectForKey:@"YZEWebApiUrl"]
#define YZEShowUrl (NSString *)[[NSUserDefaults standardUserDefaults] objectForKey:@"YZEShowUrl"]
#define YZEStaticUrl (NSString *)[[NSUserDefaults standardUserDefaults] objectForKey:@"YZEStaticUrl"]

#define KFUploadURL (NSString *)[[NSUserDefaults standardUserDefaults] objectForKey:@"KFUploadURL"]
#define YZEJPushEnvironment (NSString *)[[NSUserDefaults standardUserDefaults] objectForKey:@"YZEJPushEnvironment"]
#define AgoraKey (NSString *)[[NSUserDefaults standardUserDefaults] objectForKey:@"AgoraKey"]
#define sdkAppid [[NSUserDefaults standardUserDefaults] objectForKey:@"sdkAppid"]




UIKIT_EXTERN NSString * const qyParm_MCOBadNetTips;

UIKIT_EXTERN NSString * const qyParm_MCOAESDecryptFailure;

UIKIT_EXTERN NSInteger const qyParm_MCOListMaxcount;




