
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PKListBaseVC : UIViewController<JXCategoryListContentViewDelegate>

@property (assign, nonatomic) NSInteger type;
@property (copy, nonatomic) NSString *roomId;

@property (copy, nonatomic) void(^qyParm_urlCallBack)(NSDictionary *dic);

@property (copy, nonatomic) void(^qyParm_closeBack)();

@end

NS_ASSUME_NONNULL_END
