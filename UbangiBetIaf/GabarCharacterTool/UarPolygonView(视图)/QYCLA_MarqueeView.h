
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MarqueeView : UIView


- (void)setAttrStr:(NSAttributedString *)attr;
- (void)secSetAttrStr:(NSAttributedString *)attr;

@property (nonatomic, strong) NSArray *qyParm_marqueeTextArray;
@property (nonatomic, strong) UIColor *textColor;
@property (nonatomic, strong) UIFont *qyParm_textFont;
@property (nonatomic, assign) NSTextAlignment textAlignment;

@property(nonatomic, assign) BOOL qyParm_isLeft;

- (void)qyFunc_deallocView;

@end

NS_ASSUME_NONNULL_END
