
#import <UIKit/UIKit.h>
#import "QYCLA_MyDecorationBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyDecorationHeaderView : UIView
@property (nonatomic, weak) UIView *containerView;

- (void)qyFunc_setViewDataWithModel:(QYCLA_MyDecorationBaseModel *)model;

- (void)qyFunc_setTitle:(NSString *)title;

- (void)qyFunc_setUpView;
@end

NS_ASSUME_NONNULL_END
