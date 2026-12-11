
#import "QYCLA_MyRoomController.h"
#import "JXPagerView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HomePageRoomController : QYCLA_MyRoomController<JXPagerViewListViewDelegate>

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;

@end

NS_ASSUME_NONNULL_END
