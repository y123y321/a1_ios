



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class YZEConfigColorModel, YZEConfigUpdateModel,YZEUserBubbleModel;
@interface QYCLA_ConfigModel : NSObject
@property (nonatomic, copy) NSString *withdraw_min_money;
@property (nonatomic, copy) NSString *coin_name;
@property (nonatomic, copy) NSString *dot_name;

@property (nonatomic, copy) NSString *technician_coin_name;

@property (nonatomic, copy) NSString *search_key_words;


@property (nonatomic, copy) NSString *invite_view_show_flg;
@property (nonatomic, copy) NSString *user_change_nickname_interval_day;
@property (nonatomic, strong) NSArray <YZEConfigColorModel *> *rich_level_config;
@property (nonatomic, strong) NSArray <YZEConfigColorModel *> *charm_level_config;
@property (nonatomic, assign) CGFloat decorationAndAvatarScale;
@property (nonatomic, strong) YZEConfigUpdateModel *version;
@property (nonatomic, copy) NSString *examine_flg;
@property (nonatomic, copy) NSString *service_wechat;

@property (nonatomic, copy) NSArray <NSString *> *forbid_duration;

@property (nonatomic, copy) NSString *fans_group_privilege_level;

@property (nonatomic, copy) NSString *can_show_public_super;//为@"Y" 公屏超级礼物消息


@property (nonatomic, copy) NSString *redpacket_rate;//红包手续费费率
@property (nonatomic, copy) NSString *private_redpacket_rate;//红包手续费费率
@property (nonatomic, copy) NSString *mall_treasure_open;//为@"Y"装饰商场显示宝箱

@property (nonatomic, copy) NSString *customer_service_url;


@property (nonatomic, copy) NSString *show_activity_tab;


@end


@interface YZEConfigColorModel : NSObject
@property (nonatomic, copy) NSString *level;
@property (nonatomic, copy) NSString *exp;
@property (nonatomic, assign) NSInteger color_r;
@property (nonatomic, assign) NSInteger color_g;
@property (nonatomic, assign) NSInteger color_b;
@end

@interface YZEConfigUpdateModel : NSObject
@property (nonatomic, copy) NSString *app_version_content;
@property (nonatomic, copy) NSString *app_version_is_force;
@property (nonatomic, copy) NSString *app_version_name;
@property (nonatomic, copy) NSString *app_version_download_url;
@property (nonatomic, copy) NSString *app_version_create_time;
@property (nonatomic, copy) NSString *app_version_code;
@end

@interface QYCLA_VipConfigModel : NSObject

@property (nonatomic, copy) NSString *profile_svga;
@property (nonatomic, copy) NSString *online_svga;
@property (nonatomic, copy) NSString *h5_url;
@property (nonatomic, strong) YZEUserBubbleModel *bubble_info;


@property(nonatomic, copy) NSString *opinion_collection_url;
@property(nonatomic, copy) NSString *anchor_center_url;

@property(nonatomic, copy) NSString *ornament_source_prefix;

@end

NS_ASSUME_NONNULL_END
