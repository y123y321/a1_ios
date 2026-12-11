

#import "QYCLA_FLAnimatedImageView.h"
#import "QYCLA_FLAnimatedImage.h"
#import <QuartzCore/QuartzCore.h>


#if defined(DEBUG) && DEBUG
@protocol FLAnimatedImageViewDebugDelegate <NSObject>
@optional
- (void)debug_animatedImageView:(QYCLA_FLAnimatedImageView *)animatedImageView waitingForFrame:(NSUInteger)index duration:(NSTimeInterval)duration;
@end
#endif


@interface QYCLA_FLAnimatedImageView ()

@property (nonatomic, strong, readwrite) UIImage *qyParm_currentFrame;
@property (nonatomic, assign, readwrite) NSUInteger qyParm_currentFrameIndex;

@property (nonatomic, assign) NSUInteger qyParm_loopCountdown;
@property (nonatomic, assign) NSTimeInterval qyParm_accumulator;
@property (nonatomic, strong) CADisplayLink *qyParm_displayLink;

@property (nonatomic, assign) BOOL qyParm_shouldAnimate; 
@property (nonatomic, assign) BOOL needsDisplayWhenImageBecomesAvailable;

#if defined(DEBUG) && DEBUG
@property (nonatomic, weak) id<FLAnimatedImageViewDebugDelegate> debug_delegate;
#endif

@end


@implementation QYCLA_FLAnimatedImageView
@synthesize qyParm_runLoopMode = _qyParm_runLoopMode;


- (instancetype)initWithImage:(UIImage *)image
{
    self = [super initWithImage:image];
    if (self) {
        [self commonInit];
    }
    return self;
}

- (instancetype)initWithImage:(UIImage *)image highlightedImage:(UIImage *)highlightedImage
{
    self = [super initWithImage:image highlightedImage:highlightedImage];
    if (self) {
        [self commonInit];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self commonInit];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)aDecoder
{
    self = [super initWithCoder:aDecoder];
    if (self) {
        [self commonInit];
    }
    return self;
}

- (void)commonInit
{
    self.qyParm_runLoopMode = [[self class] defaultRunLoopMode];
}



- (void)setAnimatedImage:(QYCLA_FLAnimatedImage *)animatedImage
{
    if (![_animatedImage isEqual:animatedImage]) {
        if (animatedImage) {
            super.image = nil;
            super.highlighted = NO;
            [self invalidateIntrinsicContentSize];
        } else {
            [self stopAnimating];
        }
        
        _animatedImage = animatedImage;
        
        self.qyParm_currentFrame = animatedImage.qyParm_posterImage;
        self.qyParm_currentFrameIndex = 0;
        if (animatedImage.qyParm_loopCount > 0) {
            self.qyParm_loopCountdown = animatedImage.qyParm_loopCount;
        } else {
            self.qyParm_loopCountdown = NSUIntegerMax;
        }
        self.qyParm_accumulator = 0.0;
        
        [self updateShouldAnimate];
        if (self.qyParm_shouldAnimate) {
            [self startAnimating];
        }
        
        [self.layer setNeedsDisplay];
    }
}



- (void)dealloc
{
    [_qyParm_displayLink invalidate];
}



- (void)didMoveToSuperview
{
    [super didMoveToSuperview];
    
    [self updateShouldAnimate];
    if (self.qyParm_shouldAnimate) {
        [self startAnimating];
    } else {
        [self stopAnimating];
    }
}


- (void)didMoveToWindow
{
    [super didMoveToWindow];
    
    [self updateShouldAnimate];
    if (self.qyParm_shouldAnimate) {
        [self startAnimating];
    } else {
        [self stopAnimating];
    }
}

- (void)setAlpha:(CGFloat)alpha
{
    [super setAlpha:alpha];

    [self updateShouldAnimate];
    if (self.qyParm_shouldAnimate) {
        [self startAnimating];
    } else {
        [self stopAnimating];
    }
}

- (void)setHidden:(BOOL)hidden
{
    [super setHidden:hidden];

    [self updateShouldAnimate];
    if (self.qyParm_shouldAnimate) {
        [self startAnimating];
    } else {
        [self stopAnimating];
    }
}



- (CGSize)intrinsicContentSize
{
    CGSize intrinsicContentSize = [super intrinsicContentSize];
    
    if (self.animatedImage) {
        intrinsicContentSize = self.image.size;
    }
    
    return intrinsicContentSize;
}


- (BOOL)accessibilityIgnoresInvertColors
{
    return YES;
}


- (UIImage *)image
{
    UIImage *image = nil;
    if (self.animatedImage) {
        image = self.qyParm_currentFrame;
    } else {
        image = super.image;
    }
    return image;
}


- (void)setImage:(UIImage *)image
{
    if (image) {
        self.animatedImage = nil;
    }
    
    super.image = image;
}



- (NSTimeInterval)frameDelayGreatestCommonDivisor
{
    const NSTimeInterval kGreatestCommonDivisorPrecision = 2.0 / kFLAnimatedImageDelayTimeIntervalMinimum;

    NSArray *delays = self.animatedImage.qyParm_delayTimesForIndexes.allValues;

    NSUInteger scaledGCD = lrint([delays.firstObject floatValue] * kGreatestCommonDivisorPrecision);
    for (NSNumber *value in delays) {
        scaledGCD = gcd(lrint([value floatValue] * kGreatestCommonDivisorPrecision), scaledGCD);
    }

    return scaledGCD / kGreatestCommonDivisorPrecision;
}


static NSUInteger gcd(NSUInteger a, NSUInteger b)
{
    // http://en.wikipedia.org/wiki/Greatest_common_divisor
    if (a < b) {
        return gcd(b, a);
    } else if (a == b) {
        return b;
    }

    while (true) {
        NSUInteger remainder = a % b;
        if (remainder == 0) {
            return b;
        }
        a = b;
        b = remainder;
    }
}


- (void)startAnimating
{
    if (self.animatedImage) {
        if (!self.qyParm_displayLink) {
            FLWeakProxy *qyParm_weakProxy = [FLWeakProxy weakProxyForObject:self];
            self.qyParm_displayLink = [CADisplayLink displayLinkWithTarget:qyParm_weakProxy selector:@selector(displayDidRefresh:)];
            
            [self.qyParm_displayLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:self.qyParm_runLoopMode];
        }

        const NSTimeInterval kDisplayRefreshRate = 60.0; 
        self.qyParm_displayLink.frameInterval = MAX([self frameDelayGreatestCommonDivisor] * kDisplayRefreshRate, 1);

        self.qyParm_displayLink.paused = NO;
    } else {
        [super startAnimating];
    }
}

- (void)setQyParm_runLoopMode:(NSString *)qyParm_runLoopMode
{
    if (![@[NSDefaultRunLoopMode, NSRunLoopCommonModes] containsObject:qyParm_runLoopMode]) {
        NSAssert(NO, @"Invalid run loop mode: %@", qyParm_runLoopMode);
        _qyParm_runLoopMode = [[self class] defaultRunLoopMode];
    } else {
        _qyParm_runLoopMode = qyParm_runLoopMode;
    }
}

- (void)stopAnimating
{
    if (self.animatedImage) {
        self.qyParm_displayLink.paused = YES;
    } else {
        [super stopAnimating];
    }
}


- (BOOL)isAnimating
{
    BOOL isAnimating = NO;
    if (self.animatedImage) {
        isAnimating = self.qyParm_displayLink && !self.qyParm_displayLink.isPaused;
    } else {
        isAnimating = [super isAnimating];
    }
    return isAnimating;
}



- (void)setHighlighted:(BOOL)highlighted
{
    if (!self.animatedImage) {
        [super setHighlighted:highlighted];
    }
}



- (void)updateShouldAnimate
{
    BOOL isVisible = self.window && self.superview && ![self isHidden] && self.alpha > 0.0;
    self.qyParm_shouldAnimate = self.animatedImage && isVisible;
}


- (void)displayDidRefresh:(CADisplayLink *)qyParm_displayLink
{
    if (!self.qyParm_shouldAnimate) {
        FLLog(FLLogLevelWarn, @"Trying to qyParm_animate image when we shouldn't: %@", self);
        return;
    }
    
    NSNumber *delayTimeNumber = [self.animatedImage.qyParm_delayTimesForIndexes objectForKey:@(self.qyParm_currentFrameIndex)];
    if (delayTimeNumber) {
        NSTimeInterval delayTime = [delayTimeNumber floatValue];
        UIImage *image = [self.animatedImage imageLazilyCachedAtIndex:self.qyParm_currentFrameIndex];
        if (image) {
            FLLog(FLLogLevelVerbose, @"Showing frame %lu for animated image: %@", (unsigned long)self.qyParm_currentFrameIndex, self.animatedImage);
            self.qyParm_currentFrame = image;
            if (self.needsDisplayWhenImageBecomesAvailable) {
                [self.layer setNeedsDisplay];
                self.needsDisplayWhenImageBecomesAvailable = NO;
            }
            
            self.qyParm_accumulator += qyParm_displayLink.duration * qyParm_displayLink.frameInterval;
            
            // While-loop first inspired by & good Karma to: https://github.com/ondalabs/OLImageView/blob/master/OLImageView.m
            while (self.qyParm_accumulator >= delayTime) {
                self.qyParm_accumulator -= delayTime;
                self.qyParm_currentFrameIndex++;
                if (self.qyParm_currentFrameIndex >= self.animatedImage.qyParm_frameCount) {
                    self.qyParm_loopCountdown--;
                    if (self.qyParm_loopCompletionBlock) {
                        self.qyParm_loopCompletionBlock(self.qyParm_loopCountdown);
                    }
                    
                    if (self.qyParm_loopCountdown == 0) {
                        [self stopAnimating];
                        return;
                    }
                    self.qyParm_currentFrameIndex = 0;
                }
                self.needsDisplayWhenImageBecomesAvailable = YES;
            }
        } else {
            FLLog(FLLogLevelDebug, @"Waiting for frame %lu for animated image: %@", (unsigned long)self.qyParm_currentFrameIndex, self.animatedImage);
#if defined(DEBUG) && DEBUG
            if ([self.debug_delegate respondsToSelector:@selector(debug_animatedImageView:waitingForFrame:duration:)]) {
                [self.debug_delegate debug_animatedImageView:self waitingForFrame:self.qyParm_currentFrameIndex duration:(NSTimeInterval)qyParm_displayLink.duration * qyParm_displayLink.frameInterval];
            }
#endif
        }
    } else {
        self.qyParm_currentFrameIndex++;
    }
}

+ (NSString *)defaultRunLoopMode
{
    return [NSProcessInfo processInfo].activeProcessorCount > 1 ? NSRunLoopCommonModes : NSDefaultRunLoopMode;
}



- (void)displayLayer:(CALayer *)layer
{
    layer.contents = (__bridge id)self.image.CGImage;
}


@end
