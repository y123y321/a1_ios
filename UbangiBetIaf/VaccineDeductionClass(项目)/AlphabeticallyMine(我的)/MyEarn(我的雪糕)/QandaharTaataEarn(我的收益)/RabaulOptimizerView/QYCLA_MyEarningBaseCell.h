
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyEarningBaseCell : UITableViewCell
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UILabel *detailLabel;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
