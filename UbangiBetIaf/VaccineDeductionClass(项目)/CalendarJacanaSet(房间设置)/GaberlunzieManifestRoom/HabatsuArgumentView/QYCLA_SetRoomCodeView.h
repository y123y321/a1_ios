
#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"
NS_ASSUME_NONNULL_BEGIN

@protocol YZESetRoomCodeViewDelegate <NSObject>

- (void)qyFunc_roomCodeWithCode:(NSString *)code;

@end

@interface QYCLA_SetRoomCodeView : QYCLA_SetRoomBaseView

@property (nonatomic, weak) id<YZESetRoomCodeViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;;
@end

NS_ASSUME_NONNULL_END
