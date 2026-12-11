
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyCoinController : UIViewController

@property (nonatomic, copy) void (^qyParm_rechargeSuccessHandler)(void);

@property (nonatomic, assign) BOOL qyParm_isTechnician;


@property (nonatomic, copy) void (^backBlock)(void);

@end

NS_ASSUME_NONNULL_END
