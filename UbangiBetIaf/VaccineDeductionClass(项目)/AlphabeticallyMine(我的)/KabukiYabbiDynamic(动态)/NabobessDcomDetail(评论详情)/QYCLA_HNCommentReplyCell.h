
#import <UIKit/UIKit.h>
#import "QYCLA_HNCommentReplyLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNCommentReplyCell : UITableViewCell
@property (nonatomic, copy) void (^qyParm_avatarHandler)(QYCLA_HNCommentReplyLayout *layout);

+ (instancetype)qyFunc_createCellWithTabelView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_HNCommentReplyLayout *)layout;
@end

NS_ASSUME_NONNULL_END
