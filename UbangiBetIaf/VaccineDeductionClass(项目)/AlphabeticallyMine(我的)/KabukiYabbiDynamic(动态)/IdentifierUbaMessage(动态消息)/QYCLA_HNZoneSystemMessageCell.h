
#import <UIKit/UIKit.h>
#import "QYCLA_HNZoneSystemMessageLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneSystemMessageCell : UITableViewCell

@property (nonatomic, copy) void (^qyParm_replyHandler)(void);

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_HNZoneSystemMessageLayout *)messageLayout;

@end

NS_ASSUME_NONNULL_END
