
#import <UIKit/UIKit.h>
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_SystemBaseLayout;
@interface QYCLA_SystemBaseCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SystemBaseLayout *)layout;

@end

NS_ASSUME_NONNULL_END
