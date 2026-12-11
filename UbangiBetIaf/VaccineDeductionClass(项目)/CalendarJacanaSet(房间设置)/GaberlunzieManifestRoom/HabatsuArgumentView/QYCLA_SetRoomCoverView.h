#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"
NS_ASSUME_NONNULL_BEGIN

@protocol YZESetRoomCoverViewDelegate <NSObject>

- (void)qyFunc_roomCoverWithCover:(NSString *)cover;

@end

@interface QYCLA_SetRoomCoverView : QYCLA_SetRoomBaseView

@property (nonatomic, weak) id<YZESetRoomCoverViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;

@end

NS_ASSUME_NONNULL_END
