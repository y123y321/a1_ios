
#import "QYCLA_DefaultPageController.h"
#import "JXPagerView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneBasePageController : QYCLA_DefaultPageController<JXPagerViewListViewDelegate, UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;

@property (nonatomic, copy) void(^qyParm_listScrollViewScrollCallback)(UIScrollView *scrollView);

@property (nonatomic, copy) void (^qyParm_endHeaderRefreshCallback)(void);

- (void)qyFunc_beginHeaderRefresh;
@end

NS_ASSUME_NONNULL_END
