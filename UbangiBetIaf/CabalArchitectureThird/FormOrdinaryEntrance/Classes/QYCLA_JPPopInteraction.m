
#import "QYCLA_JPPopInteraction.h"

@interface QYCLA_JPPopInteraction ()
@property (nonatomic, strong) CADisplayLink *qyParm_link;
@end

@implementation QYCLA_JPPopInteraction
{
    CGFloat _persent;
    CGFloat _linkValue;
    BOOL _isToFinish;
}

- (instancetype)init {
    if (self = [super init]) {
        self.qyParm_edgeLeftPanGR = [[UIScreenEdgePanGestureRecognizer alloc] initWithTarget:self action:@selector(edgeLeftPanHandle:)];
        self.qyParm_edgeLeftPanGR.edges = UIRectEdgeLeft;
        _linkValue = 1.0 / 24.0;
    }
    return self;
}

- (void)edgeLeftPanHandle:(UIScreenEdgePanGestureRecognizer *)qyParm_edgeLeftPanGR {
    
    UIView *referenceView = qyParm_edgeLeftPanGR.view;
    CGPoint velocity = [qyParm_edgeLeftPanGR velocityInView:referenceView];
    CGPoint transition = [qyParm_edgeLeftPanGR translationInView:referenceView];
    
    _persent = transition.x / referenceView.bounds.size.width;
    if (_persent < 0) _persent = 0;
    if (_persent > 1) _persent = 1;
    
    if (qyParm_edgeLeftPanGR.state == UIGestureRecognizerStateBegan) {
        
        self.qyParm_interaction = YES;
        !self.qyParm_panBegan ? : self.qyParm_panBegan(qyParm_edgeLeftPanGR);
        
        [self updateInteractiveTransition:_persent];
        !self.qyParm_panChanged ? : self.qyParm_panChanged(_persent, qyParm_edgeLeftPanGR);
        
    } else if (qyParm_edgeLeftPanGR.state == UIGestureRecognizerStateChanged) {
        
        [self updateInteractiveTransition:_persent];
        !self.qyParm_panChanged ? : self.qyParm_panChanged(_persent, qyParm_edgeLeftPanGR);
        
    } else if (qyParm_edgeLeftPanGR.state == UIGestureRecognizerStateEnded ||
               qyParm_edgeLeftPanGR.state == UIGestureRecognizerStateCancelled ||
               qyParm_edgeLeftPanGR.state == UIGestureRecognizerStateFailed) {
        
        self.qyParm_interaction = NO;
        BOOL isFast = velocity.x > 500;
        
        _isToFinish = isFast || _persent > 0.5;
        !self.qyParm_panWillEnded ? : self.qyParm_panWillEnded(_isToFinish, qyParm_edgeLeftPanGR);
        
        if (isFast) {
            [self finishInteractiveTransition];
            !self.qyParm_panEnded ? : self.qyParm_panEnded(_isToFinish, self.qyParm_edgeLeftPanGR);
        } else {
            [self addLink];
        }
    }
    
}

- (void)addLink {
    [self removeLink];
    self.qyParm_link = [CADisplayLink displayLinkWithTarget:self selector:@selector(linkHandle)];
    [self.qyParm_link addToRunLoop:[NSRunLoop currentRunLoop] forMode:NSRunLoopCommonModes];
}

- (void)removeLink {
    if (self.qyParm_link) {
        [self.qyParm_link invalidate];
        self.qyParm_link = nil;
    }
}

- (void)linkHandle {
    if (_isToFinish) {
        _persent += _linkValue;
        if (_persent < 1.0) {
            [self updateInteractiveTransition:_persent];
            !self.qyParm_panChanged ? : self.qyParm_panChanged(_persent, self.qyParm_edgeLeftPanGR);
        } else {
            _persent = 1.0;
            [self removeLink];
            [self finishInteractiveTransition];
            !self.qyParm_panEnded ? : self.qyParm_panEnded(YES, self.qyParm_edgeLeftPanGR);
        }
    } else {
        _persent -= _linkValue;
        if (_persent > 0) {
            [self updateInteractiveTransition:_persent];
            !self.qyParm_panChanged ? : self.qyParm_panChanged(_persent, self.qyParm_edgeLeftPanGR);
        } else {
            _persent = 0;
            [self removeLink];
            [self cancelInteractiveTransition];
            !self.qyParm_panEnded ? : self.qyParm_panEnded(NO, self.qyParm_edgeLeftPanGR);
        }
    }
}

@end

