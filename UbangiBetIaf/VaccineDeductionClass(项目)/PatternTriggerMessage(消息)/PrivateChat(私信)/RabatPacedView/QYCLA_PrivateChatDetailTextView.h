
#import <UIKit/UIKit.h>
#import "QYCLA_ResponderTextView.h"


#define TTextView_Height (100)
#define TTextView_Margin 12
#define TTextView_TextView_Height_Min (36)
#define TTextView_TextView_Height_Max 80

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_PrivateChatDetailTextView;
@protocol YZEPrivateChatDetailTextViewDelegate <NSObject>

- (void)qyFunc_textViewDidTouchHi:(QYCLA_PrivateChatDetailTextView *)textView;
- (void)qyFunc_textViewDidTouchFace:(QYCLA_PrivateChatDetailTextView *)textView;
- (void)qyFunc_textViewDidTouchPhoto:(QYCLA_PrivateChatDetailTextView *)textView;
- (void)qyFunc_textViewDidTouchVideo:(QYCLA_PrivateChatDetailTextView *)textView;
- (void)qyFunc_textViewDidTouchGift:(QYCLA_PrivateChatDetailTextView *)textView;
- (void)qyFunc_textViewDidTouchMore:(QYCLA_PrivateChatDetailTextView *)textView;
- (void)qyFunc_textViewDidTouchVoice:(QYCLA_PrivateChatDetailTextView *)textView;
- (void)qyFunc_textView:(QYCLA_PrivateChatDetailTextView *)textView didChangeInputHeight:(CGFloat)offset;
- (void)qyFunc_textView:(QYCLA_PrivateChatDetailTextView *)textView didSendMessage:(NSString *)text;
- (void)qyFunc_textView:(QYCLA_PrivateChatDetailTextView *)textView didSendVoice:(NSString *)path;
- (void)qyFunc_textViewDidCallVoice;
- (void)qyFunc_textViewDidTaskPhoto;

@end

@interface QYCLA_PrivateChatDetailTextView : UIView

@property (nonatomic, weak) id<YZEPrivateChatDetailTextViewDelegate> delegate;

@property (nonatomic, strong) QYCLA_ResponderTextView *qyParm_inputTextView;
@property (nonatomic, strong) UIButton *qyParm_recordButton;
@property (nonatomic, strong) UIButton *qyParm_keyboardButton;
@property (nonatomic, strong) UIButton *qyParm_micButton;
@property (nonatomic, strong) UIButton *qyParm_callButton;
@property (nonatomic, strong) UIButton *qyParm_photoButton;
@property (nonatomic, strong) UIButton *qyParm_videoButton;
@property (nonatomic, strong) UIButton *qyParm_faceButton;
@property (nonatomic, strong) UIButton *qyParm_giftButton;
@property (nonatomic, strong) UIButton *qyParm_moreButton;
@property (nonatomic, strong) UIButton *qyParm_cameraBtn;

@property (nonatomic, assign) BOOL qyParm_isDefaultVoice;

- (void)qyFunc_addEmoji:(NSString *)emoji;
- (void)qyFunc_backDelete;
- (void)qyFunc_clearInput;
- (NSString *)getInput;

- (void)qyFunc_layoutButton:(CGFloat)height;

- (void)qyFunc_deallocView;
- (void)qyFunc_sxDetail;
@end

NS_ASSUME_NONNULL_END
