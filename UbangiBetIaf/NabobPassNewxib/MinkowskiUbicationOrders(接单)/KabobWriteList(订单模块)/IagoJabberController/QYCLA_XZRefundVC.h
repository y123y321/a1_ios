
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZRefundVC : UIViewController

@property (copy, nonatomic) NSString *order_id;

@property (copy, nonatomic) void(^qyParm_RefeshBack)();

@end

NS_ASSUME_NONNULL_END
