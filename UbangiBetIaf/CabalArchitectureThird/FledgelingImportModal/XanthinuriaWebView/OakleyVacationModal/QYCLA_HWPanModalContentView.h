
#import <UIKit/UIKit.h>
#import "HWPanModalPresentable.h"
#import "HWPanModalPresentationUpdateProtocol.h"
#import "UIViewController+NewTT_LayoutHelper.h"
@class QYCLA_HWPanModalContainerView;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HWPanModalContentView : UIView <HWPanModalPresentable, HWPanModalPresentationUpdateProtocol, HWPanModalPresentableLayoutProtocol>




- (void)presentInView:(nullable UIView *)view;




- (void)qyFunc_dismissAnimated:(BOOL)flag completion:(void (^)(void))completion;

@end

NS_ASSUME_NONNULL_END
