
#import <UIKit/UIKit.h>
#import "QYCLA_HNMyZoneCommentLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNMyZoneCommentCell : UITableViewCell

@property (nonatomic, copy) void (^qyParm_avatarHandler)(QYCLA_HNMyZoneCommentLayout *qyParm_commentLayout);

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_HNMyZoneCommentLayout *)qyParm_commentLayout;
@end

NS_ASSUME_NONNULL_END
