
#import <Foundation/Foundation.h>
#import <ShareSDKExtension/ShareSDK+Extension.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZQuickLoginTool : NSObject

+ (instancetype)sharedInstance;
- (void)qyFunc_registerQuickLogin:(void(^)(BOOL success))response;


- (void)showQuickLoginViewByVC:(UIViewController *)vc loginBlock:(void(^)(NSString * token,NSString * accessToken))block qyParm_failBlock:(void(^)(void))qyParm_failBlock isLogin:(BOOL)isLogin;

- (void)showQuickLoginViewByVC2:(UIViewController *)vc loginBlock:(void(^)(NSString * token,NSString * accessToken))block qyParm_failBlock:(void(^)(void))qyParm_failBlock isLogin:(BOOL)isLogin;


- (void)qyFunc_closeQuickView;

+ (NSArray *)GetAvailableLogin;

- (void)pushLoginSelect:(NSArray *)array;
@end

@interface kLoginModel : NSObject

@property (nonatomic, copy) NSString *imageName;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, assign) SSDKPlatformType qyParm_platform;

+ (instancetype)qyFunc_loginModelWithImageName:(NSString *)imageName title:(NSString *)title qyParm_platform:(SSDKPlatformType)qyParm_platform;

@end

NS_ASSUME_NONNULL_END
