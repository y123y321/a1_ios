
#import <UIKit/UIKit.h>
#import "QYCLA_GradientButton.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_TeanagerModeStatusController : UIViewController


@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_operationButtion;

- (void)qyFunc_config;

- (void)qyFunc_operation;

@end

NS_ASSUME_NONNULL_END
