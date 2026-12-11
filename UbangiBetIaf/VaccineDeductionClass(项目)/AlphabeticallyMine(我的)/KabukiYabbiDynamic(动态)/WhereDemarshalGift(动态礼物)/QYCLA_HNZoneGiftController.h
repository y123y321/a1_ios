
#import "QYCLA_HNZoneBasePageController.h"
#import "HNZoneDetailModel.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_HNZoneGiftLayout;
@interface QYCLA_HNZoneGiftController : QYCLA_HNZoneBasePageController
@property (nonatomic, copy) NSString *qyParm_posts_id;
@property (nonatomic, strong) HNZoneDetailModel *qyParm_detailModel;

- (void)qyFunc_addGiftWithLayout:(QYCLA_HNZoneGiftLayout *)layout;

@end

NS_ASSUME_NONNULL_END
