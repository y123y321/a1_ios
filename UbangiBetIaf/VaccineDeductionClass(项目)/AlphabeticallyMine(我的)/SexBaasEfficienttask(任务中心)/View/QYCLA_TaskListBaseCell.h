
#import <UIKit/UIKit.h>
#import "QYCLA_TaskCenterModel.h"
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_TaskListBaseCell;
@protocol YZETaskListBaseCellDelegate <NSObject>

- (void)qyFunc_listCell:(QYCLA_TaskListBaseCell *)cell didClickButtonWithIndexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_TaskListBaseCell : UITableViewCell

@property (nonatomic, weak) id<YZETaskListBaseCellDelegate> delegate;
@property (nonatomic, strong) NSIndexPath *indexPath;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDatawithData:(YZETaskCenterListModel *)qyParm_listModel;

@end

NS_ASSUME_NONNULL_END
