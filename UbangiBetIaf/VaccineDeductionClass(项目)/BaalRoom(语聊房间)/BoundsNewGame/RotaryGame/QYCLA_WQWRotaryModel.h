
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


@interface RotaryAjaxRewardModel :NSObject

@property (nonatomic , copy) NSString              * turntable_start_time;
@property (nonatomic , assign) NSInteger              turntable_start_id;
@property (nonatomic , copy) NSString              * turntable_current_global_times;
@property (nonatomic , copy) NSString              * turntable_global_reward_flg;
@property (nonatomic , copy) NSString              * turntable_start_number;
@property (nonatomic , copy) NSString              * user_nickname;
@end


@interface RotaryRewardModel :NSObject

@property (nonatomic , copy) NSString              * show_value;
@property (nonatomic , copy) NSString              * user_turntable_extra_number;
@property (nonatomic , copy) NSString              * user_turntable_extra_name;
@property (nonatomic , copy) NSString              * user_nickname;

@end

@interface OUserStatProfile :NSObject
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_ornament_patch;
@property (nonatomic , copy) NSString              * user_gift_patch;

@end

@interface GiftPatchData :NSObject
@property (nonatomic , copy) NSString              * patch_name;
@property (nonatomic , copy) NSString              * patch_coin;
@property (nonatomic , copy) NSString              * patch_logo;
@property (nonatomic , copy) NSString              * patch_id;
@property (nonatomic , copy) NSString              * patch_number;

@end

@interface QYCLA_WQWRotaryExcModel :NSObject
@property (nonatomic , copy) NSArray<GiftPatchData *>              * giftPatchData;
@property (nonatomic , strong) OUserStatProfile              * oUserStatProfile;
@property (nonatomic , copy) NSArray<GiftPatchData *>              * ornamentPatchData;

@end



@interface QYCLA_WQWRotaryRewardList :NSObject
@property (nonatomic , copy) NSString              * turntable_detail_odds;
@property (nonatomic , copy) NSString              * turntable_detail_extra_icon;
@property (nonatomic , copy) NSString              * turntable_detail_extra_id;
@property (nonatomic , copy) NSString              * turntable_detail_turntable_id;
@property (nonatomic , copy) NSString              * turntable_detail_extra_detail;
@property (nonatomic , copy) NSString              * turntable_detail_total_number;
@property (nonatomic , copy) NSString              * turntable_detail_extra_name;
@property (nonatomic , copy) NSString              * turntable_detail_extra_category;
@property (nonatomic , copy) NSString              * turntable_detail_extra_number;
@property (nonatomic , copy) NSString              * turntable_detail_sort;
@property (nonatomic , copy) NSString              * turntable_detail_id;

@property (nonatomic , copy) NSString              * index;

@end


@interface QYCLA_WQWRotTurntableGift :NSObject
@property (nonatomic , copy) NSString              * user_turntable_extra_id;
@property (nonatomic , copy) NSString              * user_turntable_user_id;
@property (nonatomic , copy) NSString              * user_turntable_id;
@property (nonatomic , copy) NSString              * user_turntable_category;
@property (nonatomic , copy) NSString              * user_turntable_extra_name;
@property (nonatomic , copy) NSString              * user_turntable_extra_icon;
@property (nonatomic , copy) NSString              * user_turntable_update_time;
@property (nonatomic , copy) NSString              * user_turntable_extra_number;
@property (nonatomic , copy) NSString              * user_turntable_create_time;
@property (nonatomic , copy) NSString              * user_turntable_open_flg;
@property (nonatomic , copy) NSString              * user_turntable_extra_category;
@property (nonatomic , copy) NSString              * user_turntable_sort;
@property (nonatomic , copy) NSString              * user_turntable_log_id;
@property (nonatomic , copy) NSString              * detail_word;

@property (nonatomic , copy) NSString              * index;


@end

@interface QYCLA_WQWRotMyRecordModel :NSObject

@property (nonatomic , copy) NSString              * turntable_start_time;
@property (nonatomic , copy) NSString              * show_time;
@property (nonatomic , copy) NSString              * turntable_start_coupon;
@property (nonatomic , copy) NSString              * turntable_start_category;
@property (nonatomic , copy) NSString              * category;
@property (nonatomic , copy) NSArray<QYCLA_WQWRotTurntableGift *>              * turntable_start_result;

@end



@interface QYCLA_WQWOUserStatProfile :NSObject
@property (nonatomic , copy) NSString              * user_gift_patch;
@property (nonatomic , copy) NSString              * user_turntable_coupon_number;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_free_coin;
@property (nonatomic , copy) NSString              * user_ornament_patch;
@property (nonatomic , copy) NSString              * user_coin;

@end

@interface QYCLA_WQWRotaryRule_text :NSObject
@property (nonatomic , copy) NSString              * text;
@property (nonatomic , copy) NSArray<QYCLA_WQWRotaryRewardList *>              * turntable_m_gift;
@property (nonatomic , copy) NSString              * title;
@property (nonatomic , copy) NSArray<QYCLA_WQWRotaryRewardList *>              * turntable_s_gift;
@property (nonatomic , copy) NSString              * turntable_m;
@property (nonatomic , copy) NSString              * turntable_s;
@end


@interface QYCLA_WQWRotaryStartBackModel:NSObject

@property (nonatomic , copy) NSArray<QYCLA_WQWRotTurntableGift *>              * reward;
@property (nonatomic , assign) NSInteger              newGlobalTimes;
@property (nonatomic , copy) NSString              * user_gift_patch;
@property (nonatomic , copy) NSString              * user_ornament_patch;
@property (nonatomic , copy) NSString              * user_turntable_coupon_number;

@end


@interface QYCLA_WQWRotaryInfoModel :NSObject
@property (nonatomic , copy) NSString              * notify;
@property (nonatomic , copy) NSString              * rewardDetail;
@property (nonatomic , copy) NSString              * globalRewardMaxTimes;
@property (nonatomic , copy) NSString              * rewardIcon;
@property (nonatomic , copy) NSArray<QYCLA_WQWRotaryRewardList *>              * rewardList;
@property (nonatomic , strong) QYCLA_WQWOUserStatProfile              * oUserStatProfile;
@property (nonatomic , copy) NSString              * singleCouponCoin;
@property (nonatomic , copy) NSString              * rewardNameList;
@property (nonatomic , copy) NSString              * globalRewardCurrentTimes;
@property (nonatomic , strong) QYCLA_WQWRotaryRule_text              * rule_text;

@property (nonatomic , copy) NSString              * turntable_s_coupon_number;
@property (nonatomic , copy) NSString              * turntable_m_coupon_number;
@property (nonatomic , copy) NSArray<NSString *>             * steps;
@property (nonatomic , copy) NSString              * turntableRule;

@end


@interface QYCLA_WQWRotaryModel : NSObject

@end

NS_ASSUME_NONNULL_END
