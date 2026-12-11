
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_ExchangeBaseModel;
@interface QYCLA_ExchangeBaseCell : UITableViewCell
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_ExchangeBaseModel *)model;

@property (nonatomic, assign) CGFloat qyParm_btnWidth;
@end

NS_ASSUME_NONNULL_END
