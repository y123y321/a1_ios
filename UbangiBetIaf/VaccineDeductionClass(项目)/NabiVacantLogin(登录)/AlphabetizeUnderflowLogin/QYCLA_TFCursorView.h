
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_TFCursorView : UIView

@property (nonatomic, copy, readonly) NSString *code;

@property(nonatomic, copy) void (^enterEnd)(NSString *);


- (instancetype)initWithCount:(NSInteger)count margin:(CGFloat)margin;

- (instancetype)init UNAVAILABLE_ATTRIBUTE;
+ (instancetype)new UNAVAILABLE_ATTRIBUTE;


- (void)clickMaskView;
@end
@interface HWCursorLabel : UILabel

@property (nonatomic, weak, readonly) UIView *cursorView;

- (void)startAnimating;
- (void)stopAnimating;

@end

NS_ASSUME_NONNULL_END
