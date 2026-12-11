
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
@class QYCLA_XZDispatchRoomHostView;

NS_ASSUME_NONNULL_BEGIN

@protocol XZDispatchRoomHostViewDelegate <NSObject>

- (void)qyFunc_didTouchToEnterHostSeatWithHostView;
- (void)qyFunc_didTouchToLeaveHostSeatWithHostView:(QYCLA_XZDispatchRoomHostView *)qyParm_hostView;
- (void)qyFunc_didTouchToNormalSwitchToHostSeatWithHostView;


- (void)qyFunc_hostViewDidTouchToViewCardWithParameters:(NSMutableDictionary *)parameters;
- (void)qyFunc_didTouchToInviteSeatWithSeatView:(QYCLA_XZDispatchRoomHostView *)qyParm_seatView seat_number:(nonnull NSString *)seat_number;

- (void)qyFunc_didTouchToLeaveSeatWithSeatView:(QYCLA_XZDispatchRoomHostView *)qyParm_seatView;
- (void)qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:(NSString *)seat_number;
- (void)qyFunc_seatViewDidTouchToViewCardWithParameters:(NSMutableDictionary *)parameters;



@end

@interface QYCLA_XZDispatchRoomHostView : UIView

@property (nonatomic, strong) UIButton *qyParm_musicBtn;

@property (nonatomic, strong) UIButton *qyParm_guardBtn;

@property (nonatomic, strong) UIButton *qyParm_bossBtn;

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_hostImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_bossdecorationImageView;

@property (nonatomic, weak) id<XZDispatchRoomHostViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (CGRect)qyFunc_getHostSeatFrame;
- (CGRect)qyFunc_getBossSeatFrame;

- (void)qyFunc_showEmoticonWithSeatNumber:(NSString *)seatNumber emoticon_id:(NSString *)emoticon_id emoticon_name:(NSString *)emoticon_name emoticon_gift:(NSString *)emoticon_gift;

- (void)qyFunc_updateSeatUserInfoWithSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel;

- (void)qyFunc_updateSeatBossUserInfoWithSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel;

- (void)qyFunc_bossTap;

- (void)qyFunc_bossTapOrder:(BOOL)isOrderTap;


- (void)qyFunc_dSetredBagModel:(YZEVoiceRoomBaseRedEnvelopeModel *)model;

- (void)qyFunc_commingRedBagModel:(YZEVoiceRoomBaseRedEnvelopeDetailModel *)model;

- (void)qyFunc_deallocView ;


- (void)qyFunc_changeGameDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
