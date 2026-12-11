
#import "QYCLA_DefaultPageController.h"
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GuardRankController : QYCLA_DefaultPageController

@property (nonatomic, strong) YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel;
@property (nonatomic, copy) NSString *room_id;
@end

NS_ASSUME_NONNULL_END
