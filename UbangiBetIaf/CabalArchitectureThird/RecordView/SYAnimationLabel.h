
#import <UIKit/UIKit.h>

@interface SYAnimationLabel : UILabel

@property (nonatomic, assign) NSTimeInterval duration;




- (void)animationTextStartValue:(CGFloat)fromValue endValue:(CGFloat)toValue duration:(CGFloat)duration complete:(void (^)(UILabel *label, CGFloat value))complete;

@end
