



typedef NS_ENUM(NSInteger, YZELevelBaseType) {
    YZELevelBaseRich,
    YZELevelBaseCharm
};

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class YZELevelBaseRuleModel;
@interface QYCLA_LevelBaseModel : NSObject


@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_level;
@property (nonatomic, copy) NSString *rule_href;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, assign) NSInteger this_level_exp;
@property (nonatomic, assign) NSInteger next_level_exp;
@property (nonatomic, assign) NSInteger technician_coin_to_exp;


@property (nonatomic, assign) NSInteger user_exp;
@property (nonatomic, copy) NSString *dot_to_exp;
@property (nonatomic, copy) NSString *score_to_exp;
@property (nonatomic, copy) NSString *coin_to_exp;
@property (nonatomic, copy) NSString *to_exp;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, assign) YZELevelBaseType levelType;
@property (nonatomic, strong) NSArray <YZELevelBaseRuleModel *>*icon_rule;
@end


@interface YZELevelBaseRuleModel : NSObject
@property (nonatomic, copy) NSString *title;

@property (nonatomic, copy) NSString *icon;

@property (nonatomic, copy) NSString *value;
@property (nonatomic, copy) NSString *detail;
@property (nonatomic, strong) UIColor *detailColor;
@property (nonatomic, copy) NSString *imageName;
@end

NS_ASSUME_NONNULL_END
