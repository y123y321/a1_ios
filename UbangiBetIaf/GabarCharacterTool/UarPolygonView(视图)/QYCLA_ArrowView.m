
#import "QYCLA_ArrowView.h"

@implementation QYCLA_ArrowView

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.qyParm_arrowWidth = MIN(4, frame.size.width);
        self.qyParm_arrowHeight = MIN(8, frame.size.height);
        
        self.qyParm_arrowMargin = 4;
        
        if (self.qyParm_arrowCount <= 1) {
            self.qyParm_arrowCount = 1;
        }
        if (self.qyParm_arrowLineWidth <= 1) {
            self.qyParm_arrowLineWidth = 1;
        }
    }
    return self;
}
-(void)setFrame:(CGRect)frame
{
    self.qyParm_arrowWidth = MIN(4, frame.size.width);
    self.qyParm_arrowHeight = MIN(8, frame.size.height);
    self.qyParm_arrowMargin = 4;
    if (self.qyParm_arrowCount <= 1) {
        self.qyParm_arrowCount = 1;
    }
    
    if (self.qyParm_arrowLineWidth <= 1) {
        self.qyParm_arrowLineWidth = 1;
    }
    
    [super setFrame:frame];
    [self setNeedsDisplay];
    
}

- (void)setQyParm_arrowCount:(NSInteger)qyParm_arrowCount {
    
    
    if (qyParm_arrowCount <= 1) {
        _qyParm_arrowCount = 1;
    } else {
        _qyParm_arrowCount = qyParm_arrowCount;
        
    }
    [self setNeedsDisplay];
    
}

- (void)setQyParm_arrowLineWidth:(CGFloat)qyParm_arrowLineWidth {
    
    if (qyParm_arrowLineWidth <= 1) {
        _qyParm_arrowLineWidth = 1;
    } else {
        _qyParm_arrowLineWidth = qyParm_arrowLineWidth;
    }
    [self setNeedsDisplay];
}

- (void)setQyParm_arrowColor:(UIColor *)qyParm_arrowColor {
    
    _qyParm_arrowColor = qyParm_arrowColor;
    
    [self setNeedsDisplay];
    
}


- (void)drawRect:(CGRect)rect {
    
    
    CGFloat centerY = rect.size.height / 2;
    
    
    
    CGFloat totalWidth = self.qyParm_arrowWidth * self.qyParm_arrowCount + self.qyParm_arrowMargin *(self.qyParm_arrowCount - 1);
    
    CGFloat startX = (rect.size.width - totalWidth) * 0.5;
    
    for (NSInteger i = 0; i <= self.qyParm_arrowCount - 1; i++) {
        
        
        UIBezierPath *polygonPath = [UIBezierPath bezierPath];
        
        [polygonPath moveToPoint:CGPointMake(startX + (self.qyParm_arrowWidth + self.qyParm_arrowMargin) * i, centerY - self.qyParm_arrowHeight * 0.5)];
        [polygonPath addLineToPoint:CGPointMake(startX + self.qyParm_arrowWidth + (self.qyParm_arrowWidth + self.qyParm_arrowMargin) * i, centerY)];
        [polygonPath addLineToPoint:CGPointMake(startX + (self.qyParm_arrowWidth + self.qyParm_arrowMargin) * i, centerY + self.qyParm_arrowHeight * 0.5)];
        
        
        CAShapeLayer *polygonLayer = [CAShapeLayer layer];
        polygonLayer.lineWidth = self.qyParm_arrowLineWidth;
        polygonLayer.strokeColor = self.qyParm_arrowColor.CGColor;
        polygonLayer.path = polygonPath.CGPath;
        polygonLayer.fillColor = nil; 
        
        [self.layer addSublayer:polygonLayer];
        
    }
    
    self.clipsToBounds = YES;
    
    
    
    
}

@end
