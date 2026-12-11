



#import <Foundation/Foundation.h>
#import "QYCLA_ShareBaseModel.h"
#import "QYCLA_EditAlbumModel.h"
#import "QYCLA_BubbleGifModel.h"
NS_ASSUME_NONNULL_BEGIN

@class YZEHomePageBaseEnterRoomModel, YZEHomePageBaseGiftListModel,YZEHomePageBaseSkillListModel,YZEHomePageAvatarGiftModel;
@interface QYCLA_HomePageBaseModel : NSObject
@property (nonatomic, copy) NSString *user_status;
@property (nonatomic, copy) NSString *user_constellation;
@property (nonatomic, copy) NSString *user_birth;
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, copy) NSString *user_avatar_frame_svga;

@property (nonatomic, copy) NSString *user_intro;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_voice_intro;
@property (nonatomic, copy) NSString *user_follow_flg;
@property (nonatomic, copy) NSString *user_city;
@property (nonatomic, copy) NSString *user_profession;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_voice_intro_duration;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_number;
@property (nonatomic, copy) NSString *user_follow_total;
@property (nonatomic, copy) NSString *user_fans_total;
@property (nonatomic, copy) NSString *user_posts_total;
@property (nonatomic, copy) NSString *user_posts_voice_total;
@property (nonatomic, copy) NSString *user_profile_effects_source;
@property (nonatomic, copy) NSString *room_count;
@property (nonatomic, copy) NSString *room_type;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *text;


@property (nonatomic, copy) NSString *user_black_flg;
@property (nonatomic, strong) QYCLA_ShareBaseModel *share;
@property (nonatomic, strong) YZEHomePageBaseEnterRoomModel *user_enter_room;

@property (nonatomic, strong) YZEHomePageBaseEnterRoomModel *team_room_info;

@property (nonatomic, strong) YZEHomePageBaseEnterRoomModel *game_room_info;
@property (nonatomic, strong) NSArray <YZEHomePageBaseGiftListModel *> *gift_list;
@property (nonatomic, strong) NSArray <QYCLA_EditAlbumModel *> *user_image;

@property (nonatomic, strong) NSArray <YZEHomePageBaseSkillListModel *> *technician_list;


@property (nonatomic, copy) NSString *user_show_new;
@property (nonatomic, copy) NSString *user_agent_category;
@property (nonatomic, strong) YZEUserBubbleModel *user_bubble_info;
@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *user_online_flg;

@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *user_login_forbid_flg;
@property (nonatomic, copy) NSString *user_written_off_flg;

@property (nonatomic, copy) NSString *exists_technician_flg;

@property (nonatomic, copy) NSString *technician_count;

@property (nonatomic, copy) NSString *user_rank_avatar;

@property (nonatomic, copy) NSString *organization_id;
@property (nonatomic, copy) NSString *organization_name;
@property (nonatomic, copy) NSString *organization_level_icon;

@property (nonatomic, copy) NSString *user_stars;


@property (nonatomic, copy) NSString *user_title_source;

@property (nonatomic, copy) NSString *say_hi_stay_duration;
@property (nonatomic, copy) NSString *user_sound_type;


@property (nonatomic, copy) NSString *user_group_flg;


@property (nonatomic, copy) NSString *organization_cover;
@property (nonatomic, copy) NSString *organization_level_name;
@property (nonatomic, copy) NSString *organization_manifesto;

@end



@interface YZEHomePageBaseEnterRoomModel : NSObject

@property (nonatomic, copy) NSString *room_number;
@property (nonatomic, copy) NSString *room_cover;
@property (nonatomic, copy) NSString *room_auth_flg;
@property (nonatomic, copy) NSString *room_online_count;
@property (nonatomic, copy) NSString *room_name;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *room_live_model;
@property (nonatomic, copy) NSString *room_category;
@property (nonatomic, copy) NSString *room_user_id;
@property (nonatomic, copy) NSString *room_open_flg;

@property (nonatomic, copy) NSString *team_id;

@property (nonatomic, copy) NSString *game_id;

@property (nonatomic, copy) NSString *text;
@end

@interface YZEHomePageBaseGiftListModel : NSObject

@property (nonatomic, copy) NSString *gift_log_gift_logo;
@property (nonatomic, copy) NSString *gift_id;
@property (nonatomic, copy) NSString *user_gift_get_id;
@property (nonatomic, copy) NSString *user_gift_get_gift_coin;
@property (nonatomic, copy) NSString *total_number;
@property (nonatomic, copy) NSString *gift_log_gift_name;
@property (nonatomic, copy) NSString *type;
@property (nonatomic, copy) NSString *tag;
@property (nonatomic, strong) YZEHomePageAvatarGiftModel *protector;

@end

@interface YZEHomePageAvatarGiftModel : NSObject

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;


@end

@interface YZEHomePageBaseSkillListModel : NSObject
@property (nonatomic ,copy)NSString * skill_text_color;
@property (nonatomic ,copy)NSString * skill_detail_bg_color;

@property (nonatomic ,copy)NSString * skill_single_unit;
@property (nonatomic ,copy)NSString * skill_icon;
@property (nonatomic ,copy)NSString * technician_title;
@property (nonatomic ,copy)NSString * technician_order_number;
@property (nonatomic ,copy)NSString * skill_name;
@property (nonatomic ,copy)NSString * technician_voice_intro;
@property (nonatomic ,copy)NSString * technician_id;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * technician_coin;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * technician_score;
@property (nonatomic ,copy)NSString * technician_voice_duration;
@property (nonatomic ,copy)NSString * technician_cover;
@property (nonatomic ,copy)NSString * technician_intro;
@property (nonatomic ,copy)NSString * skill_icon_v3;


@property (nonatomic ,copy)NSString * user_gender;
@property (nonatomic ,copy)NSString * user_birth;


@property (nonatomic ,copy)NSString * praise;
@property (nonatomic ,copy)NSString * skill_detail_img;


@property (nonatomic ,copy)NSString * order_id;
@property (nonatomic ,copy)NSString * order_status;
@property (nonatomic ,copy)NSString * order_user_id;
@property (nonatomic ,copy)NSString * order_single_coin;
@property (nonatomic ,copy)NSString * order_technician_user_id;


@property (nonatomic ,copy)NSString * skill_market_accompany;
@property (nonatomic ,copy)NSString * skill_market_coin;
@property (nonatomic ,copy)NSString * skill_market_unit;

@property (nonatomic ,assign)CGFloat cellWidth;

@end



NS_ASSUME_NONNULL_END
