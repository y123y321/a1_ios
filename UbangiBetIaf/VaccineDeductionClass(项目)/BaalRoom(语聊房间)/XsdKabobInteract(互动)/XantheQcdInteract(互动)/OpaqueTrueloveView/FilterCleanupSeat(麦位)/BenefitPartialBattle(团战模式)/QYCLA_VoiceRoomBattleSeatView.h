
#import "QYCLA_VoiceRoomSeatBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomBattleSeatView : QYCLA_VoiceRoomSeatBaseView
- (void)qyFunc_updateQueueCount:(NSString *)count;;

- (void)qyFunc_updateBattleValue:(YZEVoiceRoomBaseTeamBattleModel *)battleModel;
@end

NS_ASSUME_NONNULL_END
