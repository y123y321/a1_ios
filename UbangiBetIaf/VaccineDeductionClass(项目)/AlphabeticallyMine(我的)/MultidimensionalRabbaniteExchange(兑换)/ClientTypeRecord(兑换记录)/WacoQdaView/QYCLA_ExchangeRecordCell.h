
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_ExchangeRecordModel;
@interface QYCLA_ExchangeRecordCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_ExchangeRecordModel *)model withCategory:(NSString *)category;
@end

NS_ASSUME_NONNULL_END
