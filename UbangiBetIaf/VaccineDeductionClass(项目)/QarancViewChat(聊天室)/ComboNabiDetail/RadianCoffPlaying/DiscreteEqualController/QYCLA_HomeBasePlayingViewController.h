
#import "QYCLA_DefaultPageController.h"
#import "JXPagerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HomeBasePlayingViewController : QYCLA_DefaultPageController<JXPagerViewListViewDelegate>

@property (nonatomic, assign) BOOL qyParm_isOnline;
@property (nonatomic, copy) NSString *gender;
@property (nonatomic, copy) void(^qyParm_topAction)();

- (void)qyFunc_updateNewestData;

@end

NS_ASSUME_NONNULL_END
