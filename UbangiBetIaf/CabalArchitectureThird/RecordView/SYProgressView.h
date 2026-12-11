//  https://github.com/potato512/SYProgressView

#import <UIKit/UIKit.h>
#import "SYAnimationLabel.h"

@interface SYProgressView : UIView

@property (nonatomic, strong) UIColor *defaultColor;
@property (nonatomic, strong) UIColor *progressColor;
@property (nonatomic, strong) UIColor *lineColor;
@property (nonatomic, assign) CGFloat lineWidth;

@property (nonatomic, assign) BOOL animationText;
@property (nonatomic, strong) SYAnimationLabel *label;

@property (nonatomic, strong) NSArray <UIColor *> *colorsGradient;
@property (nonatomic, assign) BOOL showGradient;

@property (nonatomic, assign) BOOL showSpace;
@property (nonatomic, assign) CGFloat spaceWidth;

@property (nonatomic, assign) BOOL isAnimation;




- (void)initializeProgress;

@end
