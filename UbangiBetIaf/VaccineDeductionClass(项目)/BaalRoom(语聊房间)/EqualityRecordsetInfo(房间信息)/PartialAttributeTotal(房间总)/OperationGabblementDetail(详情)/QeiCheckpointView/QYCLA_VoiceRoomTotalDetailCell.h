
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomTotalDetailModel;
@interface QYCLA_VoiceRoomTotalDetailCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomTotalDetailModel *)model;

@end

NS_ASSUME_NONNULL_END
