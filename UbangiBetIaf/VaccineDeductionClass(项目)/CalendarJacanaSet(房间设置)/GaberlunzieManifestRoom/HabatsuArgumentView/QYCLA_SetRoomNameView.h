#define MAX_LIMIT 20
#define MIN_LIMIT 4
#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"
NS_ASSUME_NONNULL_BEGIN

@protocol YZESetRoomNameViewDelegate <NSObject>

- (void)qyFunc_roomNameWithName:(NSString *)name;

@end

@interface QYCLA_SetRoomNameView : QYCLA_SetRoomBaseView
@property (nonatomic, weak) id<YZESetRoomNameViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;

@end

NS_ASSUME_NONNULL_END

 








