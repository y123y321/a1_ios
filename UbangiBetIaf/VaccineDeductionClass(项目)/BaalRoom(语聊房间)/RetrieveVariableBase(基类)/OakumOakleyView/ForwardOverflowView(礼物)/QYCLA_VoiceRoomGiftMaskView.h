
#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_VoiceRoomSendGiftListView.h"

NS_ASSUME_NONNULL_BEGIN

@protocol YZEVoiceRoomGiftMaskViewDelegate <NSObject>

- (void)qyFunc_roomGiftMaskShowDarwViewBySelectGiftId:(NSString *)giftId;

@end

@interface QYCLA_VoiceRoomGiftMaskView : QYCLA_BaseGiftMaskView

@property (nonatomic, weak) QYCLA_VoiceRoomSendGiftListView *qyParm_listView;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel user_id:(NSString *)user_id;
@property (nonatomic, weak) id<YZEVoiceRoomGiftMaskViewDelegate> delegate;

@property (nonatomic, copy) NSString *qyParm_select_user_id;

@end

NS_ASSUME_NONNULL_END
