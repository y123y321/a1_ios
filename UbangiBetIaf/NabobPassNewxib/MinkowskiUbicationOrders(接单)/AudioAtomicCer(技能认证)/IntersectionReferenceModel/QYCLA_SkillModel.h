

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class XZTechnicianUserLevelModel;


@interface XZSkillMyBossInfoModel: NSObject

@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * order_user_id;
@property (nonatomic , copy) NSString              * total_coin;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_gender;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * order_num;

@end

@interface XZSkillMyInfoModel: NSObject



@property (nonatomic , copy) NSArray<NSDictionary *>              * url_list;

@property (nonatomic, assign) float today_dot;



@property (nonatomic, copy) NSString *total_order_number;



@property (nonatomic, copy) NSString *rule_href;



@property (nonatomic, assign) float week_dot;



@property (nonatomic, assign) float last_week_dot;

@property (nonatomic, copy) NSString *total_service;
@property (nonatomic, copy) NSString *week_service;
@property (nonatomic, copy) NSString *week_add;



@property (nonatomic, copy) NSString *total_user_number;



@property (nonatomic, assign) float user_technician_total_dot;



@property (nonatomic, strong) XZTechnicianUserLevelModel *technician_user_level;






@property (nonatomic, copy) NSString *technician_task_number;



@property (nonatomic, copy) NSString *technician_task_name;



@property (nonatomic, copy) NSString *technician_task_status;



@property (nonatomic, copy) NSString *itemId;



@property (nonatomic, copy) NSString *technician_task_reward;



@property (nonatomic, copy) NSString *technician_task_complete_number;
@property (nonatomic, copy) NSString *technician_task_desc;


@end




@interface XZSkillDetailModel : NSObject

@property (strong, nonatomic) NSString *technician_coin;
@property (strong, nonatomic) NSString *skill_id;

@property (strong, nonatomic) NSString *skill_name;

@property (strong, nonatomic) NSString *skill_icon;

@property (strong, nonatomic) NSString *skill_requirement;

@property (strong, nonatomic) NSString *certification_flg;

@property (strong, nonatomic) NSString *certification_info;

@property (strong, nonatomic) NSString *skill_single_unit;

@property (strong, nonatomic) NSString *accept_minute;

@property (strong, nonatomic) NSString *skill_diagram;
@property (strong, nonatomic) NSString *skill_subtitle_notice;
@property (strong, nonatomic) NSString *skill_subtitle;
@property (strong, nonatomic) NSString *skill_tags;
@property (strong, nonatomic) NSString *skill_image_required_flg;

@end


@interface QYCLA_SkillModel : NSObject

@property (strong, nonatomic) NSString *name;

@property (strong, nonatomic) NSArray<XZSkillDetailModel *> *detail;

@property (assign, nonatomic) NSInteger h;





@property (strong, nonatomic) NSString *screenshot;

@property (strong, nonatomic) NSString *cover;

@property (strong, nonatomic) NSString *voice;

@property (strong, nonatomic) NSString *voice_duration;

@property (strong, nonatomic) NSString *intro;

@property (strong, nonatomic) NSString *skill_id;

@property (strong, nonatomic) NSString *service_info;


@property (strong, nonatomic) NSString *title;

@property (assign, nonatomic) BOOL isSeleted;

@property (strong, nonatomic) NSString *skill_name;
@property (strong, nonatomic) NSString *skill_tags;
@property (strong, nonatomic) NSString *tags;

@property (strong, nonatomic) NSString *subtitle;


@end


@interface XZSkillMangerModel : NSObject
@property (copy, nonatomic) NSString *is_heartbeat_skill;


@property (copy, nonatomic) NSString *technician_update_status;
@property (copy, nonatomic) NSString *technician_coin;
@property (copy, nonatomic) NSString *technician_voice_intro;
@property (copy, nonatomic) NSString *technician_voice_duration;
@property (copy, nonatomic) NSString *technician_intro;

@property (copy, nonatomic) NSString *technician_service_info;

@property (copy, nonatomic) NSString *technician_cover;

@property (copy, nonatomic) NSString *technician_screenshot;
@property (copy, nonatomic) NSString *skill_name;
@property (copy, nonatomic) NSString *skill_single_unit;

@property (strong, nonatomic) NSString *skill_price;

@property (copy, nonatomic) NSString *technician_title;
@property (copy, nonatomic) NSString *skill_subtitle;


@property (strong, nonatomic) NSArray<XZSkillMangerModel *> *skill_price_list;

@property (assign, nonatomic) BOOL isEdit;

@property (assign, nonatomic) BOOL isSeleted;

@property (strong, nonatomic) NSArray<NSDictionary *> *skill_tags;

@end



@interface XZTechnicianUserLevelModel : NSObject




@property (nonatomic, copy) NSString *technician_user_level;



@property (nonatomic, copy) NSString *technician_level_exp;



@property (nonatomic, copy) NSString *technician_level_name;



@property (nonatomic, copy) NSString *technician_user_exp;

@property (nonatomic, copy) NSString *technician_level_level;

@property (nonatomic, copy) NSString *icon;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *value;

@end
@interface XZTechnicianUserLevelTaskModel : NSObject

@property (nonatomic , copy) NSString              * my_score;
@property (nonatomic , copy) NSString              * name;
@property (nonatomic , copy) NSString              * desc;
@property (nonatomic , copy) NSString              * level_score;
@end



@interface XZTechnicianTaskRankModel : NSObject

@property (nonatomic , copy) NSString              * total_dot;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_number;
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * ranking;
@property (nonatomic , copy) NSString              * user_nickname;
@end


NS_ASSUME_NONNULL_END
