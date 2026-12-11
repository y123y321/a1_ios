
#import "UIView+ZHNFirework.h"
#define RandomColor [UIColor colorWithRed:arc4random_uniform(256)/255.0 green:arc4random_uniform(256)/255.0 blue:arc4random_uniform(256)/255.0 alpha:1.0]
static const CGFloat KfireworkItemCount = 50;
static const CGFloat KTransLateStep1XMaxdelta = 30;
static const CGFloat KTransLateStep1YMaxdelta = 50;
static const CGFloat KTransLateStep1YMiniAdd = 100;
@implementation UIView (ZHNFirework)
- (void)qyFunc_fireInTheHole {
    [self p_fire];
}

- (void)p_fire {
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    CGPoint center = [self.superview convertPoint:self.center toView:window];
    for (int index = 0; index < KfireworkItemCount; index++) {
        ZHNFireView *item = [[ZHNFireView alloc]init];
        CGFloat wh = arc4random()%20 * 0.4 + 6;
        item.center = center;
        item.bounds = CGRectMake(0, 0, wh, wh);
        item.backgroundColor = RandomColor;
        item.layer.zPosition = 1000;
        if (index > KfireworkItemCount/2) {
            [item qyFunc_animateIsDirectionLeft:YES];
        }else {
            [item qyFunc_animateIsDirectionLeft:NO];
        }
        [window addSubview:item];
    }
}
@end

static NSString *const KTranslateStep1Key = @"KTranslateStep1Key";
static NSString *const KTranslateStep2Key = @"KTranslateStep2Key";
static NSString *const KTranslateStep3Key = @"KTranslateStep3Key";
@interface ZHNFireView()<CAAnimationDelegate>
@property (nonatomic,assign) BOOL qyParm_isDirectionLeft;
@property (nonatomic,assign) CGPoint qyParm_currentPoint;
@end

@implementation ZHNFireView
- (void)qyFunc_animateIsDirectionLeft:(BOOL)qyParm_isDirectionLeft {
    self.qyParm_isDirectionLeft = qyParm_isDirectionLeft;
    CGPoint centerPoint = self.center;
    int step1YDelta = arc4random()%(int)KTransLateStep1YMaxdelta;
    int step1XDelta = arc4random()%(int)KTransLateStep1XMaxdelta;
    step1XDelta = qyParm_isDirectionLeft ? -step1XDelta : step1XDelta;
    self.qyParm_currentPoint = CGPointMake(centerPoint.x + step1XDelta, centerPoint.y - step1YDelta - KTransLateStep1YMiniAdd);
    CABasicAnimation *translateStep1Animate = [CABasicAnimation animationWithKeyPath:kHMD("position")];



    translateStep1Animate.duration = 0.2;
    translateStep1Animate.toValue = @(self.qyParm_currentPoint);
    translateStep1Animate.fillMode = kCAFillModeForwards;
    translateStep1Animate.removedOnCompletion = NO;
    translateStep1Animate.delegate = self;
    [self.layer addAnimation:translateStep1Animate forKey:KTranslateStep1Key];
    CGFloat rotaX = (CGFloat)(arc4random()%10)/10;
    CGFloat rotaY = (CGFloat)(arc4random()%10)/10;
    CGFloat rotaZ = (CGFloat)(arc4random()%10)/10;
    CABasicAnimation *rotationAnimate = [CABasicAnimation animationWithKeyPath:@"transform"];

    rotationAnimate.duration = (arc4random()%10) * 0.05 + 0.2;
    rotationAnimate.cumulative = YES;
    rotationAnimate.repeatCount = MAXFLOAT;
    rotationAnimate.toValue = [NSValue valueWithCATransform3D:CATransform3DMakeRotation(M_PI, rotaX, rotaY, rotaZ)];
    [self.layer addAnimation:rotationAnimate forKey:nil];
}

- (void)animationDidStop:(CAAnimation *)qyParm_anim finished:(BOOL)flag {
    if (qyParm_anim == [self.layer animationForKey:KTranslateStep1Key]) {
        [self p_translateAnimateStepTwo];
    }
    if (qyParm_anim == [self.layer animationForKey:KTranslateStep2Key]) {
        [self removeFromSuperview];
    }
}

- (void)p_translateAnimateStepTwo {
    UIBezierPath *path = [UIBezierPath bezierPath];
    CGPoint qyParm_currentPoint = self.qyParm_currentPoint;
    [path moveToPoint:qyParm_currentPoint];
    int qyParm_controlPointXDelta = arc4random()%300;
    int qyParm_controlPointYDelta = arc4random()%300 + 200;
    qyParm_controlPointXDelta = self.qyParm_isDirectionLeft ? -qyParm_controlPointXDelta : qyParm_controlPointXDelta;
    CGPoint controlPoint = CGPointMake(qyParm_currentPoint.x + qyParm_controlPointXDelta, qyParm_currentPoint.y - qyParm_controlPointYDelta);
    
    int qyParm_toPointXDelta = arc4random()%300;
    qyParm_toPointXDelta = self.qyParm_isDirectionLeft ? -qyParm_toPointXDelta : qyParm_toPointXDelta;
    CGFloat toY = [UIScreen mainScreen].bounds.size.height;
    CGPoint toPoint = CGPointMake(qyParm_currentPoint.x + qyParm_controlPointXDelta - qyParm_toPointXDelta, toY);
    
    [path addQuadCurveToPoint:toPoint controlPoint:controlPoint];
    CAKeyframeAnimation *translateAnimate = [CAKeyframeAnimation animationWithKeyPath:kHMD("position")];



    translateAnimate.delegate = self;
    translateAnimate.duration = arc4random()%5 * 0.1 + 1.3;
    translateAnimate.path = path.CGPath;
    translateAnimate.fillMode = kCAFillModeForwards;
    translateAnimate.removedOnCompletion = NO;
    [self.layer addAnimation:translateAnimate forKey:KTranslateStep2Key];
}

@end



