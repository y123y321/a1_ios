
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NewMarketSkillList : NSObject

@property (nonatomic , copy) NSString              * skill_name;
@property (nonatomic , copy) NSString              * skill_icon;
@property (nonatomic , copy) NSString              * skill_icon_v2;
@property (nonatomic , copy) NSString              * skill_market_unit;
@property (nonatomic , copy) NSString              * skill_market_accompany;
@property (nonatomic , copy) NSString              * skill_icon_v3;
@property (nonatomic , copy) NSString              * skill_id;
@property (nonatomic , copy) NSString              * skill_market_coin;
@property (nonatomic , copy) NSString              * technician_id;

@property (nonatomic , copy) NSString              * selected;
@end


@interface QYCLA_SkillNewMarketInfoModel : NSObject

@property (nonatomic , copy) NSString              * rule_url;
@property (nonatomic , assign) NSInteger              market_user_duration;
@property (nonatomic , copy) NSArray<NewMarketSkillList *>              * list;
@property (nonatomic , copy) NSString              * market_user_desc;
@property (nonatomic , copy) NSString              * market_user_voice_url;
@property (nonatomic , copy) NSString              * market_user_status;

@end



@interface QYCLA_SkillNewMarketModel : NSObject

@property (nonatomic , copy) NSString              * market_user_voice_url;
@property (nonatomic , copy) NSString              * market_user_desc;
@property (nonatomic , copy) NSString              * user_birth;
@property (nonatomic , copy) NSString              * user_sound_type;
@property (nonatomic , copy) NSString              * market_user_duration;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSArray<NewMarketSkillList *>              * skill_list;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * user_online_flg;
@property (nonatomic , assign) NSInteger              sort;
@property (nonatomic , copy) NSString              * user_gender;

@property(nonatomic, strong) NSArray<UIView *> *skillView;

@end

NS_ASSUME_NONNULL_END
