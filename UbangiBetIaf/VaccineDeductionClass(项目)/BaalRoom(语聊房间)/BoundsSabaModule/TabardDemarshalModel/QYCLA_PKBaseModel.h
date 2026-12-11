
#import <Foundation/Foundation.h>

@class XZPkRoomSeatModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PKBaseModel : NSObject




@property (nonatomic, copy) NSString *success_room_id;



@property (nonatomic, copy) NSString *room_pk_id;



@property (nonatomic, copy) NSString *my_value;



@property (nonatomic, copy) NSString *pk_room_name;



@property (nonatomic, copy) NSString *pk_room_cover;



@property (nonatomic, copy) NSString *room_id;



@property (nonatomic, copy) NSString *pk_room_follow_flg;



@property (nonatomic, assign) NSInteger room_pk_step;



@property (nonatomic, copy) NSString *pk_value;



@property (nonatomic, copy) NSString *pk_room_id;



@property (nonatomic, strong) NSArray <XZPkRoomSeatModel *> *pk_room_seat;



@property (nonatomic, assign) NSInteger pk_duration;



@property (nonatomic, copy) NSString *room_pk_cut_short_room_id;



@property (nonatomic, copy) NSString *pk_skip_flg;



@property (nonatomic, copy) NSString *pk_voice_flg;




@property (nonatomic, assign) BOOL isMidway;

@property (nonatomic, strong) NSArray *room_three_avatar;
@property (nonatomic, strong) NSArray *pk_room_three_avatar;




@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *pk_user_nickname;
@property (nonatomic, copy) NSString *pk_user_avatar;
@property (nonatomic, copy) NSString *pk_live_status;

@end


@interface XZPkRoomSeatModel : NSObject




@property (nonatomic, copy) NSString *user_avatar_frame;



@property (nonatomic, copy) NSString *user_id;



@property (nonatomic, copy) NSString *user_frame_source;



@property (nonatomic, copy) NSString *room_seat_voice_flg;



@property (nonatomic, copy) NSString *room_seat_heart_stat_start;



@property (nonatomic, copy) NSString *room_seat_heart_change_time;



@property (nonatomic, copy) NSString *user_gender;



@property (nonatomic, copy) NSString *room_seat_heart_value;



@property (nonatomic, copy) NSString *room_seat_like_number;



@property (nonatomic, copy) NSString *user_nickname;



@property (nonatomic, copy) NSString *user_sound_wave_source;



@property (nonatomic, copy) NSString *room_seat_open_flg;



@property (nonatomic, copy) NSString *user_avatar;



@property (nonatomic, copy) NSString *room_seat_number;



@property (nonatomic, copy) NSString *room_seat_count_down_duration;

@end

NS_ASSUME_NONNULL_END
