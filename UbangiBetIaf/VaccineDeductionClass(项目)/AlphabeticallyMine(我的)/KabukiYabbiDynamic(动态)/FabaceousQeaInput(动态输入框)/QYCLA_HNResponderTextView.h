
#import <UIKit/UIKit.h>



#define IsTextContainFace(text) [text containsString:@"["] &&  [text containsString:@"]"] && [[text substringFromIndex:text.length - 1] isEqualToString:@"]"]
NS_ASSUME_NONNULL_BEGIN

@class QYCLA_HNResponderTextView;
@protocol HNResponderTextViewDelegate <UITextViewDelegate>

- (void)qyFunc_textViewDeleteBackward:(QYCLA_HNResponderTextView *)textView;

@end

@interface QYCLA_HNResponderTextView : UITextView

@property (nonatomic ,weak) id<HNResponderTextViewDelegate> delegate;

@property (nonatomic, weak) UIResponder *qyParm_overrideNextResponder;

@property (nonatomic, copy) NSString *qyParm_placeHolder;

@property (nonatomic, strong) UIColor *qyParm_placeholderTextColor;

- (NSUInteger)numberOfLinesOfText;
@end

NS_ASSUME_NONNULL_END
