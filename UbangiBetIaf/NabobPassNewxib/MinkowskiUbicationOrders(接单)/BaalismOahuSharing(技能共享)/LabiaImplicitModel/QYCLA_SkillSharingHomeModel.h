

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class UserSkillAudioModel;


@interface YZESkillSharingHomeCategoryModel : NSObject
@property (nonatomic ,copy)NSString * skill_name;
@property (nonatomic ,copy)NSString * skill_id;
@property (nonatomic ,copy)NSString * skill_icon;
@end

@interface YZESkillSharingAllCategoryDetailModel : NSObject
@property (nonatomic ,copy)NSString * name;
@property (nonatomic ,copy)NSArray<YZESkillSharingHomeCategoryModel *> * detail;
@end

@interface YZESkillSharingAllCategoryModel : NSObject
@property (nonatomic ,copy)NSString * online_user_number;
@property (nonatomic ,copy)NSString * fast_order_room_id; 
@property (nonatomic ,copy)NSArray<YZESkillSharingAllCategoryDetailModel *> * list;
@end

@interface QYCLA_SkillSharingHomeModel : NSObject
@property (nonatomic ,copy)NSString * technician_show_avatar;

@property (nonatomic ,copy)NSString * online_user_number;
@property (nonatomic ,copy)NSString * recommend_room_id;
@property (nonatomic ,copy)NSString * fast_order_room_id; 
@property (nonatomic ,copy)NSArray<YZESkillSharingHomeCategoryModel *> * list;
@end


@interface YZESkillSharingCategoryFilterCondition: NSObject
@property (nonatomic ,assign)NSInteger  min;
@property (nonatomic ,assign)NSInteger  max;


@property (nonatomic , copy) NSString              * technician_level_name;
@property (nonatomic , copy) NSString              * technician_level_exp;
@property (nonatomic , copy) NSString              * technician_level_radio;
@property (nonatomic , copy) NSString              * technician_level_level;
@property (nonatomic , copy) NSString              * technician_level_continue_radio;
@end


@interface YZESkillSharingEvaluateTitleModel : NSObject
@property (nonatomic ,copy)NSString * technician_evaluate_title_name;
@property (nonatomic ,copy)NSString * title_number;
@end

@interface YZESkillSharingCategoryUserModel : NSObject

@property (nonatomic ,copy)NSString * skill_unit;
@property (nonatomic ,copy)NSString * skill_coin;
@property (nonatomic ,copy)NSString * accompany_type;

@property (nonatomic ,copy)NSString * skill_single_unit;
@property (nonatomic ,copy)NSString * technician_intro;
@property (nonatomic ,copy)NSString * skill_name;
@property (nonatomic ,copy)NSString * technician_voice_intro;
@property (nonatomic ,copy)NSString * technician_id;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * technician_coin;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * technician_voice_duration;
@property (nonatomic ,copy)NSString * user_city;
@property (nonatomic ,copy)NSString * user_gender;
@property (nonatomic ,copy)NSString * technician_title;
@property (nonatomic ,copy)NSString * user_avatar_frame;
@property (nonatomic ,copy)NSString * technician_screenshot;
@property (nonatomic ,copy)NSString * technician_order_number;
@property (nonatomic ,copy)NSString * user_follow_flg;
@property (nonatomic ,assign)NSInteger  evaluate_count;
@property (nonatomic ,copy)NSString * technician_score;
@property (nonatomic ,copy)NSString * user_online_flg;
@property (nonatomic ,copy)NSString * technician_cover;
@property (nonatomic ,copy)NSString * skill_icon;

@property (nonatomic ,copy)NSString * praise;

@property (nonatomic ,copy)NSArray<YZESkillSharingEvaluateTitleModel *> * evaluate_title_list;


@property (nonatomic ,copy)NSString * technician_skill_id;
@property (nonatomic ,copy)NSString * user_enter_room_id;
@property (nonatomic ,copy)NSString * user_enter_room_show_flg;


@property (nonatomic ,copy)NSString * user_charm_level;
@property (nonatomic ,copy)NSString * user_rich_level;

@property (nonatomic ,copy)NSString * user_nobility_source;
@property (nonatomic ,copy)NSString * user_birth;

@property (nonatomic ,copy)NSString *  user_image;
@property (nonatomic ,copy)NSArray <NSString *> * userImageArr;

@property (nonatomic ,copy)NSString *  say_hi_stay_duration;

@property (nonatomic ,copy)NSString *  technician_skill_tags;


@property (nonatomic , copy) NSString              * technician_user_new_flg;
@property (nonatomic , copy) NSString              * technician_user_five_response;
@property (nonatomic , assign) NSInteger              sort_score;
@property (nonatomic , copy) NSString              * show_flg;

@property (nonatomic , copy) NSString              * technician_level;
@property (nonatomic , copy) NSString              * user_intro;
@property (nonatomic , copy) NSString              * light_show_name;
@property (nonatomic , copy) NSString              * room_id;
@property (nonatomic , copy) NSString              * min_price;

@property (nonatomic , copy) NSString              * user_sound_type;
@property (nonatomic , copy) NSString              * user_voice_intro;
@property (nonatomic , copy) NSString              * user_voice_intro_duration;

@property (nonatomic , strong) UserSkillAudioModel              *skillAudioModel;

@end


@interface YZESkillSharingCategoryUserEvaluateModel: NSObject
@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * technician_evaluate_images;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * technician_evaluate_anonymous_flg;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * technician_evaluate_create_time;
@property (nonatomic ,copy)NSString * technician_evaluate_title;
@property (nonatomic ,copy)NSString * technician_evaluate_score;
@property (nonatomic ,copy)NSString * technician_evaluate_content;

@property (nonatomic ,assign)BOOL expand;
@end





NS_ASSUME_NONNULL_END
