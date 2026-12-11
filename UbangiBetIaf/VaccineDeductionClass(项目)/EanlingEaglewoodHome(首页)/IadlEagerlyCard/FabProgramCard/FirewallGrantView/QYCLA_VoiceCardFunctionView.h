
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class  QYCLA_VoiceCardFunctionView;
@protocol YZEVoiceCardFunctionViewDelegate <NSObject>

- (void)qyFunc_didTouchDonotLikeWithFunctionView:(QYCLA_VoiceCardFunctionView *)qyParm_functionView;

- (void)qyFunc_didTouchLikeWithFunctionView:(QYCLA_VoiceCardFunctionView *)qyParm_functionView;

- (void)qyFunc_didTouchChatWithFunctionView:(QYCLA_VoiceCardFunctionView *)qyParm_functionView;

@end

@interface QYCLA_VoiceCardFunctionView : UIView

@property (nonatomic, weak) id<YZEVoiceCardFunctionViewDelegate> delegate;

- (void)qyFunc_setButtonEnable:(BOOL)enbble;

@end

NS_ASSUME_NONNULL_END
