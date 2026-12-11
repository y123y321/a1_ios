
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomHoneyModel;
@interface QYCLA_VoiceRoomHoneyCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomHoneyModel *)model;


@end

NS_ASSUME_NONNULL_END
