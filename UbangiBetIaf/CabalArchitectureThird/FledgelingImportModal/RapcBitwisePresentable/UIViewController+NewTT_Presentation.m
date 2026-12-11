
#import "UIViewController+NewTT_Presentation.h"
#import "UIViewController+NewTT_LayoutHelper.h"
#import "QYCLA_HWPanModalPresentationController.h"

@interface UIViewController ()

@end

@implementation UIViewController (Presentation)

- (void)hw_panModalTransitionTo:(PresentationState)state {
    if (!self.qyParm_hw_presentedVC) return;
    [self.qyParm_hw_presentedVC transitionToState:state animated:YES];
}

- (void)hw_panModalTransitionTo:(PresentationState)state animated:(BOOL)animated {
    if (!self.qyParm_hw_presentedVC) return;
    [self.qyParm_hw_presentedVC transitionToState:state animated:animated];
}

- (void)hw_panModalSetContentOffset:(CGPoint)offset animated:(BOOL)animated {
    if (!self.qyParm_hw_presentedVC) return;
    [self.qyParm_hw_presentedVC setScrollableContentOffset:offset animated:animated];
}


- (void)hw_panModalSetContentOffset:(CGPoint)offset {
    if (!self.qyParm_hw_presentedVC) return;
    [self.qyParm_hw_presentedVC setScrollableContentOffset:offset animated:YES];
}

- (void)hw_panModalSetNeedsLayoutUpdate {
    if (!self.qyParm_hw_presentedVC) return;
    [self.qyParm_hw_presentedVC setNeedsLayoutUpdate];
}

@end
