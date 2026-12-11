#define BOTTON_WIDTH_HEIGHT kScaleWidth(58)
#define ANIMATION_DURATION 1.5
#import "QYCLA_RippleView.h"

@interface QYCLA_RippleView ()

@property (nonatomic, strong) UIButton *qyParm_rippleButton;
@property (nonatomic, strong) NSTimer *qyParm_rippleTimer;
@property (nonatomic, assign) NSInteger mode;
@property (nonatomic, assign) WTRippleType type;
@property (nonatomic, strong) NSMutableArray *qyParm_layerArray;

@end

@implementation QYCLA_RippleView

- (NSMutableArray *)qyParm_layerArray {
    
    if (!_qyParm_layerArray) {
        _qyParm_layerArray = [NSMutableArray array];
    }
    return _qyParm_layerArray;
}

- (void)qyFunc_removeFromParentView
{
    if (self.superview) {
        [_qyParm_rippleButton removeFromSuperview];
        [self closeRippleTimer];
        [self removeAllSubLayers];
        [self removeFromSuperview];
        [self.layer removeAllAnimations];
    }
}

- (void)qyFunc_hideAnimation {
    
    [self closeRippleTimer];
    
    [NSObject cancelPreviousPerformRequestsWithTarget:self];
    
    NSMutableArray *temleArray = [NSMutableArray array];
    [temleArray addObjectsFromArray:self.qyParm_layerArray];
    [self.qyParm_layerArray removeAllObjects];
    for (NSInteger i = 0; i < temleArray.count; i ++) {
        CAShapeLayer *rippleLayer = (CAShapeLayer *)temleArray[i];
        [rippleLayer removeFromSuperlayer];
        rippleLayer = nil;
    }
    
}


- (void)removeAllSubLayers
{
    for (NSInteger i = 0; [self.layer sublayers].count > 0; i++) {
        [[[self.layer sublayers] firstObject] removeFromSuperlayer];
    }
}

- (void)setFrame:(CGRect)frame {
    [super setFrame:frame];
    self.qyParm_buttonWithAndHeight = BOTTON_WIDTH_HEIGHT;
    self.qyParm_spreadWidth = kScaleWidth(20);
}

- (void)setQyParm_buttonWithAndHeight:(CGFloat)qyParm_buttonWithAndHeight {
    _qyParm_buttonWithAndHeight = qyParm_buttonWithAndHeight;
    
}

- (void)setQyParm_spreadWidth:(CGFloat)qyParm_spreadWidth {
    _qyParm_spreadWidth = qyParm_spreadWidth;
}

- (void)showWithRippleType:(WTRippleType)type
{
    _type = type;
    [self setUpRippleButton];
    
    CGFloat time = 0;
    if (type == WTRippleTypeCircle) {
        time = 0.3;
    } else if (type == WTRippleTypeLine) {
        time = 2;
    } else {
        time = 1.0;
    }
    
    self.qyParm_rippleTimer = [NSTimer timerWithTimeInterval:time target:self selector:@selector(addRippleLayer) userInfo:nil repeats:YES];
    [[NSRunLoop currentRunLoop] addTimer:_qyParm_rippleTimer forMode:NSRunLoopCommonModes];
}

- (void)setUpRippleButton
{
    _qyParm_rippleButton = [[UIButton alloc] initWithFrame:CGRectMake((self.width - self.qyParm_buttonWithAndHeight)*0.5, (self.height - self.qyParm_buttonWithAndHeight)*0.5, self.qyParm_buttonWithAndHeight, self.qyParm_buttonWithAndHeight)];
    [_qyParm_rippleButton addTarget:self action:@selector(rippleButtonTouched:) forControlEvents:UIControlEventTouchUpInside];
    
    [self addSubview:_qyParm_rippleButton];
}

- (void)rippleButtonTouched:(id)sender
{
    if (_qyParm_buttonClickBlock) {
        _qyParm_buttonClickBlock();
    }
}

- (CGRect)makeEndRect
{
    CGRect endRect = CGRectMake(_qyParm_rippleButton.frame.origin.x, _qyParm_rippleButton.frame.origin.y, self.qyParm_buttonWithAndHeight, self.qyParm_buttonWithAndHeight);
    endRect = CGRectInset(endRect, 0, 0);
    return endRect;
}

- (void)addRippleLayer
{
    CAShapeLayer *rippleLayer = [[CAShapeLayer alloc] init];
    rippleLayer.frame = self.bounds;
    rippleLayer.backgroundColor = [UIColor clearColor].CGColor;
    
    UIBezierPath *path = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(_qyParm_rippleButton.frame.origin.x, _qyParm_rippleButton.frame.origin.y, self.qyParm_buttonWithAndHeight, self.qyParm_buttonWithAndHeight)];
    rippleLayer.path = path.CGPath;
    rippleLayer.strokeColor = self.strokeColor.CGColor;
    if (WTRippleTypeRing == _type) {
        rippleLayer.lineWidth = 5;
    } else if (WTRippleTypeLine == _type){
        rippleLayer.lineWidth = 2;
    } else {
        rippleLayer.lineWidth = 0;
    }
    
    if (WTRippleTypeLine == _type || WTRippleTypeRing == _type) {
        rippleLayer.fillColor = [UIColor clearColor].CGColor;
    } else if (WTRippleTypeCircle == _type) {
        rippleLayer.fillColor = self.strokeColor.CGColor;
    } else if (WTRippleTypeMixed == _type) {
        rippleLayer.fillColor = [UIColor grayColor].CGColor;
    }
    
    [self.layer insertSublayer:rippleLayer below:_qyParm_rippleButton.layer];
    
    UIBezierPath *beginPath = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(_qyParm_rippleButton.center.x, _qyParm_rippleButton.center.y, 0, 0)];
    CGRect endRect = CGRectInset([self makeEndRect], -self.qyParm_spreadWidth, -self.qyParm_spreadWidth);
    UIBezierPath *endPath = [UIBezierPath bezierPathWithOvalInRect:endRect];
    
    rippleLayer.path = endPath.CGPath;
    rippleLayer.opacity = 0.0;
    
    CABasicAnimation *rippleAnimation = [CABasicAnimation animationWithKeyPath:kHMD("path")];

    rippleAnimation.fromValue = (__bridge id _Nullable)(beginPath.CGPath);
    rippleAnimation.toValue = (__bridge id _Nullable)(endPath.CGPath);
    rippleAnimation.duration = ANIMATION_DURATION;
    
    CABasicAnimation *opacityAnimation = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];


    opacityAnimation.fromValue = [NSNumber numberWithFloat:1.0];
    opacityAnimation.toValue = [NSNumber numberWithFloat:0.0];
    opacityAnimation.duration = ANIMATION_DURATION;
    
    [rippleLayer addAnimation:opacityAnimation forKey:@""];




    [rippleLayer addAnimation:rippleAnimation forKey:@""];




    
    [self performSelector:@selector(removeRippleLayer:) withObject:rippleLayer afterDelay:ANIMATION_DURATION];
    
    
    
    [self.qyParm_layerArray addObject:rippleLayer];
}

- (void)removeRippleLayer:(CAShapeLayer *)rippleLayer
{
    
    
    [self.qyParm_layerArray removeObject:rippleLayer];
    
    [rippleLayer removeFromSuperlayer];
    rippleLayer = nil;
    
    
}

- (void)closeRippleTimer
{
    if (_qyParm_rippleTimer) {
        if ([_qyParm_rippleTimer isValid]) {
            [_qyParm_rippleTimer invalidate];
        }
        _qyParm_rippleTimer = nil;
    }
}

- (void)dealloc {
    kLog(@"---%@销毁了", self);
}


@end

 








