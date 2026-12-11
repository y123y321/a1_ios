
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class WQWFansListModel;
@interface QYCLA_FansTeamCell : UITableViewCell
@property(nonatomic, assign) BOOL isEdit;
- (void)cellsetModel:(WQWFansListModel *)model;

@end

NS_ASSUME_NONNULL_END
