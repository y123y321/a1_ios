



typedef NS_ENUM(NSInteger, YZEUserGenderType) {
    YZEUserGenderUnset,
    YZEUserGenderMale,
    YZEUserGenderFemale
};

typedef NS_ENUM(NSInteger, YZEUserCertificationType) {
    YZEUserCertificationNotSubmit,
    YZEUserCertificationReviewing,
    YZEUserCertificationSuccess,
    YZEUserCertificationRefuse
};

#import <Foundation/Foundation.h>
#import "QYCLA_BubbleGifModel.h"
NS_ASSUME_NONNULL_BEGIN
@class YZEUserTimModel, QYCLA_UnreadModel, YZEUserBubbleModel;
@interface QYCLA_UserModel : NSObject
@property (nonatomic, copy) NSString *has_not_get_reward;
@property (nonatomic, copy) NSString *user_follow_flg;
@property (nonatomic, copy) NSString *register_flg;
@property (nonatomic, copy) NSString *user_is_first_recharge;
@property (nonatomic, copy) NSString *teamp1;
@property (nonatomic, copy) NSString *teamp2;

@property (nonatomic, copy) NSString *user_sound_type;

@property (nonatomic, strong) NSArray *five_response_desc;
@property (nonatomic, strong) NSArray *accept_order_status_desc;
@property (nonatomic, copy) NSString *activity_open;

@property (nonatomic, copy) NSString *access_token;
@property (nonatomic, copy) NSString *key_id;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_number;
@property (nonatomic, copy) NSString *user_follow_total;
@property (nonatomic, copy) NSString *user_avatar_frame;

@property (nonatomic, copy) NSString *user_avatar_frame_svga;


@property (nonatomic, copy) NSString *user_dot;

@property (nonatomic, copy) NSString *user_total_dot;

@property (nonatomic, copy) NSString *user_frozen_dot;

@property (nonatomic, copy) NSString *user_cash;
@property (nonatomic, copy) NSString *user_birth;
@property (nonatomic, copy) NSString *user_constellation;
@property (nonatomic, copy) NSString *user_fans_total;
@property (nonatomic, copy) NSString *user_coin;

@property (nonatomic, copy) NSString *user_technician_coin;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_posts_total;
@property (nonatomic, copy) NSString *user_room_collect_total;
@property (nonatomic, copy) NSString *user_phone;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_intro;
@property (nonatomic, copy) NSString *user_voice_intro;
@property (nonatomic, copy) NSString *user_voice_intro_duration;
@property (nonatomic, copy) NSString *user_profession;
@property (nonatomic, copy) NSString *user_city;
@property (nonatomic, copy) NSString *user_own_room_id;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_status;
@property (nonatomic, copy) NSString *user_enter_room_show_flg;
@property (nonatomic, copy) NSString *user_rank_show_flg;
@property (nonatomic, copy) NSString *user_get_stranger_msg_flg;
@property (nonatomic, copy) NSString *user_certification_flg;

@property (nonatomic, copy) NSDictionary *technician_answer;

@property (nonatomic, copy) NSString *technician_check_flg;
@property (nonatomic, copy) NSString *user_enter_room_info_show_flg;

@property (nonatomic, copy) NSString *user_scan_profile_notice_flg;
@property (nonatomic, copy) NSString *is_perfect_data;
@property (nonatomic, copy) NSString *apply_desc;

@property (nonatomic, copy) NSString *receive_order_demand_notice_flg;
@property (nonatomic, copy) NSString *multi_media_flg;
@property (nonatomic, assign) YZEUserCertificationType certificationType;
@property (nonatomic, copy) NSString *user_group_flg;
@property (nonatomic, assign) YZEUserRoleType roleType;
@property (nonatomic, assign) YZEUserGenderType gender_type;
@property (nonatomic, strong) YZEUserTimModel *tim;
@property (nonatomic, copy) NSString *b_chat_room;
@property (nonatomic, copy) NSString *forest_game_group;
@property (nonatomic, strong) QYCLA_UnreadModel *unread;
@property (nonatomic, copy) NSString *user_show_new;
@property (nonatomic, copy) NSString *user_agent_category;

@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *user_teenagers_flg;
@property (nonatomic, strong) YZEUserBubbleModel *user_bubble_info;
@property (nonatomic, assign) unsigned int zego_app_id;
@property (nonatomic, copy) NSString *zego_app_sign;
@property (nonatomic, copy) NSString *zego_new_app_sign;
@property (nonatomic, copy) NSString *zego_domain;

@property (nonatomic, copy) NSString *zego_product;
@property (nonatomic, copy) NSString *user_score;
@property (nonatomic, copy) NSString *technician_flg;
@property (nonatomic, copy) NSString *skill_intro_url;
@property (nonatomic, assign) NSInteger technician_order_count;
@property (nonatomic, copy) NSString *user_technician_total_dot;


@property (nonatomic, copy) NSString *technician_user_five_response;
@property (nonatomic, copy) NSString *technician_user_status;
@property (nonatomic, copy) NSString *technician_user_cancel_desc;


@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *user_nobility_level;
@property (nonatomic, copy) NSString *user_title_source;

@property (nonatomic, copy) NSString *account_login_method_flg;

@property (nonatomic, copy) NSString *music_game_show_flg;

@property (nonatomic, copy) NSString *user_organization_id;
@property (nonatomic, copy) NSString *user_own_live_room_id;
@property (nonatomic, copy) NSString *anchor_status;

@property (nonatomic, copy) NSString *invite_page_url;

@property (nonatomic, copy) NSString *user_create_time;
@property (nonatomic, copy) NSString *customer_service_url;

@property (nonatomic, assign) NSInteger gift_list_num;
@property (nonatomic, assign) NSInteger total_user_gift_get_number;

@property (nonatomic, copy) NSString *device_first_recharge_url;


@property (nonatomic, copy) NSString *first_recharge_reward_flg;
@property (nonatomic, copy) NSString *first_recharge_reward_href;
@property (nonatomic, copy) NSString *first_recharge_reward_img;


@property (nonatomic, copy) NSString *say_hi_content;
@property (nonatomic, copy) NSString *say_hi_open_flg;



@property (nonatomic, copy) NSString *showSkill;

@property (nonatomic, copy) NSString *technician_show_flg;
@property (nonatomic, copy) NSString *show_fans_group;


@property (nonatomic, copy) NSString *has_password;

@property (nonatomic, copy) NSDictionary *open_live_room_rule;

@property (nonatomic, copy) NSString *agreement_url;

@property (nonatomic, copy) NSString *user_stars;

//选中状态
@property (nonatomic, assign) BOOL selete;
@property (nonatomic, assign) BOOL isDelete;
@end

@interface YZEUserTimModel : NSObject

@property (nonatomic, copy) NSString *sign;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *account_type;
@property (nonatomic, copy) NSString *app_id;
@end

@interface YZEUserBubbleModel : NSObject

@property (nonatomic, copy) NSString *user_bubble_9patch;
@property (nonatomic, copy) NSString *user_bubble_source;
@property (nonatomic, strong) QYCLA_BubbleGifModel *user_bubble_gif_list;
@property (nonatomic, copy) NSString *app_id;
@end



@interface YZEPhonographModel : NSObject

@property (nonatomic , copy) NSString              * phonograph_text;
@property (nonatomic , assign) NSInteger              phonograph_duration;
@property (nonatomic , copy) NSString              * phonograph_voice_url;
@property (nonatomic , copy) NSString              * phonograph_status;


@property (nonatomic , copy) NSString              * sample_user_number;
@property (nonatomic , copy) NSString              * sample_user_nickname;
@property (nonatomic , copy) NSString              * sample_user_avatar;
@property (nonatomic , copy) NSString              * sample_user_voice_url;
@property (nonatomic , copy) NSString              * sample_user_text;


@end


NS_ASSUME_NONNULL_END
