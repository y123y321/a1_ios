
#import <UIKit/UIKit.h>






#define IsTextContainFace(text) [text containsString:@"["] &&  [text containsString:@"]"] && [[text substringFromIndex:text.length - 1] isEqualToString:@"]"]

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_ResponderTextView;
@protocol YZEResponderTextViewDelegate <UITextViewDelegate>

- (void)qyFunc_textViewDeleteBackward:(QYCLA_ResponderTextView *)textView;

@end

@interface QYCLA_ResponderTextView : UITextView

@property (nonatomic ,weak) id<YZEResponderTextViewDelegate> delegate;

@property (nonatomic, weak) UIResponder *qyParm_overrideNextResponder;

@property (nonatomic, copy) NSString *qyParm_placeHolder;

@property (nonatomic, strong) UIColor *qyParm_placeholderTextColor;

- (NSUInteger)numberOfLinesOfText;
@end

NS_ASSUME_NONNULL_END
