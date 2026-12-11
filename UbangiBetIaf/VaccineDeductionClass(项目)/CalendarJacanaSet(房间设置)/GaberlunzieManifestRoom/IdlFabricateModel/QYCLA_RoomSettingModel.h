



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


@interface YZELiveSettingCategoryModel: NSObject
@property (nonatomic ,copy)NSString * category_name;
@property (nonatomic ,copy)NSString * category_id;
@property (nonatomic ,copy)NSArray<NSString *> * category_title_list;
@end

@interface QYCLA_RoomSettingBackgroundModel: NSObject
@property (nonatomic , copy) NSString              * room_background_source;
@property (nonatomic , copy) NSString              * selected;
@property (nonatomic , copy) NSString              * room_background_id;
@property (nonatomic , copy) NSString              * room_background_url;
@property (nonatomic , copy) NSString              * room_background_name;
@property (nonatomic , copy) NSString              * room_categorys;

@property (nonatomic , assign) BOOL              isAdd;

@end

@interface QYCLA_RoomSettingModel : NSObject

@property (nonatomic ,copy)NSArray<QYCLA_RoomSettingBackgroundModel *> * room_background_list;

@property (nonatomic, assign) BOOL isRequest;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *room_number;
@property (nonatomic, copy) NSString *room_name;
@property (nonatomic, copy) NSString *room_cover;
@property (nonatomic, copy) NSString *room_background;

@property (nonatomic, copy) NSString *room_background_image;


@property (nonatomic, copy) NSString *room_origin_background;
@property (nonatomic, copy) NSString *room_auth_flg;
@property (nonatomic, copy) NSString *room_live_model;
@property (nonatomic, copy) NSString *room_open_flg;
@property (nonatomic, copy) NSString *room_category;
@property (nonatomic, copy) NSString *room_origin_category;
@property (nonatomic, copy) NSString *room_code;
@property (nonatomic, copy) NSString *owner_role_flg;
@property (nonatomic, assign) YZEUserRoleType roleType;
@property (nonatomic, copy) NSString *room_heart_stat_open_flg;
@property (nonatomic, copy) NSString *room_forbidden_flg;
@property (nonatomic, copy) NSString *room_cover_check_image;
@property (nonatomic, copy) NSString *room_cover_check_status;


@property (nonatomic ,copy)NSArray<YZELiveSettingCategoryModel *> * live_category;
@property (nonatomic, copy) NSString *room_notice_word;

@property (nonatomic, copy) NSString *room_offline_mode_flg;


@end

NS_ASSUME_NONNULL_END
