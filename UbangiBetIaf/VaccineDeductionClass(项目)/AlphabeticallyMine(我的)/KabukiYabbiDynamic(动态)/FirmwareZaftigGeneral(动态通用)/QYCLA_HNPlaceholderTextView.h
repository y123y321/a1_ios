
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_HNPlaceholderTextView;
@protocol HNPlaceholderTextViewDelegate <UITextViewDelegate>

- (void)qyFunc_textViewDidChange:(QYCLA_HNPlaceholderTextView *)textView;

@end

@interface QYCLA_HNPlaceholderTextView : UITextView



@property (nonatomic, copy) NSString *placeholder;



@property (nonatomic, strong) UIColor *qyParm_placeholderColor;
@property (nonatomic, assign) NSInteger maxNumberOfWords;
@property (nonatomic, assign) BOOL qyParm_hideTips;
@property (nonatomic, weak) id <HNPlaceholderTextViewDelegate> placeholderDelegate;

@end

NS_ASSUME_NONNULL_END
