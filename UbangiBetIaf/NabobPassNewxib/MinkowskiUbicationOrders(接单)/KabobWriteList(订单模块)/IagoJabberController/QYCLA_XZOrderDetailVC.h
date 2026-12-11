
#import <UIKit/UIKit.h>
@class QYCLA_OrderModel;

typedef enum : NSUInteger {
    XZOrderDetailVCTypePayOrder,
    XZOrderDetailVCTypeGetOrder
} XZOrderDetailVCType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZOrderDetailVC : UIViewController

@property (strong, nonatomic) QYCLA_OrderModel *qyParm_orderModel;

@property (assign, nonatomic) XZOrderDetailVCType qyParm_vcType;

@end

NS_ASSUME_NONNULL_END
