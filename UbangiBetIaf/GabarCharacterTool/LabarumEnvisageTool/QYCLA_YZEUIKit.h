
#define TUIKit_DB_Path [NSHomeDirectory() stringByAppendingString:@"/Documents/com_tencent_imsdk_data/"]
#define TUIKit_Image_Path [NSHomeDirectory() stringByAppendingString:@"/Library/Caches/image/"]
#define TUIKit_Video_Path [NSHomeDirectory() stringByAppendingString:@"/Library/Caches/video/"]
#define TUIKit_Voice_Path [NSHomeDirectory() stringByAppendingString:@"/Library/Caches/voice/"]
#define TUIKit_File_Path [NSHomeDirectory() stringByAppendingString:@"/Library/Caches/file/"]

typedef void (^TFail)(int code, NSString * msg);
typedef void (^TSucc)(void);

typedef NS_ENUM(NSUInteger, TUserStatus) {
    TUser_Status_ForceOffline,
    TUser_Status_ReConnFailed,
    TUser_Status_SigExpired,
};

typedef NS_ENUM(NSUInteger, TNetStatus) {
    TNet_Status_Succ,
    TNet_Status_Connecting,
    TNet_Status_ConnFailed,
    TNet_Status_Disconnect,
};

#import <Foundation/Foundation.h>
#import "QYCLA_YZEUIKitConfig.h"
#import <ImSDK/ImSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZEUIKit : NSObject

+ (instancetype)sharedInstance;

@property (nonatomic, assign) TNetStatus qyParm_netStatus;
@property (nonatomic, assign) NSInteger qyParm_imNetReconnectCount;

- (void)qyParm_initTIM;

- (void)initKit:(NSInteger)sdkAppId accountType:(NSString *)accountType withConfig:(QYCLA_YZEUIKitConfig *)config;
- (void)qyParm_loginWithsucc:(TSucc)succ fail:(TFail)fail;
- (void)qyParm_logoutKit:(TSucc)succ fail:(TFail)fail;

- (void)qyParm_loginIm:(TSucc)succ;


- (void)qyParm_loginGroupWithSucc:(TSucc)succ fail:(TFail)fail;
- (void)qyParm_logouGroupWithSucc:(TSucc)succ fail:(TFail)fail;

- (void)qyParm_logouGroupByGroupID:(NSString *)groupID WithSucc:(TSucc)succ fail:(TFail)fail ;
- (void)qyParm_loginGroupByGroupID:(NSString *)groupID WithSucc:(TSucc)succ fail:(TFail)fail ;

- (QYCLA_YZEUIKitConfig *)getConfig;

- (void)qyParm_parseTimMesag:(TIMMessage *)mesg qySucHandler:(void (^)(NSDictionary *dic))qySucHandler;

- (void)qyParm_sendCustomImWithData:(NSMutableDictionary *)data groupId:(NSString *)groupId;
- (void)qyParm_sendCustomImWithData:(NSMutableDictionary *)data groupId:(NSString *)groupId qySucHandler:(void (^)(void))qySucHandler failHandler:(void (^) (int code, NSString *msg))failHandler;


- (void)qyParm_sendCustomImWithData:(NSMutableDictionary *)data userId:(NSString *)userId qySucHandler:(void (^)(void))qySucHandler failHandler:(void (^) (int code, NSString *msg))failHandler;

- (void)sendLocalIMData:(NSMutableDictionary *)data groupId:(NSString *)groupId;
@end

NS_ASSUME_NONNULL_END
