//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYProgressView.h"

@implementation QYCLA_PYProgressView

- (instancetype)init
{
    if (self = [super init]) {
        [self initializeLabel];
    }
    return self;
}

- (void)qyParm_setProgress:(CGFloat)progress animated:(BOOL)animated
{
    dispatch_async(dispatch_get_main_queue(), ^{
        [super setProgress:progress animated:animated];
        self.qyParm_progressLabel.text = [[NSString stringWithFormat:kHMD("%.0f%%"), progress * 100] stringByReplacingOccurrencesOfString:@"-" withString:@""];


    });
}






- (void)initializeLabel
{
    self.qyParm_progressLabel = [[UILabel alloc] initWithFrame:self.bounds];
    self.qyParm_progressLabel.autoresizingMask = UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth;
    self.qyParm_progressLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_progressLabel.backgroundColor = [UIColor clearColor];
    self.qyParm_progressLabel.font = [UIFont systemFontOfSize:14];
    self.qyParm_progressLabel.textColor = [UIColor whiteColor];
    self.qyParm_roundedCorners = 10; 
    [self addSubview:self.qyParm_progressLabel];
}

@end
