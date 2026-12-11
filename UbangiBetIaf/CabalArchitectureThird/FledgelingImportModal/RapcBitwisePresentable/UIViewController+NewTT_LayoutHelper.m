
#import "UIViewController+NewTT_LayoutHelper.h"
#import "QYCLA_HWPanModalPresentationController.h"
#import "UIViewController+NewTT_PanModalDefault.h"

@implementation UIViewController (LayoutHelper)

- (CGFloat)qyParm_topLayoutOffset {
	return [UIApplication sharedApplication].keyWindow.rootViewController.topLayoutGuide.length;
}

- (CGFloat)bottomLayoutOffset {
	return [UIApplication sharedApplication].keyWindow.rootViewController.bottomLayoutGuide.length;
}

- (QYCLA_HWPanModalPresentationController *)qyParm_hw_presentedVC {
    



    
    



    if (self.presentingViewController) {
        return [self hw_getPanModalPresentationController];
    } else {
        return nil;
    }
}

- (QYCLA_HWPanModalPresentationController *)hw_getPanModalPresentationController {
    UIViewController *ancestorsVC;
    
    if (self.splitViewController) {
        ancestorsVC = self.splitViewController;
    } else if (self.navigationController) {
        ancestorsVC = self.navigationController;
    } else if (self.tabBarController) {
        ancestorsVC = self.tabBarController;
    } else {
        ancestorsVC = self;
    }
    
    if ([ancestorsVC.presentationController isMemberOfClass:QYCLA_HWPanModalPresentationController.class]) {
        return (QYCLA_HWPanModalPresentationController *) ancestorsVC.presentationController;
    }
    return nil;
}




- (CGFloat)qyParm_shortFormYPos {
    if (UIAccessibilityIsVoiceOverRunning()) {
        return self.qyParm_longFormYPos;
    } else {
    	CGFloat qyParm_shortFormYPos = [self topMarginFromPanModalHeight:[self shortFormHeight]] + [self topOffset];
		return MAX(qyParm_shortFormYPos, self.qyParm_longFormYPos);
    }
}

- (CGFloat)qyParm_longFormYPos {
	return MAX([self topMarginFromPanModalHeight:[self longFormHeight]], [self topMarginFromPanModalHeight:PanModalHeightMake(PanModalHeightTypeMax, 0)]) + [self topOffset];
}




- (CGFloat)bottomYPos {
	if (self.qyParm_hw_presentedVC.containerView) {
		return self.qyParm_hw_presentedVC.containerView.bounds.size.height - [self topOffset];
	}
	return self.view.bounds.size.height;
}

- (CGFloat)topMarginFromPanModalHeight:(PanModalHeight)panModalHeight {
	switch (panModalHeight.heightType) {
		case PanModalHeightTypeMax:
			return 0.0f;
		case PanModalHeightTypeMaxTopInset:
			return panModalHeight.height;
		case PanModalHeightTypeContent:
			return self.bottomYPos - (panModalHeight.height + self.bottomLayoutOffset);
		case PanModalHeightTypeContentIgnoringSafeArea:
			return self.bottomYPos - panModalHeight.height;
		case PanModalHeightTypeIntrinsic:
		{
			[self.view layoutIfNeeded];

            CGSize targetSize = CGSizeMake(self.qyParm_hw_presentedVC.containerView ? self.qyParm_hw_presentedVC.containerView.bounds.size.width : [UIScreen mainScreen].bounds.size.width, UILayoutFittingCompressedSize.height);
            CGFloat qyParm_intrinsicHeight = [self.view systemLayoutSizeFittingSize:targetSize].height;
			return self.bottomYPos - (qyParm_intrinsicHeight + self.bottomLayoutOffset);
		}
		default:
			return 0;
	}
}

@end
