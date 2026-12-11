
#import <UIKit/UIKit.h>
#import "QYCLA_HNResponderTextView.h"
#import "QYCLA_GradientButton.h"


NS_ASSUME_NONNULL_BEGIN

#define TTextView_Height (49)
#define TTextView_Margin 6
#define TTextView_TextView_Height_Min (TTextView_Height - 2 * TTextView_Margin)
#define TTextView_TextView_Height_Max 80

@class QYCLA_HNZoneDetailTextView;
@protocol HNZoneDetailTextViewDelegate <NSObject>
- (void)qyFunc_textViewDidTouchFace:(QYCLA_HNZoneDetailTextView *)textView;
- (void)qyFunc_textView:(QYCLA_HNZoneDetailTextView *)textView didChangeInputHeight:(CGFloat)offset;
- (void)qyFunc_textView:(QYCLA_HNZoneDetailTextView *)textView didSendMessage:(NSString *)text;
@end

@interface QYCLA_HNZoneDetailTextView : UIView

@property (nonatomic, strong) UIView *qyParm_bgView;

@property (nonatomic, strong) UIView *qyParm_lineView;

@property (nonatomic, strong) QYCLA_HNResponderTextView *qyParm_inputTextView;

@property (nonatomic, strong) UIButton *qyParm_faceButton;
@property (nonatomic, strong) QYCLA_GradientButton *qyParm_sendButton;

@property (nonatomic, weak) id<HNZoneDetailTextViewDelegate> delegate;
- (void)qyFunc_addEmoji:(NSString *)emoji;
- (void)qyFunc_backDelete;
- (void)qyFunc_clearInput;
- (NSString *)getInput;
@end

NS_ASSUME_NONNULL_END
