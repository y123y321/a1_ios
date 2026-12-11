
#import <UIKit/UIKit.h>
#import "QYCLA_GuardRankLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GuardRankCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_GuardRankLayout *)layout indexPath:(NSIndexPath *)indexPath;

@end

NS_ASSUME_NONNULL_END
