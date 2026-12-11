
#import "QYCLA_UserDefaults.h"


static NSString * const qyParm_USER_MODEL_KEY = @"USER_MODEL_KEY";
static NSString * const qyParm_USER_DETAIL_MODEL_KEY = @"USER_DETAIL_MODEL_KEY";
static NSString * const qyParm_CONFIG_MODEL_KEY = @"CONFIG_MODEL_KEY";
static NSString * const qyParm_MUSIC_LIST_KEY = @"NEW_MUSIC_LIST_KEY";
static NSString * const qyParm_ADDED_MUSIC_LIST_KEY = @"ADDED_MUSIC_LIST_KEY";
static NSString * const qyParm_MUSIC_MODEL_KEY = @"MUSIC_MODEL_KEY";
static NSString * const qyParm_UNREAD_MODEL_KEY = @"UNREAD_MODEL_KEY";
static NSString * const NEED_CLOSE_EFFECTS_STATUS = @"NEED_CLOSE_EFFECTS_STATUS";
static NSString * const NEED_CLOSE_Title_EFFECTS_STATUS = @"NEED_CLOSE_Title_EFFECTS_STATUS";

static NSString * const qyParm_BUILD_VERSION = @"BUILD_VERSION";
static NSString * const qyParm_TODAY_FIRST_OPEN_TIME = @"TODAY_FIRST_OPEN_TIME";
static NSString * const qyParm_NEED_HOME_GUIDANCE = @"NEED_HOME_GUIDANCE";
static NSString * const qyParm_NEED_SINGER_GUIDANCE = @"NEED_SINGER_GUIDANCE";
static NSString * const qyParm_NEED_SINGER_GUIDANCE_TWO = @"NEED_SINGER_GUIDANCE_TWO";

static NSString * const qyParm_NEED_PK_GUIDANCE = @"NEED_PK_GUIDANCE";
@implementation QYCLA_UserDefaults

+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    static QYCLA_UserDefaults *instance = nil;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
    });
    return instance;
}

+ (id)allocWithZone:(struct _NSZone *)zone {
    return [self sharedInstance];
}



+ (BOOL)qyFunc_needHomeGuidance {
    BOOL status = [[NSUserDefaults standardUserDefaults]   boolForKey:qyParm_NEED_HOME_GUIDANCE];
    return status;
}
+ (void)qyFunc_storeHomeGuidance:(BOOL)need {
    [[NSUserDefaults standardUserDefaults] setBool:need forKey:qyParm_NEED_HOME_GUIDANCE];
}

+ (BOOL)qyFunc_needSingerGuidance {
    BOOL status = [[NSUserDefaults standardUserDefaults]   boolForKey:qyParm_NEED_SINGER_GUIDANCE];
    return status;
}

+ (void)qyFunc_storeSingerGuidance:(BOOL)need {
    [[NSUserDefaults standardUserDefaults] setBool:need forKey:qyParm_NEED_SINGER_GUIDANCE];
}

+ (BOOL)qyFunc_needSingerGuidanceTwo {
    BOOL status = [[NSUserDefaults standardUserDefaults]   boolForKey:qyParm_NEED_SINGER_GUIDANCE_TWO];
    return status;
}

+ (void)qyFunc_storeTwoSingerGuidance:(BOOL)need {
    [[NSUserDefaults standardUserDefaults] setBool:need forKey:qyParm_NEED_SINGER_GUIDANCE_TWO];
}


+ (BOOL)qyFunc_needPKGuidanceTwo {
    BOOL status = [[NSUserDefaults standardUserDefaults]   boolForKey:qyParm_NEED_PK_GUIDANCE];
    return status;
}

+ (void)qyFunc_storePKGuidance:(BOOL)need {
    [[NSUserDefaults standardUserDefaults] setBool:need forKey:qyParm_NEED_PK_GUIDANCE];
}


+ (NSInteger)qyFunc_getBuildVersion {
    
    NSInteger build = [[NSUserDefaults standardUserDefaults]   integerForKey:qyParm_BUILD_VERSION];
    return build;
}

+ (void)qyFunc_storeBuildVersion:(NSInteger)buildVersion {
    [[NSUserDefaults standardUserDefaults] setInteger:buildVersion forKey:qyParm_BUILD_VERSION];
}


+ (BOOL)qyFunc_needCloseEffects {
    BOOL qyParm_effetsStatus = [[NSUserDefaults standardUserDefaults]   boolForKey:NEED_CLOSE_EFFECTS_STATUS];
    return qyParm_effetsStatus;
}

+ (void)qyFunc_storeEffectsStatus:(BOOL)effects {
    [[NSUserDefaults standardUserDefaults] setBool:effects forKey:NEED_CLOSE_EFFECTS_STATUS];
}

+ (BOOL)qyFunc_needCloseTitleEffects {
    BOOL qyParm_effetsStatus = [[NSUserDefaults standardUserDefaults]   boolForKey:NEED_CLOSE_Title_EFFECTS_STATUS];
    return qyParm_effetsStatus;
}

+ (void)qyFunc_storeTitleEffectsStatus:(BOOL)effects {
    [[NSUserDefaults standardUserDefaults] setBool:effects forKey:NEED_CLOSE_Title_EFFECTS_STATUS];
}



+ (NSArray <QYCLA_AddMusicModel *>*)qyFunc_getMusicList {
    NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:kstrForMat(qyParm_MUSIC_LIST_KEY, [self qyFunc_getUserModel].user_id)];
    return [NSKeyedUnarchiver unarchiveObjectWithData:data];
}

+ (void)qyFunc_storeMusicList:(NSArray <QYCLA_AddMusicModel *>*)list {
    
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:list];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:kstrForMat(qyParm_MUSIC_LIST_KEY, [self qyFunc_getUserModel].user_id)];
    [[NSUserDefaults standardUserDefaults] synchronize];
}




+ (QYCLA_MyMusicModel *)qyFunc_getMusicModel {
    NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:qyParm_MUSIC_MODEL_KEY];
    return [NSKeyedUnarchiver unarchiveObjectWithData:data];
}

+ (void)qyFunc_storeMusicModel:(QYCLA_MyMusicModel *)musicModel {
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:musicModel];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:qyParm_MUSIC_MODEL_KEY];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

+ (void)qyFunc_deleteMusicModel {
     [[NSUserDefaults standardUserDefaults] removeObjectForKey:qyParm_MUSIC_MODEL_KEY];
}


+ (QYCLA_UserModel *)qyFunc_getUserModel {
    NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:qyParm_USER_MODEL_KEY];
    return [NSKeyedUnarchiver unarchiveObjectWithData:data];
}

+ (void)qyFunc_storeUserModel:(QYCLA_UserModel *)qyParm_userModel {
    QYCLA_UserModel *activeUser = [self qyFunc_getUserModel];
    if (!qyParm_userModel.key_id.length && [qyParm_userModel.user_id isEqualToString:activeUser.user_id]) {
        qyParm_userModel.key_id = activeUser.key_id;
    }

    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:qyParm_userModel];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:qyParm_USER_MODEL_KEY];
    [[NSUserDefaults standardUserDefaults] synchronize];
    
    YYCache *cache = [YYCache cacheWithName:kAppCache];
    if ([cache containsObjectForKey:kUserModelCache]) {
        NSMutableArray *cacheArray = (NSMutableArray *)[cache objectForKey:kUserModelCache];
        
        BOOL isContain = false;
        for (QYCLA_UserModel * model in cacheArray) {
            if ([model.user_id isEqualToString:qyParm_userModel.user_id]){
                isContain = true;
                [cacheArray replaceObjectAtIndex:[cacheArray indexOfObject:model] withObject:qyParm_userModel];
                break;
            }
        }
        
        if (!isContain){
            [cacheArray addObject:qyParm_userModel];
        }
        [cache removeObjectForKey:kUserModelCache];
        [cache setObject:cacheArray forKey:kUserModelCache];
    }else{
        NSMutableArray *cacheArray = [NSMutableArray array];
        [cacheArray addObject:qyParm_userModel];
        [cache setObject:cacheArray forKey:kUserModelCache];
    }
}

+ (void)qyFunc_deleteUserModel {
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:qyParm_USER_MODEL_KEY];
    YYCache *cache = [YYCache cacheWithName:kAppCache];
    if ([cache containsObjectForKey:kUserModelCache]) {
        NSMutableArray *cacheArray = (NSMutableArray *)[cache objectForKey:kUserModelCache];
        for (QYCLA_UserModel * model in cacheArray) {
            if ([model.user_id isEqualToString:[self qyFunc_getUserModel].user_id]){
                [cacheArray removeObject:model];
            }
        }
        [cache removeObjectForKey:kUserModelCache];
        [cache setObject:cacheArray forKey:kUserModelCache];
    }
}

+ (QYCLA_UserDetailModel *)qyFunc_getUserDetailModel {
    NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:qyParm_USER_DETAIL_MODEL_KEY];
    return [NSKeyedUnarchiver unarchiveObjectWithData:data];
}

+ (void)qyFunc_storeUserDetailModel:(QYCLA_UserDetailModel *)qyParm_userDetailModel {
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:qyParm_userDetailModel];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:qyParm_USER_DETAIL_MODEL_KEY];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

+ (void)qyFunc_deleteUserDetailModel {
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:qyParm_USER_DETAIL_MODEL_KEY];
}


+ (QYCLA_ConfigModel *)qyFunc_getConfigModel {
    NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:qyParm_CONFIG_MODEL_KEY];
    return [NSKeyedUnarchiver unarchiveObjectWithData:data];
}

+ (void)qyFunc_storeConfigModel:(QYCLA_ConfigModel *)qyParm_configModel {
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:qyParm_configModel];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:qyParm_CONFIG_MODEL_KEY];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

+ (void)qyFunc_deleteConfigModel {
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:qyParm_CONFIG_MODEL_KEY];
}


+ (NSString *)qyFunc_getTodayFirstOpenAppTime {
    NSString *string = [[NSUserDefaults standardUserDefaults] stringForKey:qyParm_TODAY_FIRST_OPEN_TIME];
    return string;
}

+ (void)qyFunc_storeTodayFirstOpenAppTime:(NSString *)time  {
    
    [[NSUserDefaults standardUserDefaults] setObject:time forKey:qyParm_TODAY_FIRST_OPEN_TIME];
    
    [[NSUserDefaults standardUserDefaults] synchronize];
}






- (void)qyFunc_storeVipConfigModel:(QYCLA_VipConfigModel *)qyParm_configModel{
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:qyParm_configModel];
    [[NSUserDefaults standardUserDefaults] setObject:data forKey:kHMD("qyParm_CONFIG_MODEL_KEY")];

    [[NSUserDefaults standardUserDefaults] synchronize];
    
    self.vipModel = qyParm_configModel;
}




- (QYCLA_VipConfigModel *)vipModel{
    if (!_vipModel) {
        NSData *data = [[NSUserDefaults standardUserDefaults] objectForKey:kHMD("qyParm_CONFIG_MODEL_KEY")];
        if (data) {
            _vipModel = [NSKeyedUnarchiver unarchiveObjectWithData:data];
        }else{
            _vipModel = [QYCLA_VipConfigModel new];
        }
    }
    return _vipModel;
}

@end
