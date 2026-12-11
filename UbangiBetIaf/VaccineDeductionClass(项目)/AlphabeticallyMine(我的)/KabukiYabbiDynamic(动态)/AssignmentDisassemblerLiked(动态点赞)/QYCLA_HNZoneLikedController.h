
#import "QYCLA_HNZoneBasePageController.h"

NS_ASSUME_NONNULL_BEGIN
@class HNZoneDetailLikeModel;
@interface QYCLA_HNZoneLikedController : QYCLA_HNZoneBasePageController

@property (nonatomic, copy) NSString *qyParm_posts_id;
- (void)qyFunc_followTimelineWithModel:(HNZoneDetailLikeModel *)detailLikeModel;
- (void)qyFunc_unFollowTimelineWithModel:(HNZoneDetailLikeModel *)detailLikeModel;

@end

NS_ASSUME_NONNULL_END
