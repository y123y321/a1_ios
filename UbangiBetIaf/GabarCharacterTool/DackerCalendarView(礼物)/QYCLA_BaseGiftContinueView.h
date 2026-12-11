
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@class QYCLA_BaseGiftContinueView;

@protocol YZEBaseGiftContinueViewDelegate <NSObject>

- (void)qyFunc_didTouchContinueWithView:(QYCLA_BaseGiftContinueView *)qyParm_continueView;

- (void)qyFunc_didEndContinueWithView:(QYCLA_BaseGiftContinueView *)qyParm_continueView;

@end

@interface QYCLA_BaseGiftContinueView : UIView

@property (nonatomic, weak) UIButton *qyParm_continueButton;
@property (nonatomic, weak) id<YZEBaseGiftContinueViewDelegate> delegate;

- (void)qyFunc_showContinueView;

- (void)qyFunc_hideContinueView;

- (void)qyFunc_setContinueContentWithNumber:(NSString *)number;
@end

NS_ASSUME_NONNULL_END
