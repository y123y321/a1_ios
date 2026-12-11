
#import "KIKIBaseVC.h"
#import "HWPanModal.h"

@class QYCLA_OrderModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewEvaluationVC : KIKIBaseVC

@property (strong, nonatomic) QYCLA_OrderModel *qyParm_orderModel;

@property (strong, nonatomic) NSDictionary *allData;

@property (copy, nonatomic) void(^endRresh)();

@end

NS_ASSUME_NONNULL_END
