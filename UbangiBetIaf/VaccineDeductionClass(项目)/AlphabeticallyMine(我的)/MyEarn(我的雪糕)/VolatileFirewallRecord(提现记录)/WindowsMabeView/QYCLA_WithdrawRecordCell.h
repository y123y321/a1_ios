
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_WithdrawRecordLayout;
@interface QYCLA_WithdrawRecordCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_WithdrawRecordLayout *)layout;

@end

NS_ASSUME_NONNULL_END
