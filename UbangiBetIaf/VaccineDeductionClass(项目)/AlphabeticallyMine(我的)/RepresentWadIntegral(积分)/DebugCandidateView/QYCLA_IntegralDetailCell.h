
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_IntegralDetailModel;
@interface QYCLA_IntegralDetailCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_IntegralDetailModel *)model;
@end

NS_ASSUME_NONNULL_END
