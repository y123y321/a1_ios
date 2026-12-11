
#import <UIKit/UIKit.h>

@class QYCLA_OrderModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewOrderRefundView : UIView

@property (strong, nonatomic) QYCLA_OrderModel *qyParm_orderModel;

@property (copy, nonatomic) void(^qyParm_CilkCallBack)(NSString *title);

@end

NS_ASSUME_NONNULL_END
