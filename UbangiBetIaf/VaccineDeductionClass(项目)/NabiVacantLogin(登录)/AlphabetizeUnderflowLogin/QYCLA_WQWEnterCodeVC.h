
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWEnterCodeVC : UIViewController

@property(nonatomic, assign) BOOL changeDevice;
@property(nonatomic, copy) NSString *phone;
@property(nonatomic, copy) void (^loginByCode)(NSString *,NSString *);

@end

NS_ASSUME_NONNULL_END
