

#import <Foundation/Foundation.h>
#import "QYCLA_VoiceRoomMessageChatModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface YZERoomRedBagTakeUserDetailModel : NSObject
@property (nonatomic ,copy)NSString * user_avatar;
@property (nonatomic ,copy)NSString * list_id;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * create_time;
@property (nonatomic ,copy)NSString * luck_user_flg;
@property (nonatomic ,copy)NSString * t_id;
@property (nonatomic ,copy)NSString * money;
@end

@interface YZERoomRedBagTakeDetailModel : NSObject
@property (nonatomic ,copy)NSString * room_id;
@property (nonatomic ,copy)NSString * state;
@property (nonatomic ,copy)NSString * money;
@property (nonatomic ,assign)NSInteger  my_get_money;
@property (nonatomic ,copy)NSString * over_time;
@property (nonatomic ,copy)NSString * get_type;
@property (nonatomic ,copy)NSString * list_count;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * surplus_money;
@property (nonatomic ,copy)NSString * start_time;
@property (nonatomic ,copy)NSString * t_id;
@property (nonatomic ,copy)NSString * expires_time;
@property (nonatomic ,copy)NSArray<YZERoomRedBagTakeUserDetailModel *> * list;
@property (nonatomic ,copy)NSString * create_time;
@property (nonatomic ,copy)NSString * content;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * user_avatar;
@end

@interface YZERoomRedBagTakeModel : NSObject
@property (nonatomic ,copy)NSString * money;
@property (nonatomic ,copy)NSString * state;
@property (nonatomic ,copy)NSString * expires_time;
@property (nonatomic, assign) YZERoomRedBagState redBagState;
@property (nonatomic ,copy)NSString * fall_msg;
@property (nonatomic ,assign)NSInteger dataCount;
@end

@interface QYCLA_RoomRedBagModel : NSObject

@end

NS_ASSUME_NONNULL_END
