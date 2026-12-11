



#import "QYCLA_VoiceRoomMessageCommonModel.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomMessageBuyGuardModel : QYCLA_VoiceRoomMessageCommonModel
@property (nonatomic, strong) QYCLA_VoiceRoomBaseUserModel *fUser;
@property (nonatomic, copy) NSString *guard_category;
@property (nonatomic, copy) NSString *guard_user_id;
@property (nonatomic, copy) NSString *guard_user_nickname;
@end

NS_ASSUME_NONNULL_END
