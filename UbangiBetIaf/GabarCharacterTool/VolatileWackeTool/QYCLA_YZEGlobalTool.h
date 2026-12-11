
typedef NS_ENUM(NSInteger, YZEGuardType) {
    
    YZEGuardBronze = 1,
    
    YZEGuardSilver,
    
    YZEGuardGold
    
};


typedef NS_ENUM(NSInteger, YZEBindPhoneType) {
    
    YZEBindPhonePay,
    
    YZEBindPhoneRecharge,
    YZEBindPhoneLoginOut,
    YZEBindPhoneMyRoom,
    YZEBindPhoneReleaseNews,
    YZEBindPhoneReleaseNews2,
    YZEBindPhoneComment,
    YZEBindPhoneSignin,
    YZEBindPhoneSingGame,
    YZEBindPhoneGoSingGame,
    YZEBindPhonePwd,
    YZEBindPhonePrivate,

};

@class XZSkillDetailModel,TABTableAnimated;

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class YZEVoiceRoomBaseCountDownListModel,QYCLA_MessagePrivateChatDetailController;
@interface YZERoomCategoryTypeModel :NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *type;
@property (nonatomic, strong) UIColor *titleColor;
@property (nonatomic, strong) UIColor *backgroundColor;

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title type:(NSString *)type titleColor:(UIColor *)titleColor backgroundColor:(UIColor *)backgroundColor;

@end

@interface QYCLA_YZEGlobalTool : NSObject



+ (void)qyFunc_autoChooseRoot;



+ (void)qyFunc_autoChooseRootWithLoginTips:(NSString *)sweet_tips;



+ (void)qyFunc_autoChooseRootWithLoginTips:(NSString *)sweet_tips animated:(BOOL)animated;
+ (BOOL)qyFunc_isNewDevice;



+ (NSString *)qyFunc_getDeviceUniqueIdentifier;
+ (NSString *)qyFunc_getAppVersion;
+ (NSString *)qyFunc_getBuildVersion;

+ (NSString *)getPlatform ;
+ (void)saveAgent ;
+ (NSDictionary *)qyFunc_getPublicParameters;



+ (UIViewController *)qyFunc_findCurrentViewControllor;



+ (UIViewController *)qyFunc_findNoAlertCurrentViewControllor;
+ (UIViewController *)qyFunc_getCurrentDisplayController;
+ (NSString *)qyFunc_convertObjectIntoStringWithObject:(id)object;
+ (id)qyFunc_convertJsonStringIntoObjectWithJsonString:(NSString *)jsonString;
+ (NSArray <YZERoomCategoryTypeModel *>*)qyFunc_getRoomCategoryTypeArray;
+ (void)qyFunc_showPhotoAlertWithCameraHandler:(void (^)(void))cameraHandler albumHandler:(void (^)(void))albumHandler;

+ (NSArray *)ttvoiceFc_qyFunc_returnRoomBackgroundModelArrayWithRoom_category:(NSString *)room_category;
+ (NSString *)ttvoiceFc_qyFunc_returnRoomBackgroundImageWithRoom_category:(NSString *)room_category room_background:(NSString *)room_background;

+ (UIImage *)qyFunc_returnImageFromCache:(NSString *)imageName;

+ (void)qyFunc_gotoRechargeWithTitle:(NSString *)title message:(NSString *)message cancelHandler:(void (^)(void))cancelHandler sureHandler:(void (^)(void))sureHandler;
+ (void)qyFunc_gotoRechargeWithTitle:(NSString *)title message:(NSString *)message qyParm_rechargeSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler;
+ (void)qyFunc_gotoRechargeWithRechargeSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler;

+ (void)qyFunc_gotoTaskWithTitle:(NSString *)title message:(NSString *)message cancelHandler:(void (^)(void))cancelHandler sureHandler:(void (^)(void))sureHandler;
+ (void)qyFunc_gotoTaskWithTitle:(NSString *)title message:(NSString *)message qyParm_rechargeSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler;
+ (void)qyFunc_gotoTaskWithRechargeSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler;

+ (void)qyFunc_gotoTaskPlaceOrderByUserid:(NSString *)userId WithSuccessHandler:(void (^)(void))sweet_rechargeSuccessHandler;

+ (UIImage *)qyFunc_createQrCodeImageWithUrl:(NSString *)url withSize:(CGFloat)size;

+ (BOOL)qyFunc_isUserNotificationEnable;
+ (void)qyFunc_goToAppSystemSetting;

+ (UIColor *)qyFunc_randomPlaceholderColor;

+ (void)qyFunc_showCountDownOptionWithArray:(NSArray <YZEVoiceRoomBaseCountDownListModel *>*)array seat_number:(NSString *)seat_number room_id:(NSString *)room_id qyParm_room_seat_count_down_duration:(NSInteger)sweet_room_seat_count_down_duration;
+ (void)qyFunc_clearSeatHoneyWithSeat_number:(NSString *)seat_number room_id:(NSString *)room_id;
+ (void)qyFunc_checkBindPhoneWithMessage:(NSString *)message;
+ (BOOL)qyFunc_touchVoiceOrRecordVoiceToast;
+ (void)qyFunc_removeWindowView;

+ (UIColor *)qyFunc_getUserAgeDataBackgroundColor;
+ (UIColor *)qyFunc_getUserAgeDataTextColor;
+ (UIColor *)qyFunc_getUserZodiacDataBackgroundColor;
+ (UIColor *)qyFunc_getUserZodiacDataTextColor;
+ (UIColor *)qyFunc_getUserProfessionDataBackgroundColor;
+ (UIColor *)qyFunc_getUserProfessionDataTextColor;
+ (UIColor *)qyFunc_getUserCityDataBackgroundColor;
+ (UIColor *)qyFunc_getUserCityDataTextColor;


+ (BOOL)isBindPhoneNum:(YZEBindPhoneType)type;


+ (BOOL)isNull:(id)obj;
+ (NSMutableAttributedString *)qyFunc_markString:(NSString *)str color:(UIColor *)color font:(UIFont *)font;

+ (NSMutableAttributedString *)qyFunc_stringWithHighLightSubstring:(NSString *)totalString substring:(NSString *)substring;

+(NSAttributedString *)setLabelSpace:(UILabel*)label withSpace:(CGFloat)space withFont:(UIFont*)font substring:(NSString *)substring color:(UIColor *)color;

+ (NSMutableAttributedString *)qyFunc_stringWithHighLightSubstring:(NSString *)totalString substring:(NSString *)substring color:(UIColor *)color;


+ (void)qyFunc_pushBindPhoneVC ;

+(UIViewController *)getCurrentUIVC;

+ (void)qyFunc_showTitle:(NSString *)titile content:(NSString *)content leftTitle:(NSString *)leftTitlt rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction;
+ (void)qyFunc_showTextTitle:(NSString *)titile content:(NSString *)content rightRititle:(NSString *)rightRititle rightAction:(void (^)(NSString *))rightAction ;
+ (void)qyFunc_showTitle:(NSString *)titile content:(NSString *)content leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction;
+ (void)qyFunc_showTitle:(NSString *)titile content:(NSString *)content attrContent:(NSAttributedString *)attrContent leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction ;

+ (void)qyFunc_showSalerTitle:(NSString *)titile content:(NSString *)content leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction rightRititle:(NSString *)rightRititle rightAction:(void (^)(void))rightAction;

+ (void)qyFunc_showSalerContent:(NSString *)content leftTitle:(NSString *)leftTitl leftAction:(void (^)(void))leftAction;

+ (void)qyFunc_showTitle1:(NSString *)titile content:(NSString *)content btnTitle:(NSString *)btnTitle rightAction:(void (^)(void))rightAction ;

+ (void)qyFunc_showSheet:(NSArray *)titileArray blockArray:(NSArray *)blockArray;
+ (void)qyFunc_showSheet:(NSArray *)titileArray blockArray:(NSArray *)blockArray andTitle:(NSString *)title;

+ (void)qyFunc_showSheetCustomView:(UIView *)view;
+ (void)qyFunc_showSheetCustomView:(UIView *)view isClickClose:(BOOL)isClickClose;
+ (void)qyFunc_showAlertCenterCustomView:(UIView *)view isClickClose:(BOOL)isClickClose;

+ (void)qyFunc_showSheetCustomView:(UIView *)view black:(BOOL)black;

+ (void)qyFunc_showAlertTipsView:(NSString *)str;


+ (NSArray <UIImage *>*)getTagBg;




+ (UIButton *)qyFunc_createCustomButton:(NSString *)title font:(UIFont *)font color:(UIColor *)textColor;

+ (NSString *)ChangeTime:(NSString *)sweet_callDuration;



+ (YZEAppTargetType)returnTargetType:(NSString *)type;

+ (void)cofigSkillVC;

+ (void)cofigSkillVCModel:(XZSkillDetailModel *)model;



+ (void)qyFunc_pushUserHomePage:(NSString *)user_id;

+ (void)qyFunc_pushWebVC:(NSString *)url;

+ (QYCLA_MessagePrivateChatDetailController *)qyFunc_pushPrivateChat:(NSString *)user_id;

+ (void)qyFunc_startTabAnimated:(UITableView *)tableView cell:(Class)calss cellHeight:(CGFloat)height adjustBlock:(void (^)(TABTableAnimated *ani))adjustBlock;



+ (NSAttributedString *)qyFunc_backPrivacyUrlAttr ;
+ (NSAttributedString *)qyFunc_backPrivacyUrlAttr2:(NSString *)firstStr :(UIFont *)strFont;

+ (CABasicAnimation *)qyFunc_backRoteAnimation;
+ (CABasicAnimation *)qyFunc_backRoteAnimationByDuration:(NSInteger)duc;

+ (void)showCustomView:(UIView *)newView;
+ (void)qyFunc_closeLee;


+(CGFloat)qyFunc_getStatusBarHeight;
@end


NS_ASSUME_NONNULL_END
