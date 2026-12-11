
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_BaseGiftFunctionView;
@protocol YZEBaseGiftFunctionViewDelegate <NSObject>

- (void)qyFunc_didTouchToChooseCountWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView;

- (void)qyFunc_didTouchToSendGiftWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView;

- (void)qyFunc_didChangeGiftCountWithFunctionView:(NSString *)qyParm_giftCount;

- (void)qyFunc_didBackWithFunctionView:(BOOL)showCount;

- (void)qyFunc_didTouchToOneClickGiveWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView;

@end

@interface QYCLA_BaseGiftFunctionView : UIView

@property (nonatomic, weak) UIButton *qyParm_sendButton;

@property (nonatomic, weak) UIButton *qyParm_cancelButton;

@property (nonatomic, weak) UIButton *qyParm_chooseButton;

@property (nonatomic, weak) UITextField *qyParm_countTextField;

- (void)qyFunc_byDraw;

- (void)qyFunc_showCount;

@property (nonatomic, weak) id<YZEBaseGiftFunctionViewDelegate> delegate;

- (void)qyFunc_changeToScore:(BOOL)qyParm_isScore;
- (void)qyFunc_updateCoin;
- (void)qyFunc_updateCount:(NSString *)count;
- (void)qyFunc_recharge;


- (void)showOneClickBtn:(BOOL)show;

- (void)qyFunc_showLoadingOnSendBtn;

- (void)qyFunc_removeLoadingOnSendBtn;

@end

NS_ASSUME_NONNULL_END


