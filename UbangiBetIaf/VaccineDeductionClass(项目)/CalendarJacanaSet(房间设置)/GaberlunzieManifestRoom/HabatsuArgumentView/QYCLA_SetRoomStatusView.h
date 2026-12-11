
#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"
NS_ASSUME_NONNULL_BEGIN

@protocol YZESetRoomStatusViewDelegate <NSObject>

- (void)qyFunc_roomOpenStatusWithStatus:(NSString *)status;

@end

@interface QYCLA_SetRoomStatusView : QYCLA_SetRoomBaseView
@property (nonatomic, weak) id<YZESetRoomStatusViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;;
@end

NS_ASSUME_NONNULL_END
