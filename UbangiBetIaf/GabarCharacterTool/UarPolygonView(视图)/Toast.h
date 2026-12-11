
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface Toast : UIView
@property (nonatomic, strong) NSString *qyParm_tipsTitle;
@property (nonatomic, strong) UIFont *qyParm_tipsFont;
@property (nonatomic, strong) UIColor *qyParm_tipsColor;
@property (nonatomic, strong) UIColor *bottomViewColor;


- (void)show;

+ (void)qyFunc_hideTipsFromeView:(UIView *)view;

+ (void)showTipsViewWithString:(NSString *)string;

//+ (void)showTipsViewWithString:(NSString *)string y:(CGFloat)y;;

+ (void)showTipsViewWithString:(NSString *)string qyParm_durationTime:(CGFloat)qyParm_durationTime;
+ (void)showTipsViewWithString:(NSString *)string enableClick:(BOOL)enableClick;

+ (void)showTipsViewWithString:(NSString *)string qyParm_durationTime:(CGFloat)qyParm_durationTime enableClick:(BOOL)enableClick;
+ (void)showTipsViewWithString:(NSString *)string withView:(UIView *)view enableClick:(BOOL)enableClick;
+ (void)showTipsViewWithString:(NSString *)string withView:(UIView *)view;

+ (void)qyParm_hideTips;




+ (void)showTipsViewWithString:(NSString *)string qyParm_durationTime:(CGFloat)qyParm_durationTime withView:(UIView *)view enableClick:(BOOL)enableClick y:(CGFloat)y;
@end

NS_ASSUME_NONNULL_END
