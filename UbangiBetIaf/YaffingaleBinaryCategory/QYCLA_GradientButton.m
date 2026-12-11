
#import "QYCLA_GradientButton.h"

@implementation QYCLA_GradientButton

- (void)drawRect:(CGRect)rect {
    
    
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    NSMutableArray *colors = [NSMutableArray arrayWithCapacity:[self.qyParm_gradientColorArrays count]];
    [self.qyParm_gradientColorArrays enumerateObjectsUsingBlock:^(id obj, NSUInteger idx, BOOL *stop) {
        if ([obj isKindOfClass:[UIColor class]]) {
            [colors addObject:(__bridge id)[obj CGColor]];
        } else if (CFGetTypeID((__bridge void *)obj) == CGColorGetTypeID()) {
            [colors addObject:obj];
        } else {
            @throw [NSException exceptionWithName:@"CRGradientLabelError"
                                           reason:@"Object in qyParm_gradientColors array is not a UIColor or CGColorRef"
                                         userInfo:NULL];
        }
    }];
    
    CGContextSaveGState(context);
    CGContextScaleCTM(context, 1.0, -1.0);
    CGContextTranslateCTM(context, 0, -rect.size.height);
    
    CGGradientRef gradient = CGGradientCreateWithColors(NULL, (__bridge CFArrayRef)colors, NULL);
    
    CGSize imageSize = rect.size;
    
    CGPoint startPoint;
    CGPoint endPoint;
    switch (self.qyParm_gradientType) {
        case YZEGradientTypeTopToBottom:
            startPoint = CGPointMake(0.0, imageSize.height);
            endPoint = CGPointMake(0.0, 0.0);
            break;
        case YZEGradientTypeLeftToRight:
            startPoint = CGPointMake(0.0, 0.0);
            endPoint = CGPointMake(imageSize.width, 0.0);
            break;
        case YZEGradientTypeLeftBottomToRightTop:
            startPoint = CGPointMake(0.0, 0.0);
            endPoint = CGPointMake(imageSize.width, imageSize.height);
            break;
        case YZEGradientTypeLeftTopToRightBottom:
            startPoint = CGPointMake(0.0, imageSize.height);
            endPoint = CGPointMake(imageSize.width, 0.0);
            break;
        default:
            startPoint = CGPointMake(imageSize.width/2, 0.0);
            endPoint = CGPointMake(imageSize.width/2, imageSize.height);
            break;
    }
    
    
    CGContextDrawLinearGradient(context, gradient, startPoint, endPoint,
                                kCGGradientDrawsAfterEndLocation | kCGGradientDrawsBeforeStartLocation);
    
    CGGradientRelease(gradient);
    CGContextRestoreGState(context);
    
    [super drawRect: rect];
}

@end
