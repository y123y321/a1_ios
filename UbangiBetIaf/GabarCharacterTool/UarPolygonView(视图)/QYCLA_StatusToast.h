
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_StatusToast : UIView

@property (nonatomic, strong) UIColor *titleColor;
@property (nonatomic, strong) UIColor *messageColor;
@property (nonatomic, strong) UIFont *titleFont;
@property (nonatomic, strong) UIFont *messageFont;


+ (instancetype)qyFunc_showSuccessWithTitle:(NSString *)title message:(NSString *)message;

+ (instancetype)qyFunc_showFailureWithTitle:(NSString *)title message:(NSString *)message;

- (void)qyFunc_showView;

- (void)qyFunc_hideView;

@end

NS_ASSUME_NONNULL_END
