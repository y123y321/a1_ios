
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_GuildDetailModel;
@interface QYCLA_GuildCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)cellsetDataModel:(QYCLA_GuildDetailModel *)model withIndex:(NSInteger)index;

@end

NS_ASSUME_NONNULL_END
