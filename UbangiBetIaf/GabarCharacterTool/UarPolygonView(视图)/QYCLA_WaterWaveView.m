
#import "QYCLA_WaterWaveView.h"

@interface QYCLA_WaterWaveView ()

@property (nonatomic, strong) NSTimer *qyParm_waveDisplaylink;

@property (nonatomic, strong) CAShapeLayer  *qyParm_firstWaveLayer;
@property (nonatomic, strong) CAShapeLayer  *qyParm_secondWaveLayer;
@end

@implementation QYCLA_WaterWaveView {
    CGFloat waveAmplitude;  
    CGFloat waveCycle;      
    CGFloat waveSpeed;      
    CGFloat waveGrowth;     
    
    CGFloat waterWaveHeight;
    CGFloat waterWaveWidth;
    CGFloat offsetX;           
    CGFloat currentWavePointY; 
    
    float qyParm_variable;     
    BOOL qyParm_increase;      
    YZEWaterWaveAnimateType _animateType;
}

- (void)qyFunc_removeFromParentView
{
    [self reset];
    [self removeFromSuperview];
}

-(id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        [self setUp];
    }
    
    return self;
}

-(id)initWithCoder:(NSCoder *)aDecoder
{
    self = [super initWithCoder:aDecoder];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        [self setUp];
    }
    return self;
}

- (void)setFrame:(CGRect)frame
{
    [super setFrame:frame];
    waterWaveHeight = self.frame.size.height/2;
    waterWaveWidth  = self.frame.size.width;
    if (waterWaveWidth > 0) {
        waveCycle =  1.10 * M_PI / waterWaveWidth;
    }
    
    if (currentWavePointY <= 0) {
        currentWavePointY = self.frame.size.height;
    }
}

- (void)setUp
{
    waterWaveHeight = self.frame.size.height/2;
    waterWaveWidth  = self.frame.size.width;
    _qyParm_firstWaveColor = [UIColor colorWithRed:223/255.0 green:83/255.0 blue:64/255.0 alpha:1];
    _qyParm_secondWaveColor = [UIColor colorWithRed:236/255.0f green:90/255.0f blue:66/255.0f alpha:1];
    
    waveGrowth = 1.1;
    waveSpeed = 0.8/M_PI;
    
    [self resetProperty];
}

- (void)resetProperty
{
    currentWavePointY = self.frame.size.height;
    
    qyParm_variable = 1.6;
    qyParm_increase = NO;
    
    offsetX = 0;
}

- (void)setQyParm_firstWaveColor:(UIColor *)qyParm_firstWaveColor
{
    _qyParm_firstWaveColor = qyParm_firstWaveColor;
    _qyParm_firstWaveLayer.fillColor = qyParm_firstWaveColor.CGColor;
}

- (void)setQyParm_secondWaveColor:(UIColor *)qyParm_secondWaveColor
{
    _qyParm_secondWaveColor = qyParm_secondWaveColor;
    _qyParm_secondWaveLayer.fillColor = qyParm_secondWaveColor.CGColor;
}

- (void)setQyParm_percent:(CGFloat)qyParm_percent
{
    _qyParm_percent = qyParm_percent;
    [self resetProperty];
}

-(void)qyFunc_startWave
{
    _animateType = YZEWaterWaveAnimateTypeShow;
    [self resetProperty];
    
    if (_qyParm_firstWaveLayer == nil) {
        _qyParm_firstWaveLayer = [CAShapeLayer layer];
        _qyParm_firstWaveLayer.fillColor = _qyParm_firstWaveColor.CGColor;
        _qyParm_firstWaveLayer.strokeColor = [UIColor clearColor].CGColor;
        
        [self.layer addSublayer:_qyParm_firstWaveLayer];
    }
    
    if (_qyParm_secondWaveLayer == nil) {
        _qyParm_secondWaveLayer = [CAShapeLayer layer];
        _qyParm_secondWaveLayer.fillColor = _qyParm_secondWaveColor.CGColor;
        _qyParm_secondWaveLayer.strokeColor = [UIColor clearColor].CGColor;
        [self.layer addSublayer:_qyParm_secondWaveLayer];
    }
    
    if (_qyParm_waveDisplaylink) {
        [self qyFunc_stopWave];
    }
    
    _qyParm_waveDisplaylink = [NSTimer timerWithTimeInterval:0.1 target:self selector:@selector(getCurrentWave:) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:_qyParm_waveDisplaylink forMode:NSRunLoopCommonModes];
    
}

-(void) qyFunc_stopWave
{
    _animateType = YZEWaterWaveAnimateTypeHide;
    
}

- (void)reset
{
    [_qyParm_waveDisplaylink invalidate];
    _qyParm_waveDisplaylink = nil;
    
    [self resetProperty];
    
    [_qyParm_firstWaveLayer removeFromSuperlayer];
    _qyParm_firstWaveLayer = nil;
    [_qyParm_secondWaveLayer removeFromSuperlayer];
    _qyParm_secondWaveLayer = nil;
}

-(void)animateWave
{
    if (qyParm_increase) {
        qyParm_variable += 0.05;
    }else{
        qyParm_variable -= 0.05;
    }
    
    if (qyParm_variable<=1) {
        qyParm_increase = YES;
    }
    
    if (qyParm_variable>=1.6) {
        qyParm_increase = NO;
    }
    
    waveAmplitude = qyParm_variable*14;
}

-(void)getCurrentWave:(CADisplayLink *)qyParm_displayLink
{
    [self animateWave];
    
    if (YZEWaterWaveAnimateTypeShow == _animateType && currentWavePointY > 2 * waterWaveHeight *(1-_qyParm_percent)) {
        currentWavePointY -= waveGrowth;
    } else if (YZEWaterWaveAnimateTypeHide == _animateType && currentWavePointY < 2 * waterWaveHeight) {
        currentWavePointY += waveGrowth;
    } else if (YZEWaterWaveAnimateTypeHide == _animateType && currentWavePointY == 2 * waterWaveHeight) {
        [_qyParm_waveDisplaylink invalidate];
        _qyParm_waveDisplaylink = nil;
        [self qyFunc_removeFromParentView];
    }
     
    offsetX += waveSpeed;
    
    [self setCurrentFirstWaveLayerPath];
    [self setCurrentSecondWaveLayerPath];
}

-(void)setCurrentFirstWaveLayerPath
{
    CGMutablePathRef path = CGPathCreateMutable();
    CGFloat y = currentWavePointY;
    CGPathMoveToPoint(path, nil, 0, y);
    for (float x = 0.0f; x <=  waterWaveWidth ; x++) {
        y = waveAmplitude * sin(waveCycle * x + offsetX) + currentWavePointY;
        CGPathAddLineToPoint(path, nil, x, y);
    }
    
    CGPathAddLineToPoint(path, nil, waterWaveWidth, self.frame.size.height);
    CGPathAddLineToPoint(path, nil, 0, self.frame.size.height);
    CGPathCloseSubpath(path);
    
    _qyParm_firstWaveLayer.path = path;
    CGPathRelease(path);
}

-(void)setCurrentSecondWaveLayerPath
{
    CGMutablePathRef path = CGPathCreateMutable();
    CGFloat y = currentWavePointY;
    CGPathMoveToPoint(path, nil, 0, y);
    for (float x = 0.0f; x <=  waterWaveWidth ; x++) {
        y = waveAmplitude * cos(waveCycle * x + offsetX) + currentWavePointY;
        CGPathAddLineToPoint(path, nil, x, y);
    }
    
    CGPathAddLineToPoint(path, nil, waterWaveWidth, self.frame.size.height);
    CGPathAddLineToPoint(path, nil, 0, self.frame.size.height);
    CGPathCloseSubpath(path);
    
    _qyParm_secondWaveLayer.path = path;
    CGPathRelease(path);
}

- (void)dealloc
{
    [self reset];
}

@end
