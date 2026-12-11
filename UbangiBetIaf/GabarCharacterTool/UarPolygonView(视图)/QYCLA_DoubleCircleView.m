
#import "QYCLA_DoubleCircleView.h"

@implementation QYCLA_DoubleCircleView

+ (void)initialize {
    
    if (self != [QYCLA_DoubleCircleView class]) return;
    
    QYCLA_DoubleCircleView *appearance = [self appearance]; 
    appearance.strokeColor = kRGBColor(0x52DF92, 0.4);
    appearance.fillColor = kRGBColor(0x52DF92, 1);
    
}

- (instancetype)initWithFrame:(CGRect)frame{
    
    if (self = [super initWithFrame:frame]) {
        
        self.radius = MIN(frame.size.width, frame.size.height);
        
        
    }
    return self;
}

- (void)setFrame:(CGRect)frame {
    
    self.radius = MIN(frame.size.width, frame.size.height);
    
    [super setFrame:frame];
    [self setNeedsDisplay];
}

- (void)drawRect:(CGRect)rect {
    
    
    CGFloat centerX = rect.size.width / 2;
    CGFloat centerY = rect.size.height / 2;
    
    CGContextRef context = UIGraphicsGetCurrentContext();
    [[UIColor whiteColor] set];
    CGContextFillRect(context, rect);
    
    CGContextSetStrokeColorWithColor(context, self.strokeColor.CGColor);
    CGContextSetFillColorWithColor(context, self.fillColor.CGColor);
    CGContextSetLineWidth(context, self.lineWidth);
    CGContextAddArc(context, centerX, centerY, (self.radius - self.lineWidth) * 0.5, 0, 2*M_PI, 0);
    CGContextDrawPath(context, kCGPathFillStroke);
    
}


@end
