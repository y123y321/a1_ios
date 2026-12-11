
#import "QYCLA_VoiceRoomMessageCommonCell.h"
#import "QYCLA_XZVoiceRoomMsgGifLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZVoiceExpressionCell : QYCLA_VoiceRoomMessageCommonCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_XZVoiceRoomMsgGifLayout *)layout;

@end

NS_ASSUME_NONNULL_END
