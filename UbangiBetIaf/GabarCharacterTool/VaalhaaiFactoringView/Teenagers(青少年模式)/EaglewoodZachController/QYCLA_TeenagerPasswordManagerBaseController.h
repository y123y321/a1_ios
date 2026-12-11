
#import <UIKit/UIKit.h>
#import "QYCLA_CLPasswordInputView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_TeenagerPasswordManagerBaseController : UIViewController
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) QYCLA_CLPasswordInputView *qyParm_passwordView;

- (void)qyFunc_config;

- (void)qyFunc_didCompleteInputPassword:(NSString *)password;

@end

NS_ASSUME_NONNULL_END
