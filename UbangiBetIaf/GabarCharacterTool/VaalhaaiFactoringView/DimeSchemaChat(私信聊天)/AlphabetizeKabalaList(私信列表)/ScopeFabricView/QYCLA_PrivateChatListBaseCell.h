
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PrivateChatListBaseLayout;
@interface QYCLA_PrivateChatListBaseCell : UITableViewCell

@property (nonatomic, weak) UILabel *qyParm_unreadLabel;
@property (nonatomic, strong) UIColor *contentNormalColor;

@property (nonatomic, copy) void (^qyParm_avatarTouchHandler)(void);


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setUpCell;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatListBaseLayout *)layout;

@end

NS_ASSUME_NONNULL_END
