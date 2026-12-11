
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomInputView.h"
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_InputMaskView;
@protocol YZEInputMaskViewDelegate <NSObject>

- (void)qyFunc_inputView:(QYCLA_InputMaskView *)inputView didSendMessage:(NSString *)message;

- (void)qyFunc_inputView:(QYCLA_InputMaskView *)inputController type:(NSString *)type didSendMessage:(NSInteger)num;
@end

@interface QYCLA_InputMaskView : UIView<YZEVoiceRoomInputViewDelegate>
@property (nonatomic, strong) QYCLA_VoiceRoomInputView *qyParm_roomInputView;
@property (nonatomic, weak) id<YZEInputMaskViewDelegate> delegate;

- (void)qyFunc_becomeFirstResponder;

- (void)qyFunc_didTouchToResign;

- (void)qyFunc_sendMessage:(NSString *)message;

- (void)qyFunc_setUpView;

@end

NS_ASSUME_NONNULL_END
