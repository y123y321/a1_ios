
#define  DEFAULT_LEFT_INSET 5
#define  DEFAULT_TOP_INSET 8

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PlaceholderTextView : UITextView

@property (nonatomic, assign) BOOL isLine;


@property (nonatomic, copy) NSString *placeholder;



@property (nonatomic, strong) UIColor *qyParm_placeholderColor;
@property (nonatomic, assign) NSInteger maxNumberOfWords;
@property (nonatomic, assign) BOOL showTips;

@property (nonatomic, strong) UIColor *qyParm_tipsColor;

@end

NS_ASSUME_NONNULL_END
