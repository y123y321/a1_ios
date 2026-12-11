
#import <Foundation/Foundation.h>

#define KBtwTool  [QYCLA_WHPBtwMgrModel sharedInstance]

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    WHPBtwQL = 0,
    WHPBtwZY,
    WHPBtwGM,
    WHPBtwXD,
    WHPBtwXGB
} WHPBtwEnum;


@class QYCLA_WHPBtwInfoModel;
@interface QYCLA_WHPBtwMgrModel : NSObject

+ (instancetype)sharedInstance;



- (WHPBtwEnum)backTypeByID:(NSString *)sid;

- (void)btwShowJCView:(QYCLA_WHPBtwInfoModel *)model :(void(^)(void))sucBlock;

- (void)btwShowEditView:(QYCLA_WHPBtwInfoModel *)model :(void(^)(NSString *dec))sucBlock;

- (void)pushSpace:(NSString *)btwID;
- (void)pushRule;

@property (nonatomic , copy) NSString              * rule_url;
@property (nonatomic , copy) NSString              * space_url;
@property (nonatomic , copy) NSString              * has_relation;

@end


@interface QYCLA_WHPBtwCategoryModel : NSObject

@property (nonatomic , copy) NSString              * intimacy_category_gender;
@property (nonatomic , copy) NSString              * intimacy_category_name;
@property (nonatomic , copy) NSString              * intimacy_category_icon_3;
@property (nonatomic , copy) NSString              * intimacy_category_declaration;
@property (nonatomic , copy) NSString              * error_msg;
@property (nonatomic , copy) NSString              * intimacy_category_id;
@property (nonatomic , copy) NSString              * intimacy_category_seat_url;
@property (nonatomic , copy) NSString              * intimacy_category_num;
@property (nonatomic , copy) NSString              * intimacy_category_create_time;
@property (nonatomic , copy) NSString              * intimacy_category_icon_1;
@property (nonatomic , copy) NSString              * intimacy_category_price;
@property (nonatomic , copy) NSString              * intimacy_category_status;
@property (nonatomic , copy) NSString              * intimacy_category_enter_room_url;
@property (nonatomic , copy) NSString              * intimacy_category_update_time;
@property (nonatomic , copy) NSString              * intimacy_category_icon_2;
@property (nonatomic , copy) NSString              * intimacy_category_intimacy_sort;
@property (nonatomic , copy) NSString              * intimacy_category_space_bg;


@property (nonatomic , copy) NSString              * intimacy_category_avatar;
@property (nonatomic , copy) NSString              * intimacy_category_text_color;
@property (nonatomic , copy) NSString              * intimacy_category_bg_color;


@property (nonatomic , assign) WHPBtwEnum type;

@end


@interface QYCLA_WHPBtwInfoModel : NSObject

@property (nonatomic , copy) NSString              * user_level;
@property (nonatomic , copy) NSString              * intimacy_category_name;
@property (nonatomic , copy) NSString              * user_intimacy_declaration;
@property (nonatomic , copy) NSString              * user_intimacy_intimacy_value;
@property (nonatomic , copy) NSString              * build_duration;
@property (nonatomic , copy) NSString              * user_intimacy_create_time;
@property (nonatomic , copy) NSString              * intimacy_category_id;
@property (nonatomic , copy) NSString              * upgrade_progress;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_exp;
@property (nonatomic , copy) NSString              * user_intimacy_category_id;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_intimacy_to_user_id;
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * level_exp_start;
@property (nonatomic , copy) NSString              * user_intimacy_user_id;
@property (nonatomic , copy) NSString              * level_exp_end;
@property (nonatomic , copy) NSString              * sort;
@property (nonatomic , copy) NSString              * user_intimacy_id;


@property (nonatomic , copy) NSString              * intimacy_category_avatar;
@property (nonatomic , copy) NSString              * intimacy_category_text_color;
@property (nonatomic , copy) NSString              * intimacy_category_bg_color;

@property (nonatomic , copy) NSString              * build_day_duration;
@property (nonatomic , copy) NSString              * build_hour_duration;


@property (nonatomic , assign) WHPBtwEnum type;

@end



@interface QYCLA_WHPBtwOnseatInfoModel : NSObject

@property (nonatomic , copy) NSString              * seat_source;
@property (nonatomic , copy) NSString              * to_user_nickname;
@property (nonatomic , copy) NSString              * to_user_avatar;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_avatar;

@property (nonatomic , copy) NSString              * text;

@end

NS_ASSUME_NONNULL_END
