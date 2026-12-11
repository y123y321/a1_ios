
#import "QYCLA_DALabeledCircularProgressView.h"

@implementation QYCLA_DALabeledCircularProgressView

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self initializeLabel];
    }
    return self;
}

- (id)initWithCoder:(NSCoder *)aDecoder
{
    self = [super initWithCoder:aDecoder];
    if (self) {
        [self initializeLabel];
    }
    return self;
}





- (void)initializeLabel
{
    self.qyParm_progressLabel = [[UILabel alloc] initWithFrame:self.bounds];
    self.qyParm_progressLabel.autoresizingMask = UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth;
    self.qyParm_progressLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_progressLabel.backgroundColor = [UIColor clearColor];
    [self addSubview:self.qyParm_progressLabel];
}

@end
