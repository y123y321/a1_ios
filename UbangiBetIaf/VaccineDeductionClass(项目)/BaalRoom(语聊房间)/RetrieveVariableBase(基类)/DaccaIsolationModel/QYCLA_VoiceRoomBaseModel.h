

typedef NS_ENUM(NSInteger, YZEVoiceRoomStep) {
    YZEVoiceRoomStepOne = 0,
    YZEVoiceRoomStepTwo,
    YZEVoiceRoomStepThree,
    YZEVoiceRoomStepFour
};

typedef NS_ENUM(NSInteger, YZEVoiceRoomBattleWin) {
    
    YZEVoiceRoomBattleWinNone,
    YZEVoiceRoomBattleWinDraw,
    YZEVoiceRoomBattleWinRed,
    YZEVoiceRoomBattleWinBlue
};

#import <Foundation/Foundation.h>
#import "QYCLA_VoiceRoomOnlineModel.h"
#import "QYCLA_ShareBaseModel.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
NS_ASSUME_NONNULL_BEGIN


@interface YZELiveRecommendModel : NSObject
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * cover;
@property (nonatomic ,copy)NSString * title;
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * live_room_category_id;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * category_show;

@end

@interface YZELiveDetailModel : NSObject
@property (nonatomic ,copy)NSString * live_room_new_fans_number;
@property (nonatomic ,copy)NSString * live_duration;
@property (nonatomic ,copy)NSString * live_room_total_enter_user_number;
@property (nonatomic ,copy)NSString * live_room_total_dot;
@property (nonatomic ,copy)NSString * live_room_total_coin;
@property (nonatomic, strong) QYCLA_VoiceRoomOnlineModel *room_owner_info;
@end


@interface YZELiveRoomSeatConfigModel : NSObject
@property (nonatomic ,copy)NSString * charm_level_show;
@property (nonatomic ,copy)NSString * can_open_seat_number_show;
@end

@interface YZERoomNamingModel : NSObject
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * user_number;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * user_avatar;

@end

@interface YZEBidingSetModel : NSObject
@property (nonatomic ,copy)NSString * update_time;
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * intimacy_days;
@property (nonatomic ,copy)NSString * biding_price;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * create_time;
@property (nonatomic ,copy)NSString * intimacy_category_id;
@property (nonatomic ,copy)NSString * intimacy_category_name;
@property (nonatomic ,copy)NSString * intimacy_total;


@end

@interface YZERoomTopicDetailModel : NSObject

@property (nonatomic ,copy)NSString * room_topic_id;
@property (nonatomic ,copy)NSString * room_topic_category_id;
@property (nonatomic ,copy)NSString * room_topic_content;
@property (nonatomic ,copy)NSString * room_topic_category_title;
@end

@interface YZERoomTopicModel : NSObject
@property (nonatomic ,copy)NSString * room_topic_status;
@property (nonatomic ,copy)NSString * wait_chat_count;
@property (nonatomic, strong) YZERoomNamingModel *user;
@property (nonatomic, strong) YZERoomNamingModel *fuser;
@property (nonatomic ,strong) YZERoomTopicDetailModel *topic;
@property (nonatomic ,strong) YZERoomTopicDetailModel *single_topic;
@end



@interface YZERoomOrderDemandModel : NSObject
@property (nonatomic ,copy)NSString * gender;
@property (nonatomic ,copy)NSString * min_price;
@property (nonatomic ,copy)NSString * remark;
@property (nonatomic ,copy)NSString * orderId;
@property (nonatomic ,copy)NSString * state;
@property (nonatomic ,copy)NSString * skill_name;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * create_time;
@property (nonatomic ,copy)NSString * skill_id;
@property (nonatomic ,copy)NSString * max_price;
@property (nonatomic ,copy)NSString * accompany_type;
@property (nonatomic ,copy)NSString * skill_unit;


@end

@interface YZEVoiceRoomGameModel: NSObject
@property (nonatomic ,copy)NSString * game_id;
@property (nonatomic ,copy)NSString * game_name;
@property (nonatomic ,copy)NSString * game_icon;
@end

//@interface YZEVoiceRoomCPModel: NSObject
//@property (nonatomic ,copy)NSString * cp_user_id;
//@property (nonatomic ,copy)NSString * cp_user_name;
//@property (nonatomic ,copy)NSString * cp_user_avatar;
//@end


@class YZEVoiceRoomBaseFastChatModel, YZEVoiceRoomBaseRoomSeatModel, YZEVoiceRoomBaseCountDownListModel, YZEVoiceRoomBaseTeamBattleModel, YZEVoiceRoomBaseDatingHatModel, YZEVoiceRoomBaseUserMountModel ,YZEVoiceRoomBaseRedEnvelopeModel,XZRoomHotInfoModel,YZEVoiceRoomBaseGameStatus, IntimacyInfoModel ,RoomPattedInfo,YZEBidingSetModel;
@interface QYCLA_VoiceRoomBaseModel : NSObject


@property (nonatomic, copy) NSString *host_seat_effects_source;
@property (nonatomic, copy) NSString *room_background_img;
@property (nonatomic, copy) NSString *room_background_source;

@property (nonatomic, copy) NSString *is_certification_live;

@property (nonatomic, copy) NSString *room_sound_effect_level;

@property (nonatomic, copy) NSArray *room_game;

@property (nonatomic, strong) YZERoomTopicModel *room_topic;


@property (nonatomic, strong) YZERoomNamingModel *naming_user;

@property (nonatomic, copy) NSString *can_use_seat_count;
@property (nonatomic, copy) NSArray <YZELiveRoomSeatConfigModel *>*seat_config;
//@property (nonatomic, strong) YZEVoiceRoomCPModel *like_cp;

@property (nonatomic, copy) NSString *patted_count_down_duration;

@property (nonatomic, copy) NSString *biding_count_down_duration;

@property (nonatomic, strong) YZEBidingSetModel *biding_set;

@property (nonatomic, copy) NSString *room_party_flg;
@property (nonatomic, copy) NSString *first_recharge_reward_flg;

@property (nonatomic, copy) NSString *first_recharge_reward_href;
@property (nonatomic, copy) NSString *msg_show;
@property (nonatomic, copy) NSString *rand_reward_id;
@property (nonatomic, copy) NSString *rand_reward_end_duration;
@property (nonatomic, copy) NSString *rand_reward_start_duration;
@property (nonatomic, copy) NSString *agora_token;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *room_name;
@property (nonatomic, copy) NSString *room_number;

@property (nonatomic, copy) NSString *fans_group_gift_duration;

@property (nonatomic, copy) NSString *heart_gift_duration;
@property (nonatomic, copy) NSString *room_online_count;
@property (nonatomic, copy) NSString *room_background;
@property (nonatomic, copy) NSString *room_category;
@property (nonatomic, copy) NSString *room_auth_flg;
@property (nonatomic, copy) NSString *room_heart_stat_open_flg;
@property (nonatomic, copy) NSString *egg_open_flg;
@property (nonatomic, copy) NSString *room_cover;
@property (nonatomic, copy) NSString *room_live_model;
@property (nonatomic, copy) NSString *room_notice_word;
@property (nonatomic, copy) NSString *room_notice_title;
@property (nonatomic, copy) NSString *room_welcome_word;
@property (nonatomic, copy) NSString *room_total_coin;
@property (nonatomic, copy) NSString *room_total_rich;
@property (nonatomic, copy) NSString *room_seat_wait_count;
@property (nonatomic, assign) NSInteger user_enter_room_scroll_rich_level;
@property (nonatomic, assign) NSInteger user_enter_room_scroll_charm_level;
@property (nonatomic, copy) NSString *system_notice;
@property (nonatomic, copy) NSString *user_role_flg;
@property (nonatomic, assign) YZEUserRoleType roleType;
@property (nonatomic, copy) NSString *collect_flg;
@property (nonatomic, copy) NSString *wait_flg;

@property (nonatomic, copy) NSString *team_battles_duration;


@property (nonatomic, copy) NSString *wait_location; 
@property (nonatomic, copy) NSDictionary *order_room_seat_wait_count;

@property (nonatomic, strong) YZERoomOrderDemandModel *order_demand;
@property(nonatomic, strong) NSArray *skill_array;

@property (nonatomic, copy) NSString *week_rank_top_avatar;


@property (nonatomic, assign) BOOL is_collect;
//是否在麦位
@property (nonatomic, assign) BOOL is_onSeat;
//是否是主持
@property (nonatomic, assign) BOOL is_onHost;
@property (nonatomic, assign) BOOL is_applySeat;
@property (nonatomic, assign) BOOL is_applyBossSeat;


@property (nonatomic, assign) BOOL isClickingSeat;
@property (nonatomic, assign) BOOL is_micCloseByAdmin;
@property (nonatomic, assign) BOOL is_micCloseBySelf;
@property (nonatomic, assign) BOOL isCloseRemoteVoice;
@property (nonatomic, copy) NSArray <YZEVoiceRoomBaseFastChatModel *>*fast_chat;
@property (nonatomic, copy) NSArray <YZEVoiceRoomBaseRoomSeatModel *>*room_seat;


@property (nonatomic, assign) NSInteger effectiveSeat;

@property (nonatomic, strong) QYCLA_VoiceRoomOnlineModel *room_owner_info;
@property (nonatomic, strong) QYCLA_ShareBaseModel *share;
@property (nonatomic, strong) YZEVoiceRoomBaseGameStatus *game_status;

@property (nonatomic, strong) NSArray <YZEVoiceRoomBaseCountDownListModel *>*count_down_list;;
@property (nonatomic, assign) YZEVoiceRoomStep room_step;
@property (nonatomic, copy) NSString *room_step_duration;
@property (nonatomic, strong) YZEVoiceRoomBaseTeamBattleModel *room_team_battles_value;
@property (nonatomic, copy) NSString *battle_result;
@property (nonatomic, assign) YZEVoiceRoomBattleWin battleResult;
@property (nonatomic, strong) YZEVoiceRoomBaseDatingHatModel *room_friend_hat_info;
@property (nonatomic, copy) NSString *user_radio_guard_top_flg;
@property (nonatomic, copy) NSString *room_total_radio_guard;
@property (nonatomic, strong) YZEVoiceRoomBaseUserMountModel *user;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *welcome_user;

@property (nonatomic, copy) NSString *red_envelope_flg;
@property (nonatomic, strong) YZEVoiceRoomBaseRedEnvelopeModel *red_envelope;

@property (nonatomic, copy) NSString *top_recommend_room_flg;

@property (nonatomic, strong) XZRoomHotInfoModel *room_hot_info;

@property (nonatomic, copy) NSString *inviteUserId;


@property (nonatomic, copy) NSString *on_live_flg;
@property (nonatomic, copy) NSString *host_online_flg;
@property (nonatomic, copy) NSString *user_follow_flg;
@property (nonatomic, copy) NSString *live_duration;


@property (nonatomic, assign) BOOL is_MyLive;


@property (nonatomic, copy) NSString *in_room_pk_flg;
@property (nonatomic, copy) NSString *can_pk_flg;

@property (nonatomic, copy) NSString *say_hi_stay_duration;
@property (nonatomic, copy) NSString *fans_group_flg;


@property (nonatomic, assign) BOOL isInGame;
@property (nonatomic, strong) YZEVoiceRoomGameModel *room_play_game;

//拍拍房心动值
@property (nonatomic, strong) RoomPattedInfo *room_patted_info;

//拍卖房里面亲密值
@property (nonatomic, strong) RoomPattedInfo *room_intimacys;

@property (nonatomic, copy) NSString *treasure_float_creen_time;

@property (nonatomic, copy) NSString *organization_flg;

@end




@interface YZEVoiceRoomBaseRedEnvelopeDetailModel: NSObject
@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * content;
@property (nonatomic ,copy)NSString * duraiont_time;
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * get_type;
@property (nonatomic ,copy)NSString * list_count;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * create_time;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * t_id;
@property (nonatomic ,copy)NSString * state;
@property (nonatomic ,assign)NSInteger dataCount;
@end


@interface YZEVoiceRoomBaseRedEnvelopeModel: NSObject
@property (nonatomic ,strong)YZEVoiceRoomBaseRedEnvelopeDetailModel * data;
@property (nonatomic ,assign)NSInteger  dataCount;

@end

@interface YZEVoiceRoomBaseGameStatus: NSObject
@property (nonatomic ,copy)NSString * forest_game_switch_0;
@property (nonatomic ,copy)NSString * turntable_game_switch_open;
@property (nonatomic ,copy)NSString * eggs_game_switch_open;
@property (nonatomic ,copy)NSString * mining_game_switch_open;
@property (nonatomic ,copy)NSString * lasso_game_switch_open;
@property (nonatomic ,copy)NSString * spacetravel_game_switch_open;

@end



@interface YZEVoiceRoomBaseFastChatModel : NSObject

@property (nonatomic, copy) NSString *fast_chat_content;

@end

@interface YZEVoiceRoomBaseRoomSeatModel : NSObject

@property (nonatomic, copy) NSString *user_avatar_frame_svga;

@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *room_seat_number;
@property (nonatomic, copy) NSString *user_sound_wave_source;
@property (nonatomic, copy) NSString *room_seat_like_number;
@property (nonatomic, copy) NSString *room_seat_voice_flg;
@property (nonatomic, copy) NSString *room_seat_open_flg;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, assign) YZEUserGenderType gender_type;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, assign) BOOL isBossSeat;
@property (nonatomic, assign) BOOL isMuteBySelf;
@property (nonatomic, assign) BOOL needRipple;
@property (nonatomic, assign) BOOL isShowingEmoticon;
@property (nonatomic, assign) NSInteger room_seat_count_down_duration;
@property (nonatomic, assign) BOOL needCountDown;
@property (nonatomic, copy) NSString *room_seat_heart_value; //魅力值变化
@property (nonatomic, copy) NSString *intimacy; //心动值变化
@property (nonatomic, assign) YZEVoiceRoomStep room_step;
@property (nonatomic, assign) BOOL is_onSeat;
@property (nonatomic, assign) BOOL is_onHost;
@property (nonatomic, strong) YZEVoiceRoomBaseDatingHatModel *room_friend_hat_info;


//@property (nonatomic, assign) BOOL is_CP;
@property (nonatomic, copy) NSString *is_last_month_super_user;

@end

@interface YZEVoiceRoomBaseCountDownListModel : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *duration;
@end

@interface YZEVoiceRoomBaseTeamBattleModel : NSObject
@property (nonatomic, assign) NSInteger red_value;
@property (nonatomic, assign) NSInteger blue_value;

@end


@interface YZEVoiceRoomBaseDatingHatModel : NSObject
@property (nonatomic, copy) NSString *male_hat_seat_number;
@property (nonatomic, copy) NSString *male_hat_flg;
@property (nonatomic, copy) NSString *female_hat_seat_number;
@property (nonatomic, copy) NSString *female_hat_flg;
@end

@interface YZEVoiceRoomBaseUserMountModel : NSObject
@property (nonatomic, copy) NSString *user_mount;
@property (nonatomic, copy) NSString *user_mount_name;
@property (nonatomic, copy) NSString *user_mount_source;

@property (nonatomic, copy) NSString *user_entrance_effects_source;
@end

@interface XZRoomHotInfoModel : NSObject

@property (nonatomic, copy) NSString *room_id;

@property (nonatomic, copy) NSString *rank_index;

@property (nonatomic, copy) NSString *hot_value;
@property (nonatomic, copy) NSString *countdown;

@end







@interface YZEVoiceRoomCardTechnicianModel : NSObject

@property (nonatomic ,copy)NSString * skill_pid;
@property (nonatomic ,copy)NSString * skill_name;
@property (nonatomic ,copy)NSString * technician_coin;
@property (nonatomic ,copy)NSString * technician_voice_intro;
@property (nonatomic ,copy)NSString * technician_id;
@property (nonatomic ,copy)NSString * technician_voice_duration;
@property (nonatomic ,copy)NSString * technician_title;
@property (nonatomic ,copy)NSString * skill_single_unit;
@property (nonatomic ,copy)NSString * technician_intro;
@property (nonatomic ,copy)NSString * technician_cover;
@property (nonatomic ,copy)NSString * skill_id;
@property (nonatomic ,copy)NSString * current_order_demand_flg;
@property (nonatomic ,copy)NSString * technician_screenshot;


@end
@interface YZEVoiceRoomCardModel : NSObject

@property (nonatomic, copy) NSString *is_follow;

@property (nonatomic, copy) NSString *lock_sound;
@property (nonatomic, copy) NSString *sweet_owner_house_flg;
@property (nonatomic, copy) NSString *sweet_owner_admin_flg;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_number;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, copy) NSString *user_birth;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *user_follow_flg;
@property (nonatomic, copy) NSString *sweet_room_admin_flg;
@property (nonatomic, copy) NSString *room_black_flg;
@property (nonatomic, copy) NSString *room_seat_flg;
@property (nonatomic, copy) NSString *room_seat_number;
@property (nonatomic, copy) NSString *room_seat_voice_flg;
@property (nonatomic, copy) NSString *room_chat_forbidden_flg;
@property (nonatomic, copy) NSString *user_role_flg;
@property (nonatomic, assign) YZEUserRoleType roleType;
@property (nonatomic, assign) NSInteger room_seat_count_down_duration;
@property (nonatomic, copy) NSString *user_show_new;
@property (nonatomic, copy) NSString *user_agent_category;

@property (nonatomic, strong) YZEUserBubbleModel *user_bubble_info;
@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *user_avatar_frame_svga;

@property (nonatomic ,copy)NSArray<YZEVoiceRoomCardTechnicianModel *> * user_technician;

@property (nonatomic, copy) NSString *user_title_source;

@property (nonatomic, copy) NSString *total_number;
@property (nonatomic, copy) NSString *get_number;
@property (nonatomic, copy) NSString *success_rate;


@property (nonatomic, copy) NSString *is_last_month_super_user;
@property (nonatomic, copy) NSString *profile_svga;


@property (nonatomic, copy) NSString *user_stars;


@property (nonatomic, copy) NSString *organization_id;
@property (nonatomic, copy) NSString *organization_name;
@property (nonatomic, copy) NSString *organization_level_icon;


@end



@interface YZEVoiceRoomCardCellModel : NSObject

@property (nonatomic, copy) NSString *imageNamed;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) void (^qyParm_selectHandler)(void);
+ (instancetype)qyFunc_modelWithImageNamed:(NSString *)imageNamed title:(NSString *)title qyParm_selectHandler:(void (^)(void))qyParm_selectHandler ;
@end


@interface RoomPattedInfo : NSObject

@property (nonatomic, strong) NSArray *intimacy_info;

@end
@interface IntimacyInfoModel : NSObject

@property (nonatomic, copy) NSString *user_id;

@property (nonatomic, copy) NSString *intimacy;

@end

NS_ASSUME_NONNULL_END
