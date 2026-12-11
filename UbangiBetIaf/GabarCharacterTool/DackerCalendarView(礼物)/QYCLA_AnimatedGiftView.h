
#import <UIKit/UIKit.h>
#import "QYCLA_BaseGiftModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_AnimatedGiftView : UIView


- (void)qyFunc_showAnimatedWithModel:(QYCLA_BaseGiftDetailModel *)model;

- (void)qyFunc_hideView;


- (void)qyFunc_startAnimation;

@end

NS_ASSUME_NONNULL_END
