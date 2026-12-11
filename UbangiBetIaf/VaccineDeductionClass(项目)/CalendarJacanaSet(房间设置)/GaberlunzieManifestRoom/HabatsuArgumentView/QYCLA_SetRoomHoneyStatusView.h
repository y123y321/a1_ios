
#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"
NS_ASSUME_NONNULL_BEGIN

@protocol YZESetRoomHoneyStatusViewDelegate <NSObject>

- (void)qyFunc_roomHoneyStatusWithStatus:(NSString *)status;

@end

@interface QYCLA_SetRoomHoneyStatusView : QYCLA_SetRoomBaseView
@property (nonatomic, weak) id<YZESetRoomHoneyStatusViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;;
@end

NS_ASSUME_NONNULL_END
