
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@interface YZEBasicBannerModel : NSObject
@property (nonatomic, copy) NSString *carousel_id;
@property (nonatomic, copy) NSString *carousel_url;
@property (nonatomic, copy) NSString *carousel_href;
@property (nonatomic, copy) NSString *carousel_target_type;
@property (nonatomic, copy) NSString *carousel_target_id;
@property (nonatomic, assign) YZEAppTargetType qyParm_targetType;

@property (nonatomic, copy) NSString *share_flg;



@end


@interface QYCLA_CommonRequestManager : NSObject


+ (void)qyFunc_userSendSayHiWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(void))successHander;


+ (void)qyFunc_userEditInfoWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(void))successHander;

+ (void)qyFunc_getBannerwithType:(NSString *)type qySucHandler:(void (^)(NSArray <YZEBasicBannerModel *>* qyParm_bannerArray))qySucHandler;
+ (void)qyFunc_getBannerwithTypeBySVGA:(NSString *)type qySucHandler:(void (^)(NSArray <YZEBasicBannerModel *>* qyParm_bannerArray,NSString *svga))qySucHandler ;

+ (void)qyFunc_getSelfUserInfoWithSuccessHandler:(void (^)(void))qySucHandler;

+ (void)qyFunc_getUserInfoWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler qyParm_endRefresh:(void (^)(void))qyParm_endRefresh showLoading:(BOOL)showLoading;
+ (void)qyFunc_getTechnicianInfoWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler qyParm_endRefresh:(void (^)(void))qyParm_endRefresh showLoading:(BOOL)showLoading;

+ (void)qyFunc_getConfigInfoWithSuccessHandler:(void (^)(void))qySucHandler;
+ (void)qyFunc_getCustomerSupportURL:(void (^)(NSString *url))completion;
+ (void)qyFunc_openCustomerSupport;
+ (void)qyFunc_userEnterRoomWithRoom_id:(NSString *)room_id room_password:(NSString *)room_password inviteUserId:(NSString *)inviteUserId qySucHandler:(void (^)(id responseObject))qySucHandler otherCodeHandler:(void (^)(id responseObject))otherCodeHandler;
+ (void)qyFunc_enterHostSeatWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler qyParm_endRefresh:(void(^)(void))qyParm_endRefresh;
+ (void)qyFunc_enterSeatWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler qyParm_endRefresh:(void(^)(void))qyParm_endRefresh;

+ (void)qyFunc_leaveSeatWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_leaveSeatSalerWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_inviteSeatWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_letLeaveSeatWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_openSeatMicWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_closeSeatMicWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_followUserWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_unfollowUserWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_setAdminWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_cancelAdminWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_setForbiddenWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_cancelForbiddenWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_setKickWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_roomSetBlackWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_roomCancelBlackWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_setCollectionWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_cancelCollectionWithRoom_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_userSetBlackWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_userCancelBlackWithUser_id:(NSString *)user_id qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_colloctOrUncolloctWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(void))qySucHandler;

+ (void)qyFunc_removeDialogWithUser_id:(NSString *)user_id qySucHandler:(void (^)(void))qySucHandler;
+ (void)qyFunc_removeAllDialogWithSuccessHandler:(void (^)(void))qySucHandler;


+ (void)qyFunc_closeSeatWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_openSeatWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_seatStartCountDownWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_seatCancelCountDownWithParameter:(NSMutableDictionary *)paramter qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_clearSeatHoneyWithSeat_number:(NSString *)seat_number room_id:(NSString *)room_id;

+ (void)qyFunc_chooseCoupleWithSeat_number:(NSString *)seat_number room_id:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_guardInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))successHandle;
+ (void)qyFunc_buyDecorationWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(BOOL needUpdate))qySucHandler;

+ (void)qyFunc_userEditInfoWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(void))successHander otherHandler:(void (^)(void))otherHandler;


+ (void)qyFunc_requestZoneWithUser_id:(NSString *)user_id posts_id:(NSString *)post_id byView:(UIView *)view;

+ (void)qyFunc_requestZoneWithUser_id:(NSString *)user_id posts_id:(NSString *)post_id posts_is_selection:(NSString *)posts_is_selection byView:(UIView *)view;



+ (void)qyFunc_getSelectInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(NSArray * responseObject))qySucHandler;



+ (void)qyFunc_getLoginCodeWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(NSArray * responseObject))qySucHandler;



+ (void)qyFunc_settingPwdWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler ;
+ (void)qyFunc_getCodeByPwdWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler ;





+ (void)qyFunc_getAlchemyListPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView;

+ (void)qyFunc_getAlchemyRecordPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView;

+ (void)qyFunc_alchemyUpgOrSynGiftWithParameters:(NSDictionary *)parameters isUpg:(BOOL)isUpg qySucHandler:(void (^)(id responseObject))qySucHandler;




+ (void)qyFunc_miningInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_miningBuyHoeWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_miningDigWithParameters:(NSDictionary *)parameters isLucky:(BOOL)isLucky qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_miningRewardWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_miningJackpotListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_getMyMiningListPage:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView;

+ (void)qyFunc_getUserGiftListPage:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView;

+ (void)qyFunc_getUserGiftWallList:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh scrollView:(nullable UIScrollView *)scrollView;
+ (void)qyFunc_getUserGiftDetail:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull responseObject))successHandler;


+ (void)qyFunc_rotaryInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_rotaryGetExcGiftList:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler;



+ (void)qyFunc_rotaryGetRewardListPage:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView;

+ (void)qyFunc_rotaryGetRewardDetail:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandle;

+ (void)qyFunc_rotaryShowGReward:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(void (^)(void))endRefresh tableView:(UITableView *)tableView;


+ (void)qyFunc_rotaryBuyCouponWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_rotaryStartCouponWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_rotaryExcGiftByGift:(BOOL)isGift WithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;





+ (void)qyFunc_getTechBossRankListPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView;



+ (void)qyFunc_giftGetFansLevelByParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_btwGetAllIntWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_btwGetUserIntWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_btwApplyIntWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_btwOperationIntWithParameters:(NSDictionary *)parameters isAccept:(BOOL)isAccept qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_btwsplitIntWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_btwAgreeSplitReWithParameters:(NSDictionary *)parameters isAccept:(BOOL)isAccept qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_btwUpdateIntSortWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_btwUpdateRelationDecWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_roomGetRandomRoomWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_roomGetMusicListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler tableView:(UITableView *)tableView;

+ (void)qyFunc_roomGetUserMusicListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler tableView:(UITableView *)tableView;

+ (void)qyFunc_roomAddDelMusicWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_roomReportMusicWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;



+ (void)qyFunc_cleanUnreadWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_newMarketUserListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler tableView:(UITableView *)tableView;

+ (void)qyFunc_newMarketInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_newMarketUpdateInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_userPhonographWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_updatePhonographWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_deletePhonographWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_phonographInfoWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_superUserRankingListWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_cleanAllUnreadWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id _Nonnull))qySucHandler;

+ (void)qyFunc_cleanMsrAllUnreadWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id _Nonnull))qySucHandler;


+ (void)qyFunc_organizationRedEnvelope:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_organizationDetailWithID:(NSString *)org_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_organizationJoinWithID:(NSString *)org_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_organizationJoinLogAndExitLog:(BOOL)isJoin parm:(NSDictionary *)parm qySucHandler:(void (^)(id responseObject))qySucHandler  tableView:(UITableView *)tableView;

+ (void)qyFunc_organizationAgreeOrDisagree:(BOOL)isAgree WithID:(NSString *)log_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_organizationExitWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_organizationRemoveWithID:(NSString *)to_user_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_organizationSetMgrWithParm:(NSDictionary *)parm qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_organizationUpdateInfo:(NSDictionary *)parm qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_organizationRoomInfo:(NSString *)room_id qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_organizationRankingWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;



+ (void)qyFunc_homePageTechnicianWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_homePageLiveRoomWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;
+ (void)qyFunc_homepagePartyRoomWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_homepageV3WithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;




+ (void)qyFunc_CallReadyReleaseOrder:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_CallGetOrderPriceWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_CallPayReleaseOrderWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;

+ (void)qyFunc_CallCancelReleaseOrderWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_CallConfirmAcceptOrderUserWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;






+ (void)qyFunc_SetUserRemarkWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_MsgSetTopWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_PostsMoodConfigWithqySucHandler:(void (^)(id responseObject))qySucHandler;


+ (void)qyFunc_scroreExcStarWithParameters:(NSDictionary *)parameters qySucHandler:(void (^)(id responseObject))qySucHandler;


@end

NS_ASSUME_NONNULL_END
