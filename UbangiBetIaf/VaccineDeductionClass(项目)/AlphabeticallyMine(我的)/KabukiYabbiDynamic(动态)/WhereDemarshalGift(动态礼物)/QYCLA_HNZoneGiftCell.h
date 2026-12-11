
#import <UIKit/UIKit.h>
#import "QYCLA_HNZoneGiftLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneGiftCell : UITableViewCell

@property (nonatomic, copy) void (^qyParm_avatarHandler)(QYCLA_HNZoneGiftLayout *layout);

+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellWithLayout:(QYCLA_HNZoneGiftLayout *)layout;

@end

NS_ASSUME_NONNULL_END
