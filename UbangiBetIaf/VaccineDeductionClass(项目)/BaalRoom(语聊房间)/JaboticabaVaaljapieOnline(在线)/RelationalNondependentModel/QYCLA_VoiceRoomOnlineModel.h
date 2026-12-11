



#import "QYCLA_UserRelationBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomOnlineModel : QYCLA_UserRelationBaseModel

//@property (nonatomic, copy) NSString *cp_flg;

@property (nonatomic, copy) NSString *user_on_room_flg;
@property (nonatomic, copy) NSString *room_user_chat_forbidden_flg;
@property (nonatomic, assign) BOOL is_chat_forbidden;
@property (nonatomic, copy) NSString *room_black_flg;
@property (nonatomic, copy) NSString *room_seat_number;
@property (nonatomic, copy) NSString *room_seat_flg;

@property (nonatomic, copy) NSString *follow_flg;



@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *user_sound_wave_source;

//
//@property (nonatomic, copy) NSString *cp_user_id;
//@property (nonatomic, copy) NSString *cp_user_avatar;
//@property (nonatomic, copy) NSString *cp_user_name;
//@property (nonatomic, copy) NSString *cp_user_rich_level;
//@property (nonatomic, copy) NSString *cp_user_charm_level;

@property (nonatomic, copy) NSString *is_last_month_super_user;

@end

NS_ASSUME_NONNULL_END
