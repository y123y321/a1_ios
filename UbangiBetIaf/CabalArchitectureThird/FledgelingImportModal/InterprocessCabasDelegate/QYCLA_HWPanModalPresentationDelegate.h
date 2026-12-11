
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@class QYCLA_HWPanModalInteractiveAnimator;

typedef NS_ENUM(NSInteger, PanModalInteractiveMode) {
    PanModalInteractiveModeNone,
    PanModalInteractiveModeSideslip,    
    PanModalInteractiveModeDragDown,    
};

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HWPanModalPresentationDelegate : NSObject <UIViewControllerTransitioningDelegate, UIAdaptivePresentationControllerDelegate, UIPopoverPresentationControllerDelegate>

@property (nonatomic, assign) BOOL qyParm_interactive;
@property (nonatomic, assign) PanModalInteractiveMode qyParm_interactiveMode;
@property (nonnull, nonatomic, strong, readonly) QYCLA_HWPanModalInteractiveAnimator *qyParm_interactiveDismissalAnimator;

@end

NS_ASSUME_NONNULL_END
