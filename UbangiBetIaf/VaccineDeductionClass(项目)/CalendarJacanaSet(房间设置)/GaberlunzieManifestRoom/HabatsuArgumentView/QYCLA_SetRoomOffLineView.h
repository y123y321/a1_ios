
#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"

NS_ASSUME_NONNULL_BEGIN
@protocol YZESetRoomOffLineViewDelegate <NSObject>

- (void)qyFunc_roomOffLineWithStatus:(NSString *)status;

@end

@interface QYCLA_SetRoomOffLineView : QYCLA_SetRoomBaseView
@property (nonatomic, weak) id<YZESetRoomOffLineViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;;

@end

NS_ASSUME_NONNULL_END
