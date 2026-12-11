
#import <UIKit/UIKit.h>
@class QYCLA_ConfessionModel;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZConfessionCell : UITableViewCell

@property (strong, nonatomic) QYCLA_ConfessionModel *model;

@property (copy, nonatomic) void(^qyParm_iconUserAction)(NSString *userId);

@end

NS_ASSUME_NONNULL_END
