
#import <UIKit/UIKit.h>
#import "QYCLA_MyDecorationBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface YZEMyDecorationEntranceCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_MyDecorationBaseModel *)model;
@end

@interface QYCLA_MyDecorationBaseCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_MyDecorationBaseModel *)model;

@end

NS_ASSUME_NONNULL_END
