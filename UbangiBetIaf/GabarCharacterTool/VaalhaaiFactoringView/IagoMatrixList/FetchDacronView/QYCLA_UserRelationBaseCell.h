
#import <UIKit/UIKit.h>
#import "QYCLA_UserRelationBaseLayout.h"
#import "QYCLA_XZLevelLabelView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserRelationBaseCell : UITableViewCell

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setUpCell;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRelationBaseLayout *)layout;

@property (nonatomic, weak) QYCLA_XZLevelLabelView *qyParm_levelView;

@end

NS_ASSUME_NONNULL_END
