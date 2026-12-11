
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_SigninBaseModel;
@interface QYCLA_SignInBaseView : UIView

@property (nonatomic, copy) void (^qyParm_signinHandler)(NSString *user_score);

- (instancetype)initWithFrame:(CGRect)frame qyParm_insetWidth:(CGFloat)qyParm_insetWidth;

- (void)qyFunc_setViewDataWithSigninModel:(QYCLA_SigninBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
