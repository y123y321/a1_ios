
#import "SYProgressView.h"

@implementation SYProgressView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.label.hidden = YES;
        self.layer.masksToBounds = YES;
        _progressColor = [UIColor blueColor];
        _defaultColor = [UIColor lightGrayColor];
        _lineColor = [UIColor blackColor];
        _lineWidth = 1.0;
        _isAnimation = NO;
    }
    return self;
}


- (SYAnimationLabel *)label
{
    if (_label == nil) {
        _label = [[SYAnimationLabel alloc] initWithFrame:self.bounds];
        [self addSubview:self.label];
        _label.layer.masksToBounds = YES;
        _label.backgroundColor = [UIColor clearColor];
        _label.textColor = [UIColor blackColor];
        _label.textAlignment = NSTextAlignmentCenter;
    }
    return _label;
}



- (void)initializeProgress
{
    
}

@end
