
#define PRIVATE_CHAT_DETAIL_HEIGHT kScaleWidth(409) + kSafeAreaBottomHeight
#define PRIVATE_CHAT_DETAIL_TITLE_HEIGHT kScaleWidth(44)

#import "QYCLA_PrivateChatDetailBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomPrivateChatDetailController : QYCLA_PrivateChatDetailBaseController

@property (nonatomic, copy) void (^qyParm_touchHandler)(void);

@end

NS_ASSUME_NONNULL_END
