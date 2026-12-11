
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"

NS_ASSUME_NONNULL_BEGIN



@class QYCLA_VoiceRoomSeatBaseView;
@protocol YZEVoiceRoomSeatBaseViewDelegate <NSObject>

- (void)qyFunc_didTouchToLeaveSeatWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView;
- (void)qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:(NSString *)seat_number;


- (void)qyParm_seatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView didTouchToChangeSeatWithSeat_number:(NSString *)seat_number;

- (void)qyFunc_didTouchToCheckQuqueWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView;
- (void)qyFunc_didTouchToInviteSeatWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView seat_number:(NSString *)seat_number;

- (void)qyFunc_seatViewDidTouchToViewCardWithParameters:(NSMutableDictionary *)parameters;
- (void)qyFunc_didTouchToChooseBattleTeamWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView;
- (void)qyFunc_didTouchToChooseGuardTypeWithSeatView:(QYCLA_VoiceRoomSeatBaseView *)qyParm_seatView;

- (void)qyFunc_didTouchToNormalSwitchToHostSeatWithHostView;
- (void)qyFunc_didTouchToEnterHostSeatWithHostView;


@end

@interface QYCLA_VoiceRoomSeatBaseView : UIView

- (instancetype)initWithSeatCount:(NSInteger)count;
@property(nonatomic, assign) NSInteger seatCount;

@property (nonatomic, strong) NSMutableArray *qyParm_seatArray;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, weak) id<YZEVoiceRoomSeatBaseViewDelegate> delegate;

- (void)qyFunc_setUpView;

- (void)qyFunc_addObservse;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_muteStatus:(BOOL)isMuted;

- (CGRect)qyFunc_getSeatFrameWithSeatNumber:(NSString *)seatNumber;

- (UIView *)qyFunc_getSeatViewWithSeatNumber:(NSString *)seatNumber;
- (UIView *)qyFunc_getSeatAvatarWithSeatNumber:(NSString *)seatNumber;

- (void)qyFunc_showEmoticonWithSeatNumber:(NSString *)seatNumber emoticon_id:(NSString *)emoticon_id emoticon_name:(NSString *)emoticon_name emoticon_gift:(NSString *)emoticon_gift;

- (void)qyFunc_updateSeatUserInfoWithSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel;


- (void)touchCardDelegate:(NSString *)userid ;

@end

NS_ASSUME_NONNULL_END
