



#import "QYCLA_VoiceRoomMessageCommonModel.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"

typedef NS_ENUM(NSInteger, YZERoomRedBagState) {
    YZERoomRedBagExpires = 1,
    YZERoomRedBagOver,
    YZERoomRedBagNoraml,
    YZERoomRedBagReturn,
    YZERoomRedBagNotHaveAuth,
    YZERoomRedBagRepeatGet,
};

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomMessageChatModel : QYCLA_VoiceRoomMessageCommonModel

@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *fUser;
@property (nonatomic, copy) NSString *user_role_flg;
@property (nonatomic, assign) YZEUserRoleType roleType;
@property (nonatomic, copy) NSString *user_radio_guard_top_flg;

@property (nonatomic, copy) NSString *welcomeUserId;
@property (nonatomic, copy) NSString *welcomeUserName;
@property (nonatomic, copy) NSString *room_name;
@property (nonatomic, assign) BOOL isInviteOnSeat;

@property (nonatomic, assign) BOOL isFullRedBag;
@property (nonatomic, assign) BOOL isRedBag;
@property (nonatomic, assign) BOOL isGift;
@property (nonatomic, assign) YZERoomRedBagState redBagState;
@property (nonatomic, copy) NSString *start_time;
@property (nonatomic, copy) NSString *get_type;
@property (nonatomic, copy) NSString *t_id;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *fall_msg;

@property (nonatomic, assign) BOOL isStop;

@end

NS_ASSUME_NONNULL_END
