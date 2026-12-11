
#import "QYCLA_HNZoneBasePageController.h"
#import "HNZoneDetailModel.h"
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_HNZoneDetailCommentLayout;
@interface QYCLA_HNZoneCommentController : QYCLA_HNZoneBasePageController
@property (nonatomic, copy) NSString *qyParm_posts_id;
@property (nonatomic, strong) HNZoneDetailModel *qyParm_detailModel;
@property (nonatomic, copy) void (^qyParm_updateHeaderHander)(void);

- (void)qyFunc_addCommentWithLayout:(QYCLA_HNZoneDetailCommentLayout *)qyParm_commentLayout;

@property (nonatomic, copy) void (^qyParm_refreshCount)(BOOL);

@end

NS_ASSUME_NONNULL_END
