
#define TTextView_Height (100)
#define TTextView_Margin 6.5
#define TTextView_TextView_Height_Min (36)
#define TTextView_TextView_Height_Max 80

#define HEADLINE_PRICE 1000

#import <UIKit/UIKit.h>
#import "QYCLA_ResponderTextView.h"

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_HotChatDetailTextView;
@protocol YZEHotChatDetailTextViewDelegate <NSObject>

- (void)qyFunc_textView:(QYCLA_HotChatDetailTextView *)textView didChangeInputHeight:(CGFloat)offset;
- (void)qyFunc_textView:(QYCLA_HotChatDetailTextView *)textView didSendMessage:(NSString *)text;

- (void)qyFunc_textViewDidTouchFace:(QYCLA_HotChatDetailTextView *)textView;
@end

@interface QYCLA_HotChatDetailTextView : UIView
@property (nonatomic, weak) id<YZEHotChatDetailTextViewDelegate> delegate;

@property (nonatomic, strong) QYCLA_ResponderTextView *qyParm_inputTextView;

@property (nonatomic, strong) UIButton *qyParm_faceButton;

@property (nonatomic, strong) UIButton *qyParm_sendButton;


- (void)qyFunc_addEmoji:(NSString *)emoji;
- (void)qyFunc_backDelete;
- (void)qyFunc_clearInput;
- (NSString *)getInput;

- (void)qyFunc_layoutButton:(CGFloat)height;

- (void)qyFunc_deallocView;
- (void)qyFunc_updateHeadLineTips:(NSString *)headLineTips;

- (void)setSendIntervalSecond:(NSInteger)second;
@end

NS_ASSUME_NONNULL_END
