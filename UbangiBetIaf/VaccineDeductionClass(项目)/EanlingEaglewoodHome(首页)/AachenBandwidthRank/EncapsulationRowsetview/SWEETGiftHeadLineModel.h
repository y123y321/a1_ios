
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SWEETAllNoticeConfigModel : NSObject

@property (nonatomic , copy) NSString              * limit;
@property (nonatomic , copy) NSString              * incr;
@property (nonatomic , copy) NSString              * current_price;
@property (nonatomic , copy) NSString              * unit_price;
@property (nonatomic , copy) NSArray<NSDictionary *>              * desc;
@property (nonatomic , copy) NSString              * user_coin;

@property (nonatomic , copy) NSString              * broadcast_coupon;
@property (nonatomic , copy) NSString              * total_broadcast_coupon;
@end

@interface SWEETAllNoticeModel : NSObject


@property (nonatomic , copy) NSString              * is_last_month_super_user;

@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * content;
@property (nonatomic , copy) NSString              * broadcast_id;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_gender;
@property (nonatomic , copy) NSString              * room_id;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_number;
@property (nonatomic , copy) NSString              * coin;


@property (nonatomic , copy) NSString              * send_time;
@property (nonatomic , copy) NSString              * remove_time;
@property (nonatomic , copy) NSString              * duration;
@property (nonatomic , copy) NSString              * protection_duration;

@end

@interface SWEETGiftHeadLineModel : NSObject

@property (nonatomic ,copy)NSString * get_user_id;
@property (nonatomic ,copy)NSString * gift_id;
@property (nonatomic ,copy)NSString * gift_number;
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * send_user_id;
@property (nonatomic ,copy)NSString * gift_top_msg_create_time;
@property (nonatomic ,copy)NSString * get_user_number;
@property (nonatomic ,copy)NSString * send_user_avatar;
@property (nonatomic ,copy)NSString * send_user_number;
@property (nonatomic ,copy)NSString * send_user_nickname;
@property (nonatomic ,copy)NSString * get_user_nickname;
@property (nonatomic ,copy)NSString * get_user_avatar;
@property (nonatomic ,copy)NSString * gift_coin;
@property (nonatomic ,copy)NSString * send_gift_text;
@property (nonatomic ,copy)NSString * gift_logo;
@property (nonatomic ,copy)NSString * gift_name;
@property (nonatomic ,copy)NSString * gift_total_coin;

@end

NS_ASSUME_NONNULL_END
