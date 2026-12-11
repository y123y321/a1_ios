
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZOrderListBaseVC : UIViewController<JXCategoryListContentViewDelegate>

@property (copy, nonatomic) NSString *qyParm_urlString;

@property (copy, nonatomic) NSString *order_status;

@property (strong, nonatomic) UIViewController *pushVC;


- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler;
@end

NS_ASSUME_NONNULL_END
