
#import "SYWaveProgressView.h"

@interface SYWaveProgressView ()

@property (nonatomic, strong) CADisplayLink *displayLink;
@property (nonatomic, assign) CGFloat wave_amplitude; 
@property (nonatomic, assign) CGFloat wave_cycle; 
@property (nonatomic, assign) CGFloat wave_h_distance; 
@property (nonatomic, assign) CGFloat wave_v_distance; 
@property (nonatomic, assign) CGFloat wave_scale; 
@property (nonatomic, assign) CGFloat wave_offsety; 
@property (nonatomic, assign) CGFloat wave_move_width; 
@property (nonatomic, assign) CGFloat wave_offsetx; 
@property (nonatomic, assign) CGFloat offsety_scale; 

@property (nonatomic, assign) CGFloat lastProgress;

@property (nonatomic, strong) CAGradientLayer *gradientlayer; 
@property (nonatomic, strong) CALayer *progresslayer; 

@end

@implementation SYWaveProgressView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        CGFloat size = MIN(frame.size.width, frame.size.height);
        CGRect rect = self.frame;
        rect.size = CGSizeMake(size, size);
        self.frame = rect;
        
        _wave_amplitude = self.frame.size.height / 25;
        _wave_cycle = 2 * M_PI / (self.frame.size.width * 0.9);
        _wave_h_distance = 2 * M_PI / _wave_cycle * 0.6;
        _wave_v_distance = _wave_amplitude * 0.4;
        _wave_move_width = 0.5;
        _wave_scale = 0.4;
        _offsety_scale = 0.1;
       _wave_offsety = (self.frame.size.height + 2 * _wave_amplitude);
        
        self.showGradient = NO;
        self.colorsGradient = @[[UIColor yellowColor], [UIColor redColor]];
        
        self.backgroundColor = [UIColor clearColor];
        [self addDisplayLinkAction];
    }
    return self;
}


- (void)addDisplayLinkAction
{
    if (self.displayLink == nil) {
        self.displayLink = [CADisplayLink displayLinkWithTarget:self selector:@selector(displayLinkAction)];
        [self.displayLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
    }
}

- (void)displayLinkAction
{
    self.wave_offsetx += (self.wave_move_width * self.wave_scale);
    if (self.wave_offsety <= 0.01) {
        [self removeDisplayLinkAction];
    }
    [self setNeedsDisplay];
    self.lastProgress = (self.progress * 100.0);
}

- (void)removeDisplayLinkAction
{
    [self.displayLink invalidate];
    self.displayLink = nil;
}


- (void)drawRect:(CGRect)rect
{
    if (!self.label.hidden) {
        if (self.animationText) {
            [self.label animationTextStartValue:self.lastProgress endValue:(self.progress * 100.0) duration:0.3 complete:^(UILabel *label, CGFloat value) {
                label.text = [NSString stringWithFormat:kHMD("%.0f%%"), value];

            }];
        } else {
            self.label.text = [NSString stringWithFormat:kHMD("%.0f%%"), (self.progress * 100.0)];

        }
    }
    
    [self drawWaveColor:self.progressColor offsetx:0 offsety:0];
    [self drawWaveColor:[self.progressColor colorWithAlphaComponent:0.6] offsetx:self.wave_h_distance offsety:self.wave_v_distance];
}

- (void)drawWaveColor:(UIColor *)color offsetx:(CGFloat)offsetx offsety:(CGFloat)offsety
{
    CGFloat end_offY = (1.0 - self.progress) * (self.frame.size.height + 2 * self.wave_amplitude);
    if (self.wave_offsety != end_offY) {
        if (end_offY < self.wave_offsety) {
            self.wave_offsety = MAX(self.wave_offsety -= (self.wave_offsety - end_offY) * self.offsety_scale, end_offY);
        } else {
            self.wave_offsety = MIN(self.wave_offsety += (end_offY - self.wave_offsety) * self.offsety_scale, end_offY);
        }
    }
    
    UIBezierPath *wavePath = [UIBezierPath bezierPath];
    for (float next_x = 0.0f; next_x <= self.frame.size.width; next_x++) {
        CGFloat next_y = self.wave_amplitude * sin(self.wave_cycle * next_x + self.wave_offsetx + offsetx / self.bounds.size.width * 2 * M_PI) + self.wave_offsety + offsety;
        if (next_x == 0) {
            [wavePath moveToPoint:CGPointMake(next_x, next_y - self.wave_amplitude)];
        } else {
            [wavePath addLineToPoint:CGPointMake(next_x, next_y - self.wave_amplitude)];
        }
    }
    
    [wavePath addLineToPoint:CGPointMake(self.frame.size.width, self.frame.size.height)];
    [wavePath addLineToPoint:CGPointMake(0, self.bounds.size.height)];
    [color set];
    [wavePath fill];
}



- (CAGradientLayer *)gradientlayer
{
    if (_gradientlayer == nil) {
        _gradientlayer = [CAGradientLayer layer];
        _gradientlayer.frame = CGRectMake(self.lineWidth, self.lineWidth, (self.frame.size.width - self.lineWidth * 2), (self.frame.size.height - self.lineWidth * 2));
        _gradientlayer.locations = @[@(0.0f), @(1.0f)];
        _gradientlayer.startPoint = CGPointMake(0, 0); 
        _gradientlayer.endPoint = CGPointMake(1, 0); 
    }
    return _gradientlayer;
}

- (CALayer *)progresslayer
{
    if (_progresslayer == nil) {
        _progresslayer = [CALayer layer];
        _progresslayer.backgroundColor = [UIColor blackColor].CGColor;
    }
    return _progresslayer;
}


- (void)setProgress:(CGFloat)progress
{
    _progress = progress;
    if (_progress < 0.0) {
        _progress = 0.0;
    }
    if (_progress > 1.0) {
        _progress = 1.0;
    }
    
    [self addDisplayLinkAction];
}

- (void)initializeProgress
{
    self.backgroundColor = self.defaultColor;
    if (self.showBorderline) {
        self.layer.borderColor = self.lineColor.CGColor;
        self.layer.borderWidth = self.lineWidth;
        self.layer.masksToBounds = YES;
    }
    
    [self bringSubviewToFront:self.label];
    self.label.layer.cornerRadius = self.layer.cornerRadius;
    if (self.animationText) {
        [self.label animationTextStartValue:0 endValue:0 duration:0.3 complete:^(UILabel *label, CGFloat value) {
            label.text = [NSString stringWithFormat:kHMD("%.0f%%"), value];

        }];
    } else {
        self.label.text = [NSString stringWithFormat:kHMD("%.0f%%"), (_progress * 100.0)];

    }
    
    self.progress = 0.0;
}

@end
