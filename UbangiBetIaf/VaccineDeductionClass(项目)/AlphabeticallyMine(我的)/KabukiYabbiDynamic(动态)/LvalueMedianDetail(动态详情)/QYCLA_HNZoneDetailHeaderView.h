
#import <UIKit/UIKit.h>
#import "QYCLA_HNZoneLayout.h"
#import "QYCLA_HNZoneContainerView.h"
#import "HNZoneDetailModel.h"
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_HNZoneDetailHeaderView,QYCLA_SPButton;
@interface QYCLA_HNZoneDetailHeaderView : UIView
@property (nonatomic, assign) CGFloat viewHeight;
@property (nonatomic, weak) QYCLA_HNZoneContainerView *containerView;
@property (nonatomic, copy) void (^qyParm_clickHandler)(HNZoneDetailModel *datailModel, TTZZoneDetailViewClickType type, QYCLA_HNZoneDetailHeaderView *qyParm_headerView);
@property (nonatomic, copy) void (^qyParm_sendGiftHandler)(QYCLA_HNZoneDetailHeaderView *qyParm_headerView);

@property (nonatomic, copy) void (^showUserAction)(HNZoneDetailGiftModel *model);
@property (nonatomic, copy) void (^qyParm_updateLayoutHandler)(QYCLA_HNZoneDetailHeaderView *qyParm_headerView);

@property (nonatomic, copy) void (^qyParm_pushGiftListHandler)();

- (void)qyFunc_setHeanderViewDataWithDetailModel:(HNZoneDetailModel *)qyParm_detailModel needLayout:(BOOL)needLayout;

- (void)qyFunc_followButtonClick;


@property (nonatomic, strong) QYCLA_SPButton *qyParm_rightButton;


@end

NS_ASSUME_NONNULL_END
