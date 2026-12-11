
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWPwdLoginVC : UIViewController
@property(nonatomic, copy) void (^loginByPhone)(NSString *phone);
@property (nonatomic,assign) BOOL changeAccount;
@end

NS_ASSUME_NONNULL_END
