
#import <UIKit/UIKit.h>

@class QYCLA_OrderModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewOrderDetailView : UIView

@property (strong, nonatomic) QYCLA_OrderModel *qyParm_orderModel;

@property (copy, nonatomic) void(^qyParm_tkAction)(NSString *title);

@end

NS_ASSUME_NONNULL_END
