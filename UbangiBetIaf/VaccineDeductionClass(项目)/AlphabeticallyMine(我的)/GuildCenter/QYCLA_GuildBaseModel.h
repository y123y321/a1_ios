
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN



@interface QYCLA_GuildRoomEarningModel :NSObject

@property (nonatomic , copy) NSString              * room_name;
@property (nonatomic , copy) NSString              * room_week_coin;
@property (nonatomic , copy) NSString              * room_last_week_coin;
@property (nonatomic , copy) NSString              * cattle_week_coin;
@property (nonatomic , copy) NSString              * cattle_last_week_coin;

@property (nonatomic , copy) NSString              * room_number;
@property (nonatomic , copy) NSArray<NSDictionary *>              * room_days_coin_list;
@end


@interface Organization_user_list :NSObject
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * is_leader;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_gender;
@property (nonatomic , copy) NSString              * user_number;
@property (nonatomic , copy) NSString              * user_nickname;

@property (nonatomic , copy) NSString              * user_role;
@property (nonatomic , copy) NSString              * is_show_red_envelope_role;
@property (nonatomic , copy) NSString              * enable_admin;

@property(nonatomic, copy) NSString *log_id;
@property(nonatomic, copy) NSString *status;
@property(nonatomic, copy) NSString *exit_organization_log_create_time;
@property(nonatomic, copy) NSString *organization_red_envelope_flag;

@end

@interface Organization_room_list :NSObject
@property (nonatomic , copy) NSString              * room_number;
@property (nonatomic , copy) NSString              * room_cover;
@property (nonatomic , copy) NSString              * room_auth_flg;
@property (nonatomic , copy) NSString              * room_name;
@property (nonatomic , copy) NSString              * room_id;
@property (nonatomic , copy) NSString              * room_cover_gif;
@property (nonatomic , copy) NSString              * room_open_flg;

@end

@interface QYCLA_GuildUrlModel :NSObject
@property (nonatomic , copy) NSString              * organization_boot_url;
@property (nonatomic , copy) NSString              * apply_for_create_url;
@property (nonatomic , copy) NSString              * organization_power_url;

@end

@interface QYCLA_GuildDetailModel :NSObject
@property (nonatomic , copy) NSString              * organization_level;
@property (nonatomic , copy) NSString              * organization_id;
@property (nonatomic , copy) NSString              * organization_user_id;
@property (nonatomic , copy) NSString              * organization_manifesto;
@property (nonatomic , copy) NSString              * organization_create_time;
@property (nonatomic , copy) NSString              * organization_name;
@property (nonatomic , copy) NSArray<Organization_user_list *>              * organization_user_list;
@property (nonatomic , copy) NSArray<Organization_room_list *>              * organization_room_list;
@property (nonatomic , copy) NSString              * apply_for_status;
@property (nonatomic , copy) NSString              * organization_level_icon;
@property (nonatomic , copy) NSString              * organization_cover;

@property (nonatomic , copy) NSString              * organization_user_role;

@property (nonatomic , copy) NSString              * nian_du_corner_marker;

@property (nonatomic , copy) NSString              * is_show_admin_role;

@property (nonatomic , assign) NSInteger              score;



@property (nonatomic , assign) NSInteger              exit_pay_coin;
@property (nonatomic , copy) NSString              * exit_desc;

@property (nonatomic , copy) NSDictionary              * subscript;



@end





@interface QYCLA_GuildBaseModel : NSObject

@end

NS_ASSUME_NONNULL_END

