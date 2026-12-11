
#import <UIKit/UIKit.h>

@interface QYCLA_DACircularProgressView : UIView

@property(nonatomic, strong) UIColor *trackTintColor UI_APPEARANCE_SELECTOR;
@property(nonatomic, strong) UIColor *progressTintColor UI_APPEARANCE_SELECTOR;
@property(nonatomic, strong) UIColor *innerTintColor UI_APPEARANCE_SELECTOR;
@property(nonatomic) NSInteger qyParm_roundedCorners UI_APPEARANCE_SELECTOR; 
@property(nonatomic) CGFloat qyParm_thicknessRatio UI_APPEARANCE_SELECTOR;
@property(nonatomic) NSInteger qyParm_clockwiseProgress UI_APPEARANCE_SELECTOR; 
@property(nonatomic) CGFloat progress;

@property(nonatomic) CGFloat qyParm_indeterminateDuration UI_APPEARANCE_SELECTOR;
@property(nonatomic) NSInteger qyParm_indeterminate UI_APPEARANCE_SELECTOR; 

- (void)setProgress:(CGFloat)progress animated:(BOOL)animated;
- (void)setProgress:(CGFloat)progress animated:(BOOL)animated initialDelay:(CFTimeInterval)initialDelay;
- (void)setProgress:(CGFloat)progress animated:(BOOL)animated initialDelay:(CFTimeInterval)initialDelay withDuration:(CFTimeInterval)duration;

@end
