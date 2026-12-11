
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZConfessionHeaderView : UIView
@property (nonatomic, copy) void(^qyParm_tapListAction)(NSInteger index);

@property (strong, nonatomic) NSArray *datas;

@property (strong, nonatomic) YYTimer *timer;
@end

NS_ASSUME_NONNULL_END
