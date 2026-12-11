

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UITextView (XZTextView)

@property (nonatomic,strong) NSString *placeholder;
@property (nonatomic,strong) UIFont *placeholderFont;

@property (copy, nonatomic) NSNumber *qyParm_limitLength;

@property (assign, nonatomic) NSTextAlignment qyParm_placeholderAlignment;

@property (nonatomic,strong) NSString *dataText;

@end

NS_ASSUME_NONNULL_END
