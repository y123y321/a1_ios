
#import "SYAnimationLabel.h"

@interface SYAnimationLabel ()

@property (nonatomic, strong) CADisplayLink *playLink;
@property (nonatomic, assign) NSInteger displayPerSecond;

@property (nonatomic, assign) CGFloat valueStart;
@property (nonatomic, assign) CGFloat valueEnd;

@property (nonatomic, assign) CGFloat valueLast;
@property (nonatomic, assign) CGFloat valueStep;

@property (nonatomic, copy) void (^complete)(UILabel *label, CGFloat value);

@end

@implementation SYAnimationLabel





- (void)animationTextStartValue:(CGFloat)fromValue endValue:(CGFloat)toValue duration:(CGFloat)duration complete:(void (^)(UILabel *label, CGFloat value))complete
{
    self.duration = duration;
    if (self.duration <= 0.0) {
        self.duration = 2.0;
    }
    self.displayPerSecond = 30;
    self.valueStart = fromValue;
    self.valueEnd = toValue;
    self.complete = [complete copy];
    
    self.valueLast = self.valueStart;
    self.valueStep = (self.valueEnd - self.valueStart)/(self.duration==0?1:(self.displayPerSecond*self.duration));
    
    if (self.playLink) {
        [self.playLink invalidate];
        self.playLink = nil;
    }
    self.playLink = [CADisplayLink displayLinkWithTarget:self selector:@selector(countingAction)];
    if (@available(iOS 10.0, *)) {
        self.playLink.preferredFramesPerSecond = self.displayPerSecond;
    } else {
        self.playLink.frameInterval = self.displayPerSecond;
    }
    [self.playLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSDefaultRunLoopMode];
    [self.playLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:UITrackingRunLoopMode];
}

- (void)countingAction {
    self.valueLast += self.valueStep;
    
    if (self.valueStart < self.valueEnd) {
        if (self.valueLast >= self.valueEnd) {
            [self stopDisplayLink];
        }
    } else {
        if (self.valueLast <= self.valueEnd) {
            [self stopDisplayLink];
        }
    }
    
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.complete) {
            self.complete(self, self.valueLast);
        }
    });
}

- (void)stopDisplayLink
{
    if (self.playLink) {
        [self.playLink invalidate];
        self.playLink = nil;
    }
    self.valueLast = self.valueEnd;
}

@end
