
#import <UIKit/UIKit.h>
#import "JXPagerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_Home3SubVC : UIViewController<JXPagerViewListViewDelegate>
- (void)qyFunc_getData ;

@property(nonatomic, copy) void (^qyParm_refreshEndBlock)(void);

@end

NS_ASSUME_NONNULL_END
