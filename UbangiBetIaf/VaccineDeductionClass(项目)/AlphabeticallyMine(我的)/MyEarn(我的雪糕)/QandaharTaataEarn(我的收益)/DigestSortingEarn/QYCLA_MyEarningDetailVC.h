
#import "QYCLA_DefaultPageController.h"
#import "JXPagerView.h"


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyEarningDetailVC : QYCLA_DefaultPageController<JXPagerViewListViewDelegate>

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;

@property (nonatomic, assign) BOOL qyParm_isFrozen;

@end

NS_ASSUME_NONNULL_END
