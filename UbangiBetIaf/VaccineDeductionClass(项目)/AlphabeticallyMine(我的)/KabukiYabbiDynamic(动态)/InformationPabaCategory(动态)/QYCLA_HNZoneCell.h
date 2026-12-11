
#import <UIKit/UIKit.h>
#import "QYCLA_HNZoneContainerView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneCell : UITableViewCell

@property (nonatomic, weak) QYCLA_HNZoneContainerView *containerView;
@property (nonatomic, copy) void (^qyParm_clickHandler)(NSIndexPath *indexPath, QYCLA_HNZoneLayout *layout, TTZZoneDetailViewClickType type, QYCLA_HNZoneCell *cell);


@property (nonatomic, copy) void (^qyParm_tagClickHandler)(id model);

+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithLayout:(QYCLA_HNZoneLayout *)layout indexPath:(NSIndexPath *)indexPath;

- (void)qyFunc_followButtonClick;

@end

NS_ASSUME_NONNULL_END
