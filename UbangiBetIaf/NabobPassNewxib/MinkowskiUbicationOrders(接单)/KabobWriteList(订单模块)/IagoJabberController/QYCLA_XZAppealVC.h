
#import <UIKit/UIKit.h>
#import "QYCLA_ImagePickerController.h"
@class QYCLA_OrderModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZAppealVC : QYCLA_ImagePickerController

@property (strong, nonatomic) QYCLA_OrderModel *qyParm_orderModel;

@property (copy, nonatomic) void(^qyParm_RefeshBack)();

@end

NS_ASSUME_NONNULL_END
