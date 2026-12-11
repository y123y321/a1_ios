
#import "QYCLA_DACircularProgressView.h"

#import <QuartzCore/QuartzCore.h>

@interface DACircularProgressLayer : CALayer

@property(nonatomic, strong) UIColor *trackTintColor;
@property(nonatomic, strong) UIColor *progressTintColor;
@property(nonatomic, strong) UIColor *innerTintColor;
@property(nonatomic) NSInteger qyParm_roundedCorners;
@property(nonatomic) CGFloat qyParm_thicknessRatio;
@property(nonatomic) CGFloat progress;
@property(nonatomic) NSInteger qyParm_clockwiseProgress;

@end

@implementation DACircularProgressLayer

@dynamic trackTintColor;
@dynamic progressTintColor;
@dynamic innerTintColor;
@dynamic qyParm_roundedCorners;
@dynamic qyParm_thicknessRatio;
@dynamic progress;
@dynamic qyParm_clockwiseProgress;

+ (BOOL)needsDisplayForKey:(NSString *)key
{
    if ([key isEqualToString:kHMD("progress")]) {

        return YES;
    } else {
        return [super needsDisplayForKey:key];
    }
}

- (void)drawInContext:(CGContextRef)context
{
    CGRect rect = self.bounds;
    CGPoint centerPoint = CGPointMake(rect.size.width / 2.0f, rect.size.height / 2.0f);
    CGFloat radius = MIN(rect.size.height, rect.size.width) / 2.0f;
    
    BOOL clockwise = (self.qyParm_clockwiseProgress != 0);
    
    CGFloat progress = MIN(self.progress, 1.0f - FLT_EPSILON);
    CGFloat radians = 0;
    if (clockwise) {
        radians = (float)((progress * 2.0f * M_PI) - M_PI_2);
    } else {
        radians = (float)(3 * M_PI_2 - (progress * 2.0f * M_PI));
    }
    
    CGContextSetFillColorWithColor(context, self.trackTintColor.CGColor);
    CGMutablePathRef trackPath = CGPathCreateMutable();
    CGPathMoveToPoint(trackPath, NULL, centerPoint.x, centerPoint.y);
    CGPathAddArc(trackPath, NULL, centerPoint.x, centerPoint.y, radius, (float)(2.0f * M_PI), 0.0f, TRUE);
    CGPathCloseSubpath(trackPath);
    CGContextAddPath(context, trackPath);
    CGContextFillPath(context);
    CGPathRelease(trackPath);
    
    if (progress > 0.0f) {
        CGContextSetFillColorWithColor(context, self.progressTintColor.CGColor);
        CGMutablePathRef progressPath = CGPathCreateMutable();
        CGPathMoveToPoint(progressPath, NULL, centerPoint.x, centerPoint.y);
        CGPathAddArc(progressPath, NULL, centerPoint.x, centerPoint.y, radius, (float)(3.0f * M_PI_2), radians, !clockwise);
        CGPathCloseSubpath(progressPath);
        CGContextAddPath(context, progressPath);
        CGContextFillPath(context);
        CGPathRelease(progressPath);
    }
    
    if (progress > 0.0f && self.qyParm_roundedCorners) {
        CGFloat pathWidth = radius * self.qyParm_thicknessRatio;
        CGFloat qyParm_xOffset = radius * (1.0f + ((1.0f - (self.qyParm_thicknessRatio / 2.0f)) * cosf(radians)));
        CGFloat qyParm_yOffset = radius * (1.0f + ((1.0f - (self.qyParm_thicknessRatio / 2.0f)) * sinf(radians)));
        CGPoint endPoint = CGPointMake(qyParm_xOffset, qyParm_yOffset);
        
        CGRect startEllipseRect = (CGRect) {
            .origin.x = centerPoint.x - pathWidth / 2.0f,
            .origin.y = 0.0f,
            .size.width = pathWidth,
            .size.height = pathWidth
        };
        CGContextAddEllipseInRect(context, startEllipseRect);
        CGContextFillPath(context);
        
        CGRect endEllipseRect = (CGRect) {
            .origin.x = endPoint.x - pathWidth / 2.0f,
            .origin.y = endPoint.y - pathWidth / 2.0f,
            .size.width = pathWidth,
            .size.height = pathWidth
        };
        CGContextAddEllipseInRect(context, endEllipseRect);
        CGContextFillPath(context);
    }

    CGContextSetBlendMode(context, kCGBlendModeClear);
    CGFloat innerRadius = radius * (1.0f - self.qyParm_thicknessRatio);
    CGRect clearRect = (CGRect) {
        .origin.x = centerPoint.x - innerRadius,
        .origin.y = centerPoint.y - innerRadius,
        .size.width = innerRadius * 2.0f,
        .size.height = innerRadius * 2.0f
    };
    CGContextAddEllipseInRect(context, clearRect);
    CGContextFillPath(context);

    if (self.innerTintColor) {
        CGContextSetBlendMode(context, kCGBlendModeNormal);
        CGContextSetFillColorWithColor(context, [self.innerTintColor CGColor]);
        CGContextAddEllipseInRect(context, clearRect);
        CGContextFillPath(context);
    }
}

@end

#if __IPHONE_OS_VERSION_MAX_ALLOWED >= 100000
@interface QYCLA_DACircularProgressView () <CAAnimationDelegate>
#else
@interface QYCLA_DACircularProgressView ()
#endif

@end

@implementation QYCLA_DACircularProgressView

+ (void) initialize
{
    if (self == [QYCLA_DACircularProgressView class]) {
        QYCLA_DACircularProgressView *circularProgressViewAppearance = [QYCLA_DACircularProgressView appearance];
        [circularProgressViewAppearance setTrackTintColor:[[UIColor whiteColor] colorWithAlphaComponent:0.3f]];
        [circularProgressViewAppearance setProgressTintColor:[UIColor whiteColor]];
        [circularProgressViewAppearance setInnerTintColor:nil];
        [circularProgressViewAppearance setBackgroundColor:[UIColor clearColor]];
        [circularProgressViewAppearance setQyParm_thicknessRatio:0.3f];
        [circularProgressViewAppearance setQyParm_roundedCorners:NO];
        [circularProgressViewAppearance setQyParm_clockwiseProgress:YES];
        
        [circularProgressViewAppearance setQyParm_indeterminateDuration:2.0f];
        [circularProgressViewAppearance setQyParm_indeterminate:NO];
    }
}

+ (Class)layerClass
{
    return [DACircularProgressLayer class];
}

- (DACircularProgressLayer *)circularProgressLayer
{
    return (DACircularProgressLayer *)self.layer;
}

- (id)init
{
    return [super initWithFrame:CGRectMake(0.0f, 0.0f, 40.0f, 40.0f)];
}

- (void)didMoveToWindow
{
    [super didMoveToWindow];
    CGFloat windowContentsScale = self.window.screen.scale;
    self.circularProgressLayer.contentsScale = windowContentsScale;
    [self.circularProgressLayer setNeedsDisplay];
}



- (CGFloat)progress
{
    return self.circularProgressLayer.progress;
}

- (void)setProgress:(CGFloat)progress
{
    [self setProgress:progress animated:NO];
}

- (void)setProgress:(CGFloat)progress animated:(BOOL)animated
{
    [self setProgress:progress animated:animated initialDelay:0.0];
}

- (void)setProgress:(CGFloat)progress
           animated:(BOOL)animated
       initialDelay:(CFTimeInterval)initialDelay
{
    CGFloat pinnedProgress = MIN(MAX(progress, 0.0f), 1.0f);
    [self setProgress:progress
             animated:animated
         initialDelay:initialDelay
         withDuration:fabs(self.progress - pinnedProgress)];
}

- (void)setProgress:(CGFloat)progress
           animated:(BOOL)animated
       initialDelay:(CFTimeInterval)initialDelay
       withDuration:(CFTimeInterval)duration
{
    [self.layer removeAnimationForKey:kHMD("indeterminateAnimation")];

    [self.circularProgressLayer removeAnimationForKey:kHMD("progress")];

    
    CGFloat pinnedProgress = MIN(MAX(progress, 0.0f), 1.0f);
    if (animated) {
        CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:kHMD("progress")];

        animation.duration = duration;
        animation.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        animation.fillMode = kCAFillModeForwards;
        animation.fromValue = [NSNumber numberWithFloat:self.progress];
        animation.toValue = [NSNumber numberWithFloat:pinnedProgress];
        animation.beginTime = CACurrentMediaTime() + initialDelay;
        animation.delegate = self;
        [self.circularProgressLayer addAnimation:animation forKey:kHMD("progress")];

    } else {
        [self.circularProgressLayer setNeedsDisplay];
        self.circularProgressLayer.progress = pinnedProgress;
    }
}

- (void)animationDidStop:(CAAnimation *)animation finished:(BOOL)flag
{
   NSNumber *pinnedProgressNumber = [animation valueForKey:kHMD("toValue")];

   self.circularProgressLayer.progress = [pinnedProgressNumber floatValue];
}



- (UIColor *)trackTintColor
{
    return self.circularProgressLayer.trackTintColor;
}

- (void)setTrackTintColor:(UIColor *)trackTintColor
{
    self.circularProgressLayer.trackTintColor = trackTintColor;
    [self.circularProgressLayer setNeedsDisplay];
}

- (UIColor *)progressTintColor
{
    return self.circularProgressLayer.progressTintColor;
}

- (void)setProgressTintColor:(UIColor *)progressTintColor
{
    self.circularProgressLayer.progressTintColor = progressTintColor;
    [self.circularProgressLayer setNeedsDisplay];
}

- (UIColor *)innerTintColor
{
    return self.circularProgressLayer.innerTintColor;
}

- (void)setInnerTintColor:(UIColor *)innerTintColor
{
    self.circularProgressLayer.innerTintColor = innerTintColor;
    [self.circularProgressLayer setNeedsDisplay];
}

- (NSInteger)qyParm_roundedCorners
{
    return self.qyParm_roundedCorners;
}

- (void)setQyParm_roundedCorners:(NSInteger)qyParm_roundedCorners
{
    self.circularProgressLayer.qyParm_roundedCorners = qyParm_roundedCorners;
    [self.circularProgressLayer setNeedsDisplay];
}

- (CGFloat)qyParm_thicknessRatio
{
    return self.circularProgressLayer.qyParm_thicknessRatio;
}

- (void)setQyParm_thicknessRatio:(CGFloat)qyParm_thicknessRatio
{
    self.circularProgressLayer.qyParm_thicknessRatio = MIN(MAX(qyParm_thicknessRatio, 0.f), 1.f);
    [self.circularProgressLayer setNeedsDisplay];
}

- (NSInteger)qyParm_indeterminate
{
    CAAnimation *spinAnimation = [self.layer animationForKey:kHMD("indeterminateAnimation")];

    return (spinAnimation == nil ? 0 : 1);
}

- (void)setQyParm_indeterminate:(NSInteger)qyParm_indeterminate
{
    if (qyParm_indeterminate) {
        if (!self.qyParm_indeterminate) {
            CABasicAnimation *spinAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation")];

            spinAnimation.byValue = [NSNumber numberWithDouble:qyParm_indeterminate > 0 ? 2.0f*M_PI : -2.0f*M_PI];
            spinAnimation.duration = self.qyParm_indeterminateDuration;
            spinAnimation.repeatCount = HUGE_VALF;
            [self.layer addAnimation:spinAnimation forKey:kHMD("indeterminateAnimation")];

        }
    } else {
        [self.layer removeAnimationForKey:kHMD("indeterminateAnimation")];

    }
}

- (NSInteger)qyParm_clockwiseProgress
{
    return self.circularProgressLayer.qyParm_clockwiseProgress;
}

- (void)setQyParm_clockwiseProgress:(NSInteger)clockwiseProgres
{
    self.circularProgressLayer.qyParm_clockwiseProgress = clockwiseProgres;
    [self.circularProgressLayer setNeedsDisplay];
}

@end
