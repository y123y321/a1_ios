
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseModel, QYCLA_XZDispatchRoomHostView, QYCLA_VoiceRoomSeatContainerView,QYCLA_GameRoomBaseModel,QYCLA_XZSingGameCenterView,QYCLA_LiveTopNavView;
@interface QYCLA_VoiceRoomGiftSpreadView : UIView

@property (nonatomic, strong) QYCLA_LiveTopNavView  *qyParm_liveTopNavView;

@property (nonatomic, strong) QYCLA_GameRoomBaseModel *qyParm_gameRoomModel;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, strong) QYCLA_XZDispatchRoomHostView *qyParm_hostView;
@property (nonatomic, strong) QYCLA_VoiceRoomSeatContainerView *qyParm_seatView;

@property (nonatomic, strong) QYCLA_XZSingGameCenterView *qyParm_gameSeatView;

- (void)qyFunc_showSpreadAnimationWithData:(NSDictionary *)data;

- (void)qyFunc_showMusicSpreadAnimationWithData:(NSDictionary *)data;

@end

NS_ASSUME_NONNULL_END
