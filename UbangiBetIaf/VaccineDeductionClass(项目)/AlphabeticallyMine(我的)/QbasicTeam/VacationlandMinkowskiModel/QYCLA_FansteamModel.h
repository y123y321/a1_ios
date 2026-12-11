
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


@interface WQWFansteamSignGiftModel :NSObject

@property (nonatomic , assign) NSInteger              gift_number;
@property (nonatomic , copy) NSString              * gift_name;
@property (nonatomic , copy) NSString              * gift_logo;
@property (nonatomic , copy) NSString              * user_coin;
@property (nonatomic , copy) NSString              * need_sign_in;


@end

@interface WQWFansteamSignListModel :NSObject

@property (nonatomic , assign) NSInteger              sign_in_time;
@property (nonatomic , copy) NSString              * gift_number;
@property (nonatomic , copy) NSString              * sign_in_flg;
@property (nonatomic , copy) NSString              * sign_in_index;

@end

@interface WQWFansteamSignModel :NSObject
@property (nonatomic , copy) NSString              * today_sign_flg;
@property (nonatomic , copy) NSString              * need_sign_in;
@property (nonatomic , copy) NSString              * today_index;
@property (nonatomic , copy) NSArray<WQWFansteamSignListModel *>              * list;
@property (nonatomic , assign) NSInteger              sign_in_coin;
@end




@interface WQWFansteamInfoModel :NSObject
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * fans_group_show;
@property (nonatomic , copy) NSString              * can_edit_name;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , assign) NSInteger              join_need_coin;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , assign) NSInteger              fans_total_number;
@property (nonatomic , copy) NSString              * group_name;
@property (nonatomic , copy) NSString              * my_exists_flg;

@end

@interface WQWFansListModel :NSObject
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * group_name;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_group_level;
@property (nonatomic , copy) NSString              * fans_value;

@end

@interface WQWFansteamRankModel : NSObject

@property (nonatomic , copy) NSArray<WQWFansListModel *>              * list;
@property (nonatomic , copy) NSString              * my_exists_flg;
@property (nonatomic , copy) NSString              * my_rank;
@property (nonatomic , copy) NSString              * my_value;
@property (nonatomic , copy) NSString              * fans_group_show;
@property (nonatomic , copy) NSString              * my_show;
@property (nonatomic , copy) NSString              * my_level;

@end


@interface QYCLA_FansteamModel : NSObject

@property (nonatomic , strong) WQWFansteamInfoModel              * group_info;
@property (nonatomic , copy) NSArray<WQWFansListModel *>              * list;
@property (nonatomic , copy) NSString              * fans_group_desc_url;
@property (nonatomic , copy) NSString              * user_coin;

@end

NS_ASSUME_NONNULL_END
