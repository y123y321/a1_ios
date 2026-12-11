
#import "QYCLA_AmplitudeView.h"


@interface QYCLA_AmplitudeView ()
@property (nonatomic, weak) CAReplicatorLayer *qyParm_replicatorLayer;
@property (nonatomic, weak) CAGradientLayer *qyParm_amplitudeLayer;
@end

@implementation QYCLA_AmplitudeView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_default];
    }
    return self;
}

- (void)qyFunc_default {
    
    self.qyParm_amplitudeAnchorPoint = CGPointMake(0, 1);
    self.qyParm_amplitudeCount = 3;
    self.qyParm_amplitudeColor = [UIColor whiteColor];
    self.qyParm_amplitudePosition = CGPointMake(0, 100);
    self.qyParm_amplitudeInstanceWidth = 35;
    self.qyParm_amplitudeSize = CGSizeMake(30, 100);
    self.qyParm_amplitudeCornerRadius = 0;
   
}



- (void)qyFunc_setUpView {
    
    
    
    
    CAReplicatorLayer *qyParm_replicatorLayer = [CAReplicatorLayer layer];


    qyParm_replicatorLayer.backgroundColor = [UIColor clearColor].CGColor;

    [self.layer addSublayer:qyParm_replicatorLayer];
    
    self.qyParm_replicatorLayer = qyParm_replicatorLayer;
    
    
    CAGradientLayer *qyParm_amplitudeLayer = [CAGradientLayer layer];
 
    qyParm_amplitudeLayer.startPoint = CGPointMake(0, 0);
    qyParm_amplitudeLayer.endPoint = CGPointMake(0, 1);
    

    [qyParm_replicatorLayer addSublayer:qyParm_amplitudeLayer];
    self.qyParm_amplitudeLayer = qyParm_amplitudeLayer;
    

   qyParm_replicatorLayer.instanceDelay = 0.15;

}

- (void)setQyParm_amplitudeCornerRadius:(CGFloat)qyParm_amplitudeCornerRadius {
    _qyParm_amplitudeCornerRadius = qyParm_amplitudeCornerRadius;

    
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];

    qyParm_shapeLayer.path = [UIBezierPath bezierPathWithRoundedRect:self.qyParm_amplitudeLayer.bounds byRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadii:CGSizeMake(qyParm_amplitudeCornerRadius, qyParm_amplitudeCornerRadius)].CGPath;

    self.qyParm_amplitudeLayer.mask = qyParm_shapeLayer;
}

- (void)setQyParm_amplitudeInstanceWidth:(NSInteger)qyParm_amplitudeInstanceWidth {
    _qyParm_amplitudeInstanceWidth = qyParm_amplitudeInstanceWidth;
    
    self.qyParm_replicatorLayer.instanceTransform = CATransform3DMakeTranslation(qyParm_amplitudeInstanceWidth, 0, 0);
    
}



- (void)setQyParm_amplitudeCount:(NSInteger)qyParm_amplitudeCount {
    _qyParm_amplitudeCount = qyParm_amplitudeCount;
    
    self.qyParm_replicatorLayer.instanceCount = qyParm_amplitudeCount;
}

- (void)setQyParm_amplitudeAnchorPoint:(CGPoint)qyParm_amplitudeAnchorPoint {
    _qyParm_amplitudeAnchorPoint = qyParm_amplitudeAnchorPoint;
    
    self.qyParm_amplitudeLayer.anchorPoint = qyParm_amplitudeAnchorPoint;
    
}

- (void)setQyParm_amplitudeSize:(CGSize)qyParm_amplitudeSize {
    _qyParm_amplitudeSize = qyParm_amplitudeSize;
    
    self.qyParm_amplitudeLayer.bounds = CGRectMake(0, 0, qyParm_amplitudeSize.width, qyParm_amplitudeSize.height);
}


- (void)setQyParm_amplitudePosition:(CGPoint)qyParm_amplitudePosition {
    _qyParm_amplitudePosition = qyParm_amplitudePosition;
    
    self.qyParm_amplitudeLayer.position = qyParm_amplitudePosition;
}

- (void)setQyParm_amplitudeColor:(UIColor *)qyParm_amplitudeColor {
    _qyParm_amplitudeColor = qyParm_amplitudeColor;
    
    self.qyParm_amplitudeLayer.backgroundColor = qyParm_amplitudeColor.CGColor;
    
}

- (void)setQyParm_amplitudeColors:(NSArray<UIColor *> *)qyParm_amplitudeColors {
    _qyParm_amplitudeColors = qyParm_amplitudeColors;
    
    
    NSMutableArray *temple = [NSMutableArray array];
    for (UIColor *color in qyParm_amplitudeColors) {
        
        [temple addObject:(id)color.CGColor];
        
    }
    
    self.qyParm_amplitudeLayer.colors = [temple copy];
}

- (void)qyFunc_showAnimation  {

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        CABasicAnimation *qyParm_anim = [CABasicAnimation animation];

        qyParm_anim.keyPath = kHMD("transform.scale.y");


        
        qyParm_anim.fromValue = @(0.9);
        
        qyParm_anim.toValue = @(0.1);

        qyParm_anim.autoreverses = YES;
        qyParm_anim.removedOnCompletion = NO;
        qyParm_anim.repeatCount = MAXFLOAT;

        [self.qyParm_amplitudeLayer addAnimation:qyParm_anim forKey:nil];

    });
    
}

- (void)qyFunc_removeAnimation {
    [self.qyParm_amplitudeLayer removeAllAnimations];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_replicatorLayer.frame = self.bounds;
    
}

@end
