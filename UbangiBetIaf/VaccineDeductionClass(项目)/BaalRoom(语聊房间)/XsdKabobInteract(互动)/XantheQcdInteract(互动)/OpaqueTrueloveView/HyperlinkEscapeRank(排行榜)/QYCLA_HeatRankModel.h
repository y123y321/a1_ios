

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class XZHeatRoomInfo;

@interface QYCLA_HeatRankModel : NSObject

@property (assign, nonatomic) NSInteger index;

@property (copy, nonatomic) NSString *rank_time;

@property (copy, nonatomic) NSString *rule_href;

@property (strong, nonatomic) XZHeatRoomInfo *room_info;

@property (strong, nonatomic) NSArray<XZHeatRoomInfo *> *list;

@property (copy, nonatomic) NSString *room_rank;
@property (copy, nonatomic) NSString *range;

@end

@interface XZHeatRoomInfo : NSObject
@property (copy, nonatomic) NSString *room_hot_value;


@property (copy, nonatomic) NSString *room_name;
@property (copy, nonatomic) NSString *room_cover;
@property (copy, nonatomic) NSString *room_online_count;
@property (copy, nonatomic) NSString *hot_value;
@property (copy, nonatomic) NSString *change_number;
@property (copy, nonatomic) NSString *rank_index;

@property (copy, nonatomic) NSString *room_id;
@property (copy, nonatomic) NSString *room_hot_rank_total_value;
@property (copy, nonatomic) NSString *room_hot_rank_online_value;

@property (copy, nonatomic) NSString *user_avatar;
@property (copy, nonatomic) NSString *user_id;
@property (copy, nonatomic) NSString *user_nickname;

@property (copy, nonatomic) NSString *room_user_nickname;
@property (copy, nonatomic) NSString *room_user_avatar;


@property (strong, nonatomic) UIColor *textColor;
@property (copy, nonatomic) NSString *imgName;

@property (assign, nonatomic) BOOL isSelfRoom;

@property (copy, nonatomic) NSString *party_price;

@property (copy, nonatomic) NSString *last_party_price;
@end




NS_ASSUME_NONNULL_END
