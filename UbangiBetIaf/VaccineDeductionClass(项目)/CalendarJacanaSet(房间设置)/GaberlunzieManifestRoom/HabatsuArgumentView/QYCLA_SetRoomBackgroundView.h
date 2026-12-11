
#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"
NS_ASSUME_NONNULL_BEGIN


@protocol YZESetRoomBackgroundViewDelegate <NSObject>

- (void)qyFunc_rooBackgroundWithBackgroundIndex:(NSString *)bg_id ;
- (void)qyFunc_rooBackgroundWithAddBackgroundUrl:(NSString *)bgurl ;

@end

@interface QYCLA_SetRoomBackgroundView : QYCLA_SetRoomBaseView
@property (nonatomic, weak) id<YZESetRoomBackgroundViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;;
@end

NS_ASSUME_NONNULL_END
