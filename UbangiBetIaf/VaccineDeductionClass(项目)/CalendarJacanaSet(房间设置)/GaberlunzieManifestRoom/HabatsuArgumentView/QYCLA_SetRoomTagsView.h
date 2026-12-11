
#define TAG_HEIGHT kScaleWidth(22)
#define TAG_LINE_SPACE kScaleWidth(15)
#define TAG_INSET_HEIGHT kScaleWidth(15)
#define OTHER_HEIGHT kScaleWidth(30)
#define LINE_MAX_COUNT 4

#import "QYCLA_SetRoomBaseView.h"
#import "QYCLA_RoomSettingModel.h"
NS_ASSUME_NONNULL_BEGIN

@protocol YZESetRoomTagsViewDelegate <NSObject>

- (void)qyFunc_roomSelectTypeWithType:(NSString *)type;

@end
@class YZESetRoomTagsModel;
@interface QYCLA_SetRoomTagsView : QYCLA_SetRoomBaseView
@property (nonatomic, strong) NSArray <YZESetRoomTagsModel *>*qyParm_tagsArray;
@property (nonatomic, weak) id<YZESetRoomTagsViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model;;
@end

NS_ASSUME_NONNULL_END
