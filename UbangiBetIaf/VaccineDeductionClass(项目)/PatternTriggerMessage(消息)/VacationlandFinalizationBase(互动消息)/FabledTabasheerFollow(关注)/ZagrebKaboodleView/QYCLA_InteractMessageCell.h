
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_InteractMessageModel;
@interface QYCLA_InteractMessageCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_InteractMessageModel *)model;

@end

NS_ASSUME_NONNULL_END
