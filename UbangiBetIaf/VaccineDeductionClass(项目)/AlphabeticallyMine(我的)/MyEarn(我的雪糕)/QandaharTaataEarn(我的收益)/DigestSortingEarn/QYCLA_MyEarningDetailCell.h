
#import <UIKit/UIKit.h>
#import "QYCLA_MyBillCell.h"
#import "QYCLA_MyGiftEarningModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyEarningDetailCell : UITableViewCell

@property (nonatomic, weak) id<YZEMyBillCellDelegate> delegate;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;
- (void)qyFunc_setCellDataWithModel:(QYCLA_MyGiftEarningModel *)model;

@end

NS_ASSUME_NONNULL_END
