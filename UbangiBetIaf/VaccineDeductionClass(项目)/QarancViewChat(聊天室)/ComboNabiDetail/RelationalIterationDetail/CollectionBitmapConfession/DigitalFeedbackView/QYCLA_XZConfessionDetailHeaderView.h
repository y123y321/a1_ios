
#import <UIKit/UIKit.h>
@class QYCLA_ConfessionModel;
@class QYCLA_XZTimeCountdown;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZConfessionDetailHeaderView : UIView


@property (strong, nonatomic) QYCLA_ConfessionModel *model;


@property (strong, nonatomic) QYCLA_XZTimeCountdown *qyParm_countManger;

@property (copy, nonatomic) void(^qyParm_iconUserAction)(NSString *userId);
@end

NS_ASSUME_NONNULL_END
