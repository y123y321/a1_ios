// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFFloatView.h"

@implementation QYCLA_ZFFloatView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self initilize];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)aDecoder{
    self = [super initWithCoder:aDecoder];
    if (self) {
        [self initilize];
    }
    return self;
}

- (void)initilize {
    self.qyParm_safeInsets = UIEdgeInsetsMake(0, 0, 0, 0);
    UIPanGestureRecognizer *panGestureRecognizer = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(doMoveAction:)];
    [self addGestureRecognizer:panGestureRecognizer];
}

- (void)setQyParm_parentView:(UIView *)qyParm_parentView {
    _qyParm_parentView = qyParm_parentView;
    [qyParm_parentView addSubview:self];
}


- (void)doMoveAction:(UIPanGestureRecognizer *)recognizer {
    CGPoint translation = [recognizer translationInView:self.qyParm_parentView];
    CGPoint newCenter = CGPointMake(recognizer.view.center.x + translation.x,
                                    recognizer.view.center.y + translation.y);
    
    newCenter.y = MAX(recognizer.view.frame.size.height/2 + self.qyParm_safeInsets.top, newCenter.y);
    
    newCenter.y = MIN(self.qyParm_parentView.frame.size.height - self.qyParm_safeInsets.bottom - recognizer.view.frame.size.height/2, newCenter.y);
    
    newCenter.x = MAX(recognizer.view.frame.size.width/2, newCenter.x);
    
    newCenter.x = MIN(self.qyParm_parentView.frame.size.width - recognizer.view.frame.size.width/2,newCenter.x);
    
    recognizer.view.center = newCenter;
    
    [recognizer setTranslation:CGPointZero inView:self.qyParm_parentView];
}


@end
