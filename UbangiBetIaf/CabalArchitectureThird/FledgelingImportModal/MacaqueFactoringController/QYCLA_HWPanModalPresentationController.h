
#import <UIKit/UIKit.h>
#import "HWPanModalPresentable.h"

NS_ASSUME_NONNULL_BEGIN


@interface QYCLA_HWPanModalPresentationController : UIPresentationController

- (void)setNeedsLayoutUpdate;

- (void)transitionToState:(PresentationState)state animated:(BOOL)animated;

- (void)setScrollableContentOffset:(CGPoint)offset animated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
