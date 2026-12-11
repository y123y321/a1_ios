
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PublicHotChatModel;
@interface QYCLA_PublicHotChatRedBagCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView ;

- (void)qyFunc_setCellDataWithModel:(QYCLA_PublicHotChatModel *)model;

@end

NS_ASSUME_NONNULL_END
