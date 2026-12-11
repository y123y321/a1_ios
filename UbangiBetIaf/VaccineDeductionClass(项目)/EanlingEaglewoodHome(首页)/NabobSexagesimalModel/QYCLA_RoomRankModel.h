

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WQWRoomPKRankModel : NSObject
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * room_name;
@property (nonatomic ,copy)NSString * room_number;

@property (nonatomic ,copy)NSString * room_cover;
@property (nonatomic ,copy)NSString * room_cover_gif;
@property (nonatomic ,copy)NSString * score;
@property (nonatomic ,copy)NSString * pk_title;
@property (nonatomic ,copy)NSString * user_id;

@property (nonatomic ,copy)NSString * user_number;
@property (nonatomic ,copy)NSString * user_nickname;

@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * in_pk_flg;

@end


@interface WQWRoomPKInRankModel : NSObject

@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * room_name;
@property (nonatomic ,copy)NSString * room_cover;


@property (nonatomic ,copy)NSString * total_room_pk_value;
@property (nonatomic ,copy)NSString * accept_room_id;
@property (nonatomic ,copy)NSString * accept_room_name;
@property (nonatomic ,copy)NSString * accept_room_cover;
@property (nonatomic ,copy)NSString * accept_total_room_pk_value;

@end

@interface QYCLA_RoomRankModel : NSObject

@property (nonatomic ,copy)NSString * user_live_flg;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * live_price;
@property (nonatomic ,copy)NSString * user_avatar;

@property (nonatomic ,copy)NSString * room_cover;
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * room_name;
@property (nonatomic ,copy)NSString * party_price;

@property (nonatomic ,copy)NSString * live_status;
@property (nonatomic ,copy)NSString * rank_index;
@property (nonatomic ,copy)NSString * total_score;
@property (nonatomic ,copy)NSString * user_gender;


@end

NS_ASSUME_NONNULL_END
