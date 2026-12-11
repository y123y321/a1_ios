
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomGiftModel;
@interface QYCLA_VoiceRoomGiftCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomGiftModel *)model;

@end

NS_ASSUME_NONNULL_END
