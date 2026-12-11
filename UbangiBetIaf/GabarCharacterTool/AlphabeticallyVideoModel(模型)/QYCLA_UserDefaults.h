

typedef NS_ENUM(NSInteger, YZEUserRoleType) {
    YZEUserRoleNormal = 1,
    YZEUserRoleAdmin,
    YZEUserRoleOwner,
    YZEUserRoleSuperAdmin
    
};

typedef NS_ENUM(NSInteger, YZEAppTargetType) {
    YZEAppTargetStartAd,

    YZEAppTargetRoom,
    
    YZEAppTargetWeb,
    
    YZEAppTargetRecharge,
    
    YZEAppTargetShare,
    
    YZEAppTargetDownload,
    
    YZEAppTargetWithdrawRecord,
    
    YZEAppTargetReport,
    
    YZEAppTargetImageCheck,
    
    YZEAppTargetAvatarCheck,
    
    YZEAppTargetUserNumber,
    
    YZEAppTargetRoomNumber,
    
    YZEAppTargetOrganizationInvite,
    
    YZEAppTargetLove_wall,
    YZEAppTargetMusic_Game,
    YZEAppTargetCertification,
    
    YZEAppTargetRandRoom,
    YZEAppTargetInviteFriend,
    YZEAppTargetTodaySignIn,
    YZEAppTargetSendPosts,
    YZEAppTargetUserDress,
    YZEAppTargetDynamicSquare,
    YZEAppTargetTechnician,
    YZEAppTargetTechnicianSayHi,
    
    YZEAppTargetMyDress,
    YZEAppTargetGuildMgr
};


#import <Foundation/Foundation.h>
#import "QYCLA_UserModel.h"
#import "QYCLA_ConfigModel.h"
#import "QYCLA_UserDetailModel.h"
#import "QYCLA_AddMusicModel.h"
#import "QYCLA_MyMusicModel.h"
#import "QYCLA_UnreadModel.h"
NS_ASSUME_NONNULL_BEGIN

#define KLocalUserDefault  [QYCLA_UserDefaults sharedInstance]

@interface QYCLA_UserDefaults : NSObject


+ (BOOL)qyFunc_needHomeGuidance;
+ (void)qyFunc_storeHomeGuidance:(BOOL)need;

+ (BOOL)qyFunc_needSingerGuidance;
+ (void)qyFunc_storeSingerGuidance:(BOOL)need;

+ (BOOL)qyFunc_needSingerGuidanceTwo;
+ (void)qyFunc_storeTwoSingerGuidance:(BOOL)need;

+ (NSInteger)qyFunc_getBuildVersion;
+ (void)qyFunc_storeBuildVersion:(NSInteger)buildVersion;

+ (BOOL)qyFunc_needCloseEffects;
+ (void)qyFunc_storeEffectsStatus:(BOOL)effects;


+ (BOOL)qyFunc_needCloseTitleEffects ;

+ (void)qyFunc_storeTitleEffectsStatus:(BOOL)effects;


+ (NSArray <QYCLA_AddMusicModel *>*)qyFunc_getMusicList;

+ (void)qyFunc_storeMusicList:(NSArray <QYCLA_AddMusicModel *>*)list;


+ (NSArray <QYCLA_AddMusicModel *>*)qyFunc_getAddedMusicList;

+ (void)qyFunc_storeAddedMusicList:(NSArray <QYCLA_AddMusicModel *>*)list;

+ (void)qyFunc_deleteAddedMusicList;






+ (QYCLA_MyMusicModel *)qyFunc_getMusicModel;

+ (void)qyFunc_storeMusicModel:(QYCLA_MyMusicModel *)musicModel;

+ (void)qyFunc_deleteMusicModel;


+ (QYCLA_UserModel *)qyFunc_getUserModel;

+ (void)qyFunc_storeUserModel:(QYCLA_UserModel *)qyParm_userModel;

+ (void)qyFunc_deleteUserModel;

+ (QYCLA_UserDetailModel *)qyFunc_getUserDetailModel;

+ (void)qyFunc_storeUserDetailModel:(QYCLA_UserDetailModel *)qyParm_userDetailModel;

+ (void)qyFunc_deleteUserDetailModel;

+ (QYCLA_ConfigModel *)qyFunc_getConfigModel;

+ (void)qyFunc_storeConfigModel:(QYCLA_ConfigModel *)qyParm_configModel;




+ (void)qyFunc_deleteConfigModel;


+ (NSString *)qyFunc_getTodayFirstOpenAppTime;

+ (void)qyFunc_storeTodayFirstOpenAppTime:(NSString *)time;




+ (BOOL)qyFunc_needPKGuidanceTwo;

+ (void)qyFunc_storePKGuidance:(BOOL)need;



+ (instancetype)sharedInstance ;

@property(nonatomic, strong) QYCLA_VipConfigModel *vipModel;

- (void)qyFunc_storeVipConfigModel:(QYCLA_VipConfigModel *)qyParm_configModel;


@end

NS_ASSUME_NONNULL_END
