
#import <UIKit/UIKit.h>
#import "QYCLA_PrivateChatDetailBaseLayout.h"
#import "QYCLA_AvatarView.h"
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PrivateChatDetailBaseCell;


@protocol YZEPrivateChatDetailBaseCellDelegate <NSObject>

- (void)qyFunc_cell:(QYCLA_PrivateChatDetailBaseCell *)cell didTouchAvatarWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout indexPath:(NSIndexPath *)indexPath;

@end


@interface QYCLA_PrivateChatDetailBaseCell : UITableViewCell
@property (nonatomic, weak) id<YZEPrivateChatDetailBaseCellDelegate> delegate;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;
@property (nonatomic, weak) UIImageView *qyParm_statusImageView;
@property (nonatomic, weak) UILabel *qyParm_moneyLabel;
@property (nonatomic, weak) UIImageView *qyParm_coinImageView;
@property (nonatomic, strong) NSIndexPath *indexPath;
@property (nonatomic, copy) NSString *userId;

@property (nonatomic, strong) QYCLA_PrivateChatDetailBaseLayout *layout;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout;

- (void)qyFunc_setUpCell;

- (void)qyFunc_otherConfig;
@end

NS_ASSUME_NONNULL_END
