



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class YZEVoiceRoomInfoUserModel, YZEVoiceRoomInfoRoomModel;
@interface QYCLA_VoiceRoomInfoModel : NSObject

@property (nonatomic, strong) NSArray <YZEVoiceRoomInfoUserModel *> *admin_list;
@property (nonatomic, strong) NSArray <YZEVoiceRoomInfoUserModel *> *black_list;
@property (nonatomic, strong) YZEVoiceRoomInfoUserModel *owner;
@property (nonatomic, strong) YZEVoiceRoomInfoRoomModel *room;
@end

@interface YZEVoiceRoomInfoUserModel : NSObject
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, assign) BOOL is_add;
@end

@interface YZEVoiceRoomInfoRoomModel : NSObject
@property (nonatomic, copy) NSString *room_number;
@property (nonatomic, copy) NSString *room_cover;
@property (nonatomic, copy) NSString *room_online_count;
@property (nonatomic, copy) NSString *room_total_coin;
@property (nonatomic, copy) NSString *room_name;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *room_total_collect;
@property (nonatomic, copy) NSString *host_flg;
@property (nonatomic, copy) NSString *owner_role_flg;
@property (nonatomic, copy) NSString *room_background;
@property (nonatomic, copy) NSString *room_sign_flg;
@end

NS_ASSUME_NONNULL_END
