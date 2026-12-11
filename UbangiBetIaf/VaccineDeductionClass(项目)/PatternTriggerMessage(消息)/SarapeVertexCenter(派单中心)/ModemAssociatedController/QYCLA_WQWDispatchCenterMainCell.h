
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_DispathcCenterModel;

@interface QYCLA_WQWDispatchCenterMainCell : UITableViewCell

- (void)setQyParm_timeString:(NSString *)time;

- (void)setDataModel:(QYCLA_DispathcCenterModel *)model;

- (void)qyFunc_pushRoom;

@property(nonatomic, copy) void (^clickQiangdan)(NSString * order_id);
@end

NS_ASSUME_NONNULL_END
