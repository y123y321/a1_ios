



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface HomeRecommdTopListModel: NSObject
@property (nonatomic ,copy)NSString * icon;
@property (nonatomic ,copy)NSString * gif_url;
@property (nonatomic ,copy)NSString * target_type;
@property (nonatomic ,copy)NSString * category_id;
@property (nonatomic ,copy)NSString * page_id;
@end



@interface LoveWallListModel: NSObject
@property (nonatomic ,copy)NSString * love_wall_content;
@property (nonatomic ,copy)NSString * love_wall_id;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * user_number;
@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * user_nickname;
@end
@interface YZEHomeBasicModel: NSObject
@property (nonatomic ,assign)NSInteger  top_msg_coin;
@property (nonatomic ,copy)NSString * technician_show_avatar;
@property (nonatomic ,copy)NSString * music_game_show_avatar;
@property (nonatomic ,copy)NSArray<LoveWallListModel *> * love_wall_list;
@property (nonatomic ,copy)NSString * public_room_id;
@end

@interface YZELiveRoomCategoryModel : NSObject

@property (nonatomic ,copy)NSString * room_cover;
@property (nonatomic ,copy)NSString * live_room_category_name;
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * live_room_category_color;
@property (nonatomic ,copy)NSString * room_hot_sort;
@property (nonatomic ,copy)NSString * live_room_title;
@property (nonatomic ,copy)NSString * room_online_count;
@property (nonatomic ,copy)NSString * live_room_category_bg_image;
@property (nonatomic ,copy)NSString * user_gender;
@property (nonatomic ,copy)NSString * user_birth;

@property (nonatomic ,copy)NSString * in_pk_flg;
@property (nonatomic ,copy)NSString * authenticate_user;
@property (nonatomic ,copy)NSString * room_hot_rank;
@property (nonatomic ,copy)NSString * room_hot_value;

@property (nonatomic ,copy)NSString * room_number;
@property (nonatomic ,copy)NSString * room_show_tag;

@end


@interface QYCLA_HomeCategoryModel : NSObject

@property (nonatomic ,copy)NSArray * room_seat_list;

@property (nonatomic, copy) NSString *user_avatar;

@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *room_number;
@property (nonatomic, copy) NSString *room_name;
@property (nonatomic, copy) NSString *room_cover;
@property (nonatomic, copy) NSString *room_auth_flg;
@property (nonatomic, copy) NSString *room_live_model;
@property (nonatomic, copy) NSString *room_open_flg;
@property (nonatomic, copy) NSString *room_online_count;
@property (nonatomic, copy) NSString *room_category;

@property (nonatomic, copy) NSString *room_tag_icon;

@property (nonatomic, copy) NSString *collectFlg;


@property (nonatomic, copy) NSString *live_open_flg;


@property (nonatomic, strong) UIColor *category_color;
@property (nonatomic, copy) NSString *category_type;
@property (nonatomic, copy) NSString *room_user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_role_flg;
@property (nonatomic, assign) YZEUserRoleType roleType;
@property (nonatomic, assign) CGFloat proportion;
@property (nonatomic, copy) NSString *room_selection_flg;

@property (nonatomic, copy) NSString *room_hot_reward_number;

@property (nonatomic, copy) NSString *in_pk_flg;
@property (nonatomic, copy) NSString *pk_title;
@property (nonatomic, copy) NSString *room_hot_value;
@property (nonatomic, copy) NSString *room_show_tag;

@property (nonatomic, copy) NSString *room_party_category_id;
@property (nonatomic, copy) NSString *party_tag_bg;

@property (nonatomic, copy) NSString *category_bg;

@property (nonatomic, copy) NSString *boss_avatar;


@end

NS_ASSUME_NONNULL_END
