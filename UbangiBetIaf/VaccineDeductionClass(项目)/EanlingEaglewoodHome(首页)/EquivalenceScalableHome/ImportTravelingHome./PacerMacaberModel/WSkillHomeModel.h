
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


typedef enum : NSUInteger {
    kHomeHeadClickSkill,
    kHomeHeadClickSkillNewMarket,
    kHomeHeadClickMatch,
    kHomeHeadClickMoreParty,
    kHomeHeadClickMoreLive,

    kHomeHeadClickPushRoomByRoomID,
    kHomeHeadClickPushRoom,
    kHomeHeadClickPushUserPage,
    kHomeHeadClickCallNewOrder,
    
    kHomeHeadClickCallXDLM,

} kHomeHeadClickType;

@interface WSkillHomeCategoryModel : NSObject
@property (nonatomic , copy) NSString              * skill_detail_bg_color;
@property (nonatomic , copy) NSString              * skill_detail_img;
@property (nonatomic , copy) NSString              * skill_name;
@property (nonatomic , copy) NSString              * skill_text_color;
@property (nonatomic , copy) NSString              * skill_text_detail;

@property (nonatomic , copy) NSString              * skill_slogan;
@property (nonatomic , copy) NSString              * skill_icon_v2;
@property (nonatomic , copy) NSString              * skill_index_position;
@property (nonatomic , copy) NSString              * skill_icon_v3;
@property (nonatomic , copy) NSString              * skill_id;
@property (nonatomic , copy) NSString              * technician_id;
@property (nonatomic , copy) NSString              * skill_tags;
@property (nonatomic , copy) NSString              * skill_requirement;
@property (nonatomic , copy) NSString              * skill_diagram;
@property (nonatomic , copy) NSString              * skill_image_required_flg;

@property (nonatomic , copy) NSString              * certification_flg;

@property (nonatomic , copy) NSString              * skill_intro;
@property (nonatomic , copy) NSString              * technician_open_flg;

@property (nonatomic , copy) NSString              * is_heartbeat_skill;


@property(nonatomic, assign) BOOL isSelect;
@end


@interface WSkillHomeRoomModel : NSObject
@property (nonatomic , copy) NSString              * room_cover;
@property (nonatomic , copy) NSString              * room_id;
@property (nonatomic , copy) NSString              * room_name;
@property (nonatomic , copy) NSString              * slogan;
@end


@interface WSkillHomeModel : NSObject

@property (nonatomic , copy) NSString              * skill_detail_bg_color;
@property (nonatomic , copy) NSString              * slogan;
@property (nonatomic , copy) NSString              * page_id;
@property (nonatomic , assign) NSInteger              position;
@property (nonatomic , copy) NSString              * text_color;
@property (nonatomic , copy) NSString              * target_type;
@property (nonatomic , copy) NSString              * title_name;
@property (nonatomic , copy) NSString              * icon_v3;
@property (nonatomic , copy) NSString              * icon_v2;
@property (nonatomic , copy) NSString              * target_id;
@property (nonatomic , copy) NSString              * skill_tags;
@property (nonatomic ,copy)NSArray<WSkillHomeRoomModel *> * room_list;

@end


@interface WSkillTechnicianUserModel : NSObject

@property (nonatomic , copy) NSString              * user_rich_level;
@property (nonatomic , copy) NSString              * user_birth;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_nobility_source;
@property (nonatomic , copy) NSString              * user_intro;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_charm_level;
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * user_create_time;
@property (nonatomic , copy) NSString              * user_nobility_level;
@property (nonatomic , copy) NSString              * user_nobility_flg;
@property (nonatomic , copy) NSString              * user_gender;
@property (nonatomic , copy) NSString              * user_online_flg;


@property (nonatomic , copy) NSString              * total_technician_coin;
@property (nonatomic , copy) NSString              * total_order_times;
@property (nonatomic , copy) NSString              * say_hi_can_flg;
@property (nonatomic , copy) NSString              * user_logout_time;


@end





@interface WSkillCallSkillUnitModel :NSObject
@property (nonatomic , copy) NSString              * skill_unit_id;
@property (nonatomic , copy) NSString              * skill_unit_skill_id;
@property (nonatomic , copy) NSString              * skill_unit_name;

@end

@interface WSkillCallSkillPriceModel :NSObject
@property (nonatomic , copy) NSString              * skill_price_id;
@property (nonatomic , copy) NSString              * skill_price;
@property (nonatomic , copy) NSString              * accompany_type;
@property (nonatomic , copy) NSString              * skill_id;
@property (nonatomic , copy) NSString              * skill_unit_id;
@property (nonatomic , copy) NSString              * technician_level;

@end


@interface WSkillCallSkillModel :NSObject
@property (nonatomic , copy) NSArray<WSkillCallSkillUnitModel *>              * skill_unit;
@property (nonatomic , copy) NSString              * skill_name;
@property (nonatomic , copy) NSString              * skill_slogan;
@property (nonatomic , copy) NSArray<WSkillCallSkillPriceModel *>              * skill_price;
@property (nonatomic , copy) NSArray              * skill_accompany_type;
@property (nonatomic , copy) NSString              * skill_icon_v3;
@property (nonatomic , copy) NSString              * skill_id;
@property(nonatomic, assign) BOOL isSelect;
@end

@interface WSkillCallLevelModel :NSObject
@property (nonatomic , copy) NSString              * technician_level_name;
@property (nonatomic , copy) NSString              * technician_level_level;

@end

@interface WSkillCallEaysModel :NSObject
@property (nonatomic , copy) NSArray<NSString *>              * gender;
@property (nonatomic , copy) NSArray<WSkillCallSkillModel *>              * skill;
@property (nonatomic , copy) NSArray<NSString *>              * wish_tag;
@property (nonatomic , copy) NSArray<WSkillCallLevelModel *>              * level;
@property (nonatomic , copy) NSString              * user_coin;

@end


@interface WSkillCallWaitModel :NSObject

@property(nonatomic, assign) NSInteger    wait_accept_duration;
@property(nonatomic, assign) NSInteger    wait_confirm_duration;
@property (nonatomic , copy) NSString              * user_release_order_id;

@end



NS_ASSUME_NONNULL_END
