
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_PartyGameListEditCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

@property (nonatomic, weak) UISwitch *qyParm_switchBtn;
@property (nonatomic, weak) UIView *qyParm_bgView;

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *titleLabel2;
@property (nonatomic, weak) UIButton *qyParm_deleteBtn;


@end

NS_ASSUME_NONNULL_END
