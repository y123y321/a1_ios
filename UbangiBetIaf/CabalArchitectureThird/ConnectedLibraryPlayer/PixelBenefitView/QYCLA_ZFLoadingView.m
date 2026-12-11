// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFLoadingView.h"

@interface QYCLA_ZFLoadingView ()

@property (nonatomic, strong, readonly) CAShapeLayer *qyParm_shapeLayer;
@property (nonatomic, assign, getter=isAnimating) BOOL qyParm_animating;
@property (nonatomic, assign) BOOL qyParm_strokeShow;

@end

@implementation QYCLA_ZFLoadingView

@synthesize lineColor = _lineColor;
@synthesize qyParm_shapeLayer = _qyParm_shapeLayer;

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self initialize];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)aDecoder {
    if (self = [super initWithCoder:aDecoder]) {
        [self initialize];
    }
    return self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    [self initialize];
}

- (void)initialize {
    [self.layer addSublayer:self.qyParm_shapeLayer];
    self.duration = 1;
    self.lineWidth = 1;
    self.lineColor = [UIColor whiteColor];
    self.userInteractionEnabled = NO;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = MIN(self.bounds.size.width, self.bounds.size.height);
    CGFloat height = width;
    self.qyParm_shapeLayer.frame = CGRectMake(0, 0, width, height);
    
    CGPoint center = CGPointMake(CGRectGetMidX(self.bounds), CGRectGetMidY(self.bounds));
    CGFloat radius = MIN(CGRectGetWidth(self.bounds) / 2, CGRectGetHeight(self.bounds) / 2) - self.qyParm_shapeLayer.lineWidth / 2;
    CGFloat startAngle = (CGFloat)(0);
    CGFloat endAngle = (CGFloat)(2*M_PI);
    UIBezierPath *path = [UIBezierPath bezierPathWithArcCenter:center radius:radius startAngle:startAngle endAngle:endAngle clockwise:YES];
    self.qyParm_shapeLayer.path = path.CGPath;
}

- (void)startAnimating {
    if (self.qyParm_animating) return;
    self.qyParm_animating = YES;
    if (self.qyParm_animType == ZFLoadingTypeFadeOut) [self fadeOutShow];
    CABasicAnimation *rotationAnim = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation.z")];

    rotationAnim.toValue = [NSNumber numberWithFloat:2 * M_PI];
    rotationAnim.duration = self.duration;
    rotationAnim.repeatCount = CGFLOAT_MAX;
    rotationAnim.removedOnCompletion = NO;
    [self.qyParm_shapeLayer addAnimation:rotationAnim forKey:kHMD("rotation")];

    if (self.qyParm_hidesWhenStopped) {
        self.hidden = NO;
    }
}

- (void)stopAnimating {
    if (!self.qyParm_animating) return;
    self.qyParm_animating = NO;
    [self.qyParm_shapeLayer removeAllAnimations];
    if (self.qyParm_hidesWhenStopped) {
        self.hidden = YES;
    }
}

- (void)fadeOutShow {
    CABasicAnimation *headAnimation = [CABasicAnimation animation];
    headAnimation.keyPath = kHMD("strokeStart");

    headAnimation.duration = self.duration / 1.5f;
    headAnimation.fromValue = @(0.f);
    headAnimation.toValue = @(0.25f);
    
    CABasicAnimation *tailAnimation = [CABasicAnimation animation];
    tailAnimation.keyPath = kHMD("strokeEnd");

    tailAnimation.duration = self.duration / 1.5f;
    tailAnimation.fromValue = @(0.f);
    tailAnimation.toValue = @(1.f);
    
    CABasicAnimation *endHeadAnimation = [CABasicAnimation animation];
    endHeadAnimation.keyPath = kHMD("strokeStart");

    endHeadAnimation.beginTime = self.duration / 1.5f;
    endHeadAnimation.duration = self.duration / 3.0f;
    endHeadAnimation.fromValue = @(0.25f);
    endHeadAnimation.toValue = @(1.f);
    
    CABasicAnimation *endTailAnimation = [CABasicAnimation animation];
    endTailAnimation.keyPath = kHMD("strokeEnd");

    endTailAnimation.beginTime = self.duration / 1.5f;
    endTailAnimation.duration = self.duration / 3.0f;
    endTailAnimation.fromValue = @(1.f);
    endTailAnimation.toValue = @(1.f);
    
    CAAnimationGroup *animations = [CAAnimationGroup animation];
    [animations setDuration:self.duration];
    [animations setAnimations:@[headAnimation, tailAnimation, endHeadAnimation, endTailAnimation]];
    animations.repeatCount = INFINITY;
    animations.removedOnCompletion = NO;
    [self.qyParm_shapeLayer addAnimation:animations forKey:kHMD("strokeAnim")];

    
    if (self.qyParm_hidesWhenStopped) {
        self.hidden = NO;
    }
}


- (CAShapeLayer *)qyParm_shapeLayer {
    if (!_qyParm_shapeLayer) {
        _qyParm_shapeLayer = [CAShapeLayer layer];
        _qyParm_shapeLayer.strokeColor = self.lineColor.CGColor;
        _qyParm_shapeLayer.fillColor = [UIColor clearColor].CGColor;
        _qyParm_shapeLayer.strokeStart = 0.1;
        _qyParm_shapeLayer.strokeEnd = 1;
        _qyParm_shapeLayer.lineCap = kHMD("round");

        _qyParm_shapeLayer.anchorPoint = CGPointMake(0.5, 0.5);
    }
    return _qyParm_shapeLayer;
}

- (UIColor *)lineColor {
    if (!_lineColor) {
        return [UIColor whiteColor];
    }
    return _lineColor;
}

- (void)setLineWidth:(CGFloat)lineWidth {
    _lineWidth = lineWidth;
    self.qyParm_shapeLayer.lineWidth = lineWidth;
}

- (void)setLineColor:(UIColor *)lineColor {
    if (!lineColor) return;
    _lineColor = lineColor;
    self.qyParm_shapeLayer.strokeColor = lineColor.CGColor;
}

- (void)setQyParm_hidesWhenStopped:(BOOL)qyParm_hidesWhenStopped {
    _qyParm_hidesWhenStopped = qyParm_hidesWhenStopped;
    self.hidden = !self.isAnimating && qyParm_hidesWhenStopped;
}

@end
