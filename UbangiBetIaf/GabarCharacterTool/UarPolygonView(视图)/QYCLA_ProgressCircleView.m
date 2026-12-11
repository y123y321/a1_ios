
#define endPointMargin  kScaleWidth(5)

#import "QYCLA_ProgressCircleView.h"

@interface QYCLA_ProgressCircleView ()
@property (nonatomic,assign)CGFloat qyParm_downPercent;

@end

@implementation QYCLA_ProgressCircleView


- (id)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.needShowCenterLabel = YES;
        self.backgroundColor = [UIColor clearColor];
        _qyParm_downPercent = 0;
        _second = 0;
        _qyParm_percent = 0;
        _width = 0;
    }
    return self;
}

- (void)setSecond:(NSTimeInterval)second{
    if (_qyParm_isStartDisplay) {
        _second = second;
        _qyParm_downPercent = _second/_qyParm_totalSecond;
        
        [self setNeedsDisplay];
    }
}


- (void)setNeedShowCenterLabel:(BOOL)needShowCenterLabel {
    _needShowCenterLabel = needShowCenterLabel;
    
    [self setNeedsDisplay];
}

- (void)setQyParm_percent:(float)qyParm_percent{
    if (_qyParm_isStartDisplay) {
        _qyParm_percent = qyParm_percent;
        [self setNeedsDisplay];
    }
}

- (void)drawRect:(CGRect)rect{
    
    [self addArcBackColor];
    [self drawArc];
    
    if (self.needShowCenterLabel == YES) {
        [self addCenterLabel];
    }
}

- (void)addArcBackColor{
    
    UIColor *color = (_qyParm_arcBackColor == nil) ? [UIColor lightGrayColor] : _qyParm_arcBackColor;
    CGContextRef contextRef = UIGraphicsGetCurrentContext();
    CGSize viewSize = self.bounds.size;
    CGPoint center = CGPointMake(viewSize.width / 2, viewSize.height / 2);
    
    CGFloat radius = viewSize.width / 2;
    UIBezierPath *processPath = [UIBezierPath bezierPath];
    processPath.lineCapStyle = self.lineCapStyle;
    processPath.lineWidth = viewSize.width;
    CGFloat startAngle = (float)(0.0f * M_PI);
    CGFloat endAngle = (float)(2.0f * M_PI);
    [processPath addArcWithCenter:center radius:radius startAngle:startAngle endAngle:endAngle clockwise:YES];
    CGContextSetBlendMode(contextRef, kCGBlendModeCopy);
    [color set];
    [processPath stroke];
}



- (void)drawArc{
    float width = (_width == 0) ? 5 : _width;
    if (_second <= 0) {
        CGContextRef contextRef = UIGraphicsGetCurrentContext();
        UIColor *color = (_qyParm_arcFinishColor == nil) ? [UIColor whiteColor] : _qyParm_arcFinishColor;
        CGSize viewSize = self.bounds.size;
        CGPoint center = CGPointMake(viewSize.width / 2, viewSize.height / 2);
        CGFloat radius = viewSize.width / 2 - width/2;
        CGFloat startAngle = - M_PI_2;
        CGFloat endAngle = (2 * (float)M_PI - M_PI_2);
        UIBezierPath *processPath = [UIBezierPath bezierPath];
        processPath.lineCapStyle = self.lineCapStyle;
        processPath.lineWidth = width;
        [processPath addArcWithCenter:center radius:radius startAngle:startAngle endAngle:endAngle clockwise:YES];
        CGContextSetBlendMode(contextRef, kCGBlendModeCopy);
        [color set];
        [processPath stroke];
        return;
    }
    
    CGContextRef contextRef = UIGraphicsGetCurrentContext();
    float endAngle = - M_PI_2;
    UIColor *color = (_qyParm_arcUnfinishColor == nil) ? [UIColor blueColor] : _qyParm_arcUnfinishColor;
    CGSize viewSize = self.bounds.size;
    CGPoint center = CGPointMake(viewSize.width / 2, viewSize.height / 2);

    CGFloat radius = viewSize.width / 2 - width/2;
    CGFloat startAngle = 2*M_PI - M_PI_2 - 2*M_PI*_qyParm_downPercent;
    UIBezierPath *processPath = [UIBezierPath bezierPath];
    processPath.lineCapStyle = self.lineCapStyle;
    processPath.lineWidth = width;
    
    [processPath addArcWithCenter:center radius:radius startAngle:startAngle endAngle:endAngle clockwise:YES];
    CGContextSetBlendMode(contextRef, kCGBlendModeCopy);
    [color set];
    [processPath stroke];
    
    UIColor *qyParm_baseColor = (_qyParm_baseColor == nil) ? [UIColor blueColor] : _qyParm_baseColor;
    UIBezierPath *processPath2 = [UIBezierPath bezierPath];
    processPath2.lineCapStyle = self.lineCapStyle;
    processPath2.lineWidth = width;
    [processPath2 addArcWithCenter:center radius:radius startAngle:startAngle endAngle:endAngle clockwise:NO];
    CGContextSetBlendMode(contextRef, kCGBlendModeCopy);
    [qyParm_baseColor set];
    [processPath2 stroke];
    
    
}


-(void)addCenterBack{
    float width = (_width == 0) ? 5 : _width;
    UIColor *color = (_centerColor == nil) ? [UIColor whiteColor] : _centerColor;
    CGSize viewSize = self.bounds.size;
    CGPoint center = CGPointMake(viewSize.width / 2, viewSize.height / 2);
    CGFloat radius = viewSize.width / 2 - width/2;
    UIBezierPath *processBackgroundPath = [UIBezierPath bezierPath];
    processBackgroundPath.lineWidth = width;
    processBackgroundPath.lineCapStyle = self.lineCapStyle;
    CGFloat startAngle = - ((float)M_PI / 2);
    CGFloat endAngle = (2 * (float)M_PI) + startAngle;
    [processBackgroundPath addArcWithCenter:center radius:radius startAngle:startAngle endAngle:endAngle clockwise:YES];
    [color set];
    [processBackgroundPath stroke];
    
}

- (void)addCenterLabel{
    NSString *qyParm_percent = @"";




 
    float fontSize = 10;
    float qyParm_textFontSize = 18;
    UIColor *arcColor = [UIColor blueColor];
    UIColor *textArcColor = [UIColor blueColor];
    textArcColor = (_qyParm_arcUnfinishColor == nil) ? [UIColor blueColor] : _qyParm_arcUnfinishColor;
    arcColor = [UIColor lightGrayColor];
    if (_second <= 0) {
        qyParm_percent = @"0";




    
    }else if(_second > 0.5){
        fontSize = 10;
        CGFloat tempPercent = _second;
        if (tempPercent >= 60 * 60 * 24) {
            qyParm_percent = [NSString stringWithFormat:kHMD("%.0f"),tempPercent/(60 * 60 * 24)];



     
        }else if (tempPercent >= 60 * 60){
            qyParm_percent = [NSString stringWithFormat:kHMD("%.0f"),tempPercent/(60 * 60)];



         
        }else if (tempPercent >= 60 ){
            qyParm_percent = [NSString stringWithFormat:kHMD("%.0f"),tempPercent/60];



          
        }else if (tempPercent >0){
            qyParm_percent = [NSString stringWithFormat:kHMD("%.0f"),tempPercent];



            
        }
    } else {
       qyParm_percent = @"0";




    }
    
    CGSize viewSize = self.bounds.size;
    NSMutableParagraphStyle *paragraph = [[NSMutableParagraphStyle alloc] init];
    paragraph.alignment = NSTextAlignmentCenter;
    NSDictionary *attributesText = [NSDictionary dictionaryWithObjectsAndKeys:[UIFont boldSystemFontOfSize:qyParm_textFontSize],NSFontAttributeName,textArcColor,NSForegroundColorAttributeName,[UIColor clearColor],NSBackgroundColorAttributeName,paragraph,NSParagraphStyleAttributeName,nil];
    [qyParm_percent drawInRect:CGRectMake(5, (viewSize.height/2-qyParm_textFontSize)/2+5, viewSize.width-10, qyParm_textFontSize)withAttributes:attributesText];
    
   
}

@end
