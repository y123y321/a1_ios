
#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"
NS_ASSUME_NONNULL_BEGIN

@protocol YZESetRoomNeedCodeViewDelegate <NSObject>

- (void)qyFunc_roomNeedCodeWithStatus:(NSString *)status;

@end

@interface QYCLA_SetRoomNeedCodeView : QYCLA_SetRoomBaseView

@property (nonatomic, weak) id<YZESetRoomNeedCodeViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;;

@end

NS_ASSUME_NONNULL_END
