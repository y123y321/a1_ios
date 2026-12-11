
#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"

NS_ASSUME_NONNULL_BEGIN

@protocol YZESetRoomMicStyleViewDelegate <NSObject>

- (void)qyFunc_roomMicStyleWithStyle:(NSString *)style;

@end

@interface QYCLA_SetRoomMicStyleView : QYCLA_SetRoomBaseView
@property (nonatomic, weak) id<YZESetRoomMicStyleViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;;
@end

NS_ASSUME_NONNULL_END
