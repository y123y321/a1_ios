
#import <UIKit/UIKit.h>
#import "QYCLA_ResponderTextView.h"
#import "QYCLA_GradientButton.h"

NS_ASSUME_NONNULL_BEGIN

#define TTextView_TextView_Height_Min 36
#define TTextView_TextView_Height_Max 80
#define TTextView_Height (49)
#define TTextView_Margin (TTextView_Height - TTextView_TextView_Height_Min) * 0.5


@class QYCLA_VoiceRoomTextView;
@protocol YZEVoiceRoomTextViewDelegate <NSObject>
- (void)qyFunc_textViewDidTouchFace:(QYCLA_VoiceRoomTextView *)textView;
- (void)qyFunc_textView:(QYCLA_VoiceRoomTextView *)textView didChangeInputHeight:(CGFloat)offset;
- (void)qyFunc_textView:(QYCLA_VoiceRoomTextView *)textView didSendMessage:(NSString *)text;
@end


@interface QYCLA_VoiceRoomTextView : UIView

@property (nonatomic, strong) UIView *qyParm_lineView;

@property (nonatomic, strong) QYCLA_ResponderTextView *qyParm_inputTextView;

@property (nonatomic, strong) UIButton *qyParm_faceButton;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_sendButton;

@property (nonatomic, weak) id<YZEVoiceRoomTextViewDelegate> delegate;
- (void)qyFunc_addEmoji:(NSString *)emoji;
- (void)qyFunc_backDelete;
- (void)qyFunc_clearInput;
- (NSString *)getInput;

@end

NS_ASSUME_NONNULL_END
