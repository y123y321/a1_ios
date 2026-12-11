
#import <UIKit/UIKit.h>
#import "HWPanModalPresentable.h"

@class QYCLA_HWPanModalContentView;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HWPanModalContainerView : UIView

- (instancetype)initWithPresentingView:(UIView *)qyParm_presentingView contentView:(QYCLA_HWPanModalContentView<HWPanModalPresentable> *)contentView;

- (void)show;

- (void)qyFunc_dismissAnimated:(BOOL)flag completion:(void (^)(void))completion;

- (void)setNeedsLayoutUpdate;

- (void)transitionToState:(PresentationState)state animated:(BOOL)animated;

- (void)setScrollableContentOffset:(CGPoint)offset animated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
