
#import <UIKit/UIKit.h>
#import "QYCLA_SettingBaseLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SettingBaseCell : UITableViewCell

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SettingBaseLayout *)layout;

- (void)qyFunc_setUpCell;

@end

NS_ASSUME_NONNULL_END
