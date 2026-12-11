
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseModel, YZEVoiceRoomBaseRoomSeatModel, QYCLA_VoiceRoomSeatContainerView, YZEVoiceRoomBaseTeamBattleModel;
@protocol YZEVoiceRoomSeatContainerViewDelegate <NSObject>

- (void)qyFunc_didTouchToCheckQuqueWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView;
- (void)qyFunc_didTouchToInviteSeatWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView seat_number:(NSString *)seat_number;
- (void)qyFunc_seatViewDidTouchToViewCardWithParameters:(NSMutableDictionary *)parameters;


- (void)qyFunc_didTouchToLeaveSeatWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView;
- (void)qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:(NSString *)seat_number;

- (void)qyParm_seatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView didTouchToChangeSeatWithSeat_number:(NSString *)seat_number;



- (void)qyFunc_didTouchToChooseBattleTeamWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView;
- (void)qyFunc_didTouchToChooseGuardTypeWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView;



- (void)qyFunc_didTouchToNormalSwitchToHostSeatWithHostView;
- (void)qyFunc_didTouchToEnterHostSeatWithHostView;

@end

@interface QYCLA_VoiceRoomSeatContainerView : UIView

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, weak) id<YZEVoiceRoomSeatContainerViewDelegate> delegate;


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_updateSeatUserInfoWithSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel;

- (void)qyFunc_showEmoticonWithSeatNumber:(NSString *)seatNumber emoticon_id:(NSString *)emoticon_id emoticon_name:(NSString *)emoticon_name emoticon_gift:(NSString *)emoticon_gift;
- (void)qyFunc_muteStatus:(BOOL)isMuted;

- (CGRect)qyFunc_getSeatFrameWithSeatNumber:(NSString *)seatNumber;
- (UIView *)qyFunc_getSeatViewWithSeatNumber:(NSString *)seatNumber;
- (UIView *)qyFunc_getSeatAvatarWithSeatNumber:(NSString *)seatNumber;

- (void)qyFunc_updateQueueCount:(NSString *)count;
- (void)qyFunc_updateChooseCoupleInfoWithSeat_number:(NSString *)seat_number like_seat_number:(NSString *)like_seat_number;

- (void)qyFunc_updateBattleValue:(YZEVoiceRoomBaseTeamBattleModel *)battleModel;


@end

NS_ASSUME_NONNULL_END
