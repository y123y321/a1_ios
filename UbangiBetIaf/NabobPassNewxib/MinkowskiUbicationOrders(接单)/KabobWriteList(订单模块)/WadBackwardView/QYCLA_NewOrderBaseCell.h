
#import <UIKit/UIKit.h>

@class QYCLA_OrderModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewOrderBaseCell : UITableViewCell

@property (strong, nonatomic) QYCLA_OrderModel *qyParm_orderModel;

@property (assign, nonatomic) BOOL qyParm_isPay;

@property (copy, nonatomic) void(^qyParm_cilkAction)(NSString *userId);

@property (copy, nonatomic) void(^orderCilkAction)(NSString *type,QYCLA_OrderModel *qyParm_orderModel);

@end

NS_ASSUME_NONNULL_END
