
#import <UIKit/UIKit.h>
#import "JXPagerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HomePageGiftVC : UIViewController<JXPagerViewListViewDelegate>
@property(nonatomic, copy) NSString *user_id;
- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;

@end

NS_ASSUME_NONNULL_END
