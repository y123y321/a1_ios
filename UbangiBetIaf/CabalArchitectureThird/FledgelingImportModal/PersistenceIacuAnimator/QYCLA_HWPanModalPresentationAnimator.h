
#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import "QYCLA_HWPanModalPresentationDelegate.h"

typedef NS_ENUM(NSInteger, TransitionStyle) {
	TransitionStylePresentation,
	TransitionStyleDismissal,
};

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HWPanModalPresentationAnimator : NSObject <UIViewControllerAnimatedTransitioning>

- (instancetype)initWithTransitionStyle:(TransitionStyle)qyParm_transitionStyle qyParm_interactiveMode:(PanModalInteractiveMode)mode;

- (instancetype)init NS_UNAVAILABLE;
- (instancetype)new NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
