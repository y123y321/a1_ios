
#import "QYCLA_DefaultPageController.h"
#import "JXPagerView.h"

typedef enum : NSUInteger {
    XZConfessionListVCTypeHot,
    XZConfessionListVCTypeNew,
    XZConfessionListVCTypeMySend,
    XZConfessionListVCTypeMyGet
} XZConfessionListVCType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZConfessionListVC : QYCLA_DefaultPageController<JXPagerViewListViewDelegate>


@property (assign, nonatomic) XZConfessionListVCType qyParm_vcType;


@property (nonatomic, copy) void (^qyParm_callBackUrl)(NSString *qyParm_webUrl);


- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;
@end

NS_ASSUME_NONNULL_END
