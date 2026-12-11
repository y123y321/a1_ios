
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_MyInvitationRecordModel;
@interface QYCLA_MyInvitationRecordCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_MyInvitationRecordModel *)model;

@end

NS_ASSUME_NONNULL_END
