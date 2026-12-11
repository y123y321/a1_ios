
#import <Foundation/Foundation.h>
#import "QYCLA_HNCommentDetailLyout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNCommentDetailCell : UITableViewCell
@property (nonatomic, copy) void (^qyParm_avatarHandler)(QYCLA_HNCommentDetailLyout *layout);

+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellWithLayout:(QYCLA_HNCommentDetailLyout *)layout;

@end

NS_ASSUME_NONNULL_END
