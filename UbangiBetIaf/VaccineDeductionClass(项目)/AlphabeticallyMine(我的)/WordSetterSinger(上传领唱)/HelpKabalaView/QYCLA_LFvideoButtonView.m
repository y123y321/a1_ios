
#import "QYCLA_LFvideoButtonView.h"

@interface QYCLA_LFvideoButtonView (){
    UIView *qyParm_cycView;
    UIView *qyParm_buttonview;
    UIButton *button;
    CAShapeLayer *layer1;
    CAShapeLayer *layer2;
    
    UILabel *qyParm_timerLabel;
    
    UIButton *button1;
    UIButton *button2;
    UIButton *button3;
}

@property (nonatomic, assign) int count;

@property (nonatomic, assign) float qyParm_timeNum;

@property (nonatomic, assign) BOOL qyParm_isRecord;

@property (nonatomic, strong) YYTimer *timer;

@property (nonatomic, strong) UILabel *qyParm_tipLabel;
@property (nonatomic, strong) UILabel *centerLabel;
@property (nonatomic, strong) UILabel *bottomLabel;


@end

@implementation QYCLA_LFvideoButtonView

- (instancetype)initWithOriginY:(CGFloat)originY{
    self = [super initWithFrame:CGRectMake(0, originY, kWidth, 140)];
    if (self) {
        [self createUI];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:CGRectMake(0, frame.origin.y, kWidth, 140)];
    if (self) {
        [self createUI];
    }
    return self;
}

- (void)createUI{
    
    MJWeakSelf;
    qyParm_cycView = [[UIView alloc] initWithFrame:CGRectMake((kWidth-140)/2.0, 0, 140, 140)];
    qyParm_cycView.hidden = YES;
    [self addSubview:qyParm_cycView];
    
    qyParm_buttonview = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(52), kScaleWidth(52))];
    qyParm_buttonview.center = qyParm_cycView.center;
    [self addSubview:qyParm_buttonview];
    
    qyParm_timerLabel = [[UILabel alloc] initWithFrame:CGRectMake((qyParm_cycView.width - kScaleWidth(84)) * 0.5, -kScaleWidth(44), kScaleWidth(84), kScaleWidth(20))];
    qyParm_timerLabel.textColor = kThemeColor;
    qyParm_timerLabel.font = [UIFont fontWithName:kHMD("Impact") size:kScaleWidth(17)];


    qyParm_timerLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_timerLabel.text = kHMD("0:00");

    qyParm_timerLabel.hidden = YES;
    [qyParm_cycView addSubview:qyParm_timerLabel];
    
    
    self.qyParm_tipLabel = [[UILabel alloc] initWithFrame:CGRectMake((self.width - kScaleWidth(138)) * 0.5, qyParm_timerLabel.bottom + kScaleWidth(8), kScaleWidth(138), kScaleWidth(20))];
    self.qyParm_tipLabel.text = @"录制一段6~30s的语音";
    self.qyParm_tipLabel.textColor = [UIColor whiteColor];
    self.qyParm_tipLabel.font = kGlobelRegularFont(14);
    [self addSubview:self.qyParm_tipLabel];
    
    
    button = [UIButton buttonWithType:(UIButtonTypeCustom)];
    button.frame = CGRectMake(0, 0, kScaleWidth(86), kScaleWidth(86));
    button.center = qyParm_cycView.center;
    [button setImage:[UIImage imageNamed:kHMD("icon_record")] forState:(UIControlStateNormal)];

    [button addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [weakSelf startRecording:sender];
    }];
    
    [self addSubview:button];
    
    self.bottomLabel = [[UILabel alloc] initWithFrame:CGRectMake((self.width - kScaleWidth(56)) * 0.5, button.bottom + kScaleWidth(8), kScaleWidth(56), kScaleWidth(20))];
    self.bottomLabel.text = @"点击唱歌";
    self.bottomLabel.textColor = [UIColor whiteColor];
    self.bottomLabel.font = kGlobelRegularFont(14);
    [self addSubview:self.bottomLabel];
    
    
    
    
    
    button1 = [UIButton buttonWithType:(UIButtonTypeCustom)];
    button1.frame = qyParm_buttonview.frame;
    [button1 setImage:[UIImage imageNamed:kHMD("icon_rerecord")] forState:(UIControlStateNormal)];

    [button1 addTarget:self action:@selector(returnClicked) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:button1];
    button1.hidden = YES;
    button1.alpha = 0;
    
    button2 = [UIButton buttonWithType:(UIButtonTypeCustom)];
    CGSize size = CGSizeMake(kScaleWidth(86), kScaleWidth(86));
    button2.frame = CGRectMake((self.width - size.width) * 0.5, (self.height - size.height) * 0.5, size.width, size.height);
    [button2 setImage:[UIImage imageNamed:kHMD("icon_audition")] forState:(UIControlStateNormal)];

    [button2 setImage:[UIImage imageNamed:kHMD("icon_suspend")] forState:(UIControlStateSelected)];

    [button2 addTarget:self action:@selector(addMusicClicked:) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:button2];
    button2.hidden = YES;
    button2.alpha = 0;
    
    button3 = [UIButton buttonWithType:(UIButtonTypeCustom)];
    button3.frame = qyParm_buttonview.frame;
    [button3 setImage:[UIImage imageNamed:kHMD("icon_submit")] forState:(UIControlStateNormal)];

    [button3 addTarget:self action:@selector(confirmClicked) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:button3];
    button3.hidden = YES;
    button3.alpha = 0;
}


- (void)buttonAnimation{
    
    CABasicAnimation *animation1 = [CABasicAnimation animationWithKeyPath:kHMD("transform.scale")];

    animation1.toValue = [NSNumber numberWithFloat:0.7];
    
    CABasicAnimation *animation2 = [CABasicAnimation animationWithKeyPath:kHMD("cornerRadius")];

    animation2.toValue = [NSNumber numberWithFloat:12]; 
    
    CAAnimationGroup *group = [CAAnimationGroup animation];
    group.animations = @[animation1,animation2];
    group.duration = 0.2;
    group.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    group.removedOnCompletion = NO;
    group.fillMode = kCAFillModeForwards;
    
    [button.layer addAnimation:group forKey:nil];
}


- (void)buttonviewAnimate{
    
    CABasicAnimation *animation1 = [CABasicAnimation animationWithKeyPath:kHMD("transform.scale")];

    
    animation1.toValue = [NSNumber numberWithFloat:2.0]; 
    
    CABasicAnimation *animation2 = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];


    animation2.toValue = [NSNumber numberWithFloat:0.2]; 
    
    CAAnimationGroup *group = [CAAnimationGroup animation];
    group.animations = @[animation1,animation2];
    group.duration = 0.8;
    group.repeatCount = HUGE_VALF; 
    group.autoreverses = YES; 
    group.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    
    [qyParm_buttonview.layer addAnimation:group forKey:nil];
}

- (void)repeatShowTime {
    
    self.count++;
    qyParm_timerLabel.text = [NSString stringWithFormat:kHMD("%02d:%02d"),self.count/60,self.count%60];

    qyParm_timerLabel.hidden = false;
    
    [self lyAction];
    
    if (self.count == 30) {
        qyParm_timerLabel.hidden = true;
        if ([self.delegate respondsToSelector:@selector(qyFunc_videoEndWithTime:)]) {
            [self.delegate qyFunc_videoEndWithTime:self.count];
        }
        
        [button.layer removeAllAnimations];
        [qyParm_buttonview.layer removeAllAnimations];
        
        if (self.timer) {
            [self.timer invalidate];
            self.timer = nil;
        }
        
        qyParm_cycView.hidden = YES;
        qyParm_buttonview.hidden = YES;
        button.hidden = YES;
        self.qyParm_tipLabel.hidden = true;
        self.bottomLabel.hidden = true;
        [self buttonsMoveAnimation];
    }
}

- (void)setCount:(int)count{
    _count = count;
    int qyParm_num = self.count+1;
    [self updateProgressWithNumber:qyParm_num];
}

- (void)updateProgressWithNumber:(NSUInteger)number {
    [CATransaction begin];
    [CATransaction setAnimationTimingFunction:[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear]];
    [CATransaction setAnimationDuration:1];
    [CATransaction commit];
}


- (void)buttonsMoveAnimation{
    
    button1.hidden = NO;
    button2.hidden = NO;
    button3.hidden = NO;
    
    UILabel *label1 = [UILabel new];
    UILabel *label2 = [UILabel new];
    UILabel *label3 = [UILabel new];
    label1.frame = CGRectMake(0, button1.frame.size.height-4, button1.frame.size.width, 16);
    label1.text = @"重录";
    label1.font = kGlobelRegularFont(12);
    label1.textAlignment = NSTextAlignmentCenter;
    label1.textColor = [UIColor whiteColor];
    label1.alpha = 0;
    [button1 addSubview:label1];
    
    label2.frame = CGRectMake(0, button2.frame.size.height-16, button2.frame.size.width, 16);
    label2.text = @"试听";
    label2.font = kGlobelRegularFont(14);
    label2.textAlignment = NSTextAlignmentCenter;
    label2.textColor = [UIColor whiteColor];
    label2.alpha = 0;
    self.centerLabel = label2;
    [button2 addSubview:label2];
    
    label3.frame = CGRectMake(0, button3.frame.size.height-16, button3.frame.size.width, 16);
    label3.text = @"提交";
    label3.font = kGlobelRegularFont(12);
    label3.textAlignment = NSTextAlignmentCenter;
    label3.textColor = [UIColor whiteColor];
    label3.alpha = 0;
    [button3 addSubview:label3];
    
    CABasicAnimation *animation1 = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation.y")];

    animation1.removedOnCompletion = NO;
    animation1.duration = 0.3;
    animation1.fillMode = kCAFillModeForwards;
    animation1.toValue = @(M_PI*2);
    [button1.layer addAnimation:animation1 forKey:nil];
    
    CABasicAnimation *animation2 = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation.y")];

    animation2.removedOnCompletion = NO;
    animation2.duration = 0.3;
    animation2.fillMode = kCAFillModeForwards;
    animation2.toValue = @(-M_PI*2);
    [button3.layer addAnimation:animation2 forKey:nil];
    
    [UIView animateWithDuration:1 delay:0 usingSpringWithDamping:0.5 initialSpringVelocity:0 options:(UIViewAnimationOptionCurveEaseInOut) animations:^{
        
        button1.alpha = 1;
        button2.alpha = 1;
        button3.alpha = 1;
        
        button1.frame = CGRectMake(kScaleWidth(52),(button1.frame.size.height + button2.frame.size.height) * 0.5 - button1.frame.size.height*0.5, button1.frame.size.width, button1.frame.size.height);
        button3.frame = CGRectMake(self.width - kScaleWidth(52)*2, (button3.frame.size.height + button2.frame.size.height) * 0.5 - button3.frame.size.height*0.5, button3.frame.size.width, button3.frame.size.height);
        
    } completion:^(BOOL finished) {
        
        
    }];
    
    [UIView animateWithDuration:0.5 delay:0.5 usingSpringWithDamping:0.5 initialSpringVelocity:0 options:(UIViewAnimationOptionCurveEaseInOut) animations:^{
        label1.frame = CGRectMake(0, button1.frame.size.height+4, button1.frame.size.width, 16);
        label1.alpha = 1;
    } completion:^(BOOL finished) {
        
    }];
    
    [UIView animateWithDuration:0.5 delay:0.7 usingSpringWithDamping:0.5 initialSpringVelocity:0 options:(UIViewAnimationOptionCurveEaseInOut) animations:^{
        label2.frame = CGRectMake(0, button2.frame.size.height+8, button2.frame.size.width, 16);
        label2.alpha = 1;
    } completion:^(BOOL finished) {
        
    }];
    
    [UIView animateWithDuration:0.5 delay:0.9 usingSpringWithDamping:0.5 initialSpringVelocity:0 options:(UIViewAnimationOptionCurveEaseInOut) animations:^{
        label3.frame = CGRectMake(0, button3.frame.size.height+4, button3.frame.size.width, 16);
        label3.alpha = 1;
    } completion:^(BOOL finished) {
        
    }];
    
    
}





- (void)startRecording:(UIButton *)sender {

    if (!self.qyParm_isRecord) {
        self.qyParm_isRecord = true;
        if ([self.delegate respondsToSelector:@selector(qyFunc_videoBegin)]) {
            [self.delegate qyFunc_videoBegin];
        }
        
        qyParm_cycView.hidden = NO;
        if (self.timer) {
            [self.timer invalidate];
            self.timer = nil;
        }
        self.count = 0;
        
        self.timer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(repeatShowTime) repeats:true];
        
        self.bottomLabel.text = @"点击结束";
    } else {
        self.bottomLabel.text = @"点击唱歌";
        if (self.count < 6) {
            [Toast showTipsViewWithString:@"唱歌时间不能低于6s~"];
            return;
        }
        
        self.qyParm_isRecord = false;
        if ([self.delegate respondsToSelector:@selector(qyFunc_videoEndWithTime:)]) {
            [self.delegate qyFunc_videoEndWithTime:self.count];
        }
        
        [button.layer removeAllAnimations];
        [qyParm_buttonview.layer removeAllAnimations];
        
        if (self.timer) {
            [self.timer invalidate];
            self.timer = nil;
        }
        qyParm_cycView.hidden = YES;
        qyParm_buttonview.hidden = YES;
        button.hidden = YES;
        self.qyParm_tipLabel.hidden = true;
        self.bottomLabel.hidden = true;
        [self buttonsMoveAnimation];
        
    }
}


- (void)returnClicked{
    
    if ([self.delegate respondsToSelector:@selector(qyFunc_returnButtonClicked)]) {
        [self.delegate qyFunc_returnButtonClicked];
    }
    
    [qyParm_cycView removeFromSuperview];
    [qyParm_buttonview removeFromSuperview];
    [button removeFromSuperview];
    [button1 removeFromSuperview];
    [button2 removeFromSuperview];
    [button3 removeFromSuperview];    
    [qyParm_timerLabel removeFromSuperview];
    
    [self createUI];
}

- (void)addMusicClicked:(UIButton *)sender{
    
    sender.selected = !sender.selected;
    self.centerLabel.text = sender.selected ? @"暂停" : @"试听";
    
    if ([self.delegate respondsToSelector:@selector(qyFunc_addMusicButtonClickedWithPlaying:)]) {
        [self.delegate qyFunc_addMusicButtonClickedWithPlaying:sender.selected];
    }
    
}

- (void)confirmClicked{
    
    if ([self.delegate respondsToSelector:@selector(qyFunc_confirmButtonClickedWithTime:)]) {
        [self.delegate qyFunc_confirmButtonClickedWithTime:@(self.count).stringValue];
    }
    
}


- (void)lyAction {
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.frame = CGRectMake(0, 0, button.width, button.height);
    qyParm_shapeLayer.path = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(0, 0, button.width, button.width)].CGPath;
    qyParm_shapeLayer.fillColor = kRGBColor(0xF239F6, 0.15).CGColor;
    qyParm_shapeLayer.opacity = 0.0;
    qyParm_shapeLayer.borderWidth = 1;
    qyParm_shapeLayer.cornerRadius = button.height/2;
    qyParm_shapeLayer.borderColor = kRGBColor(0x7B33FF,0.36).CGColor;

    CAAnimationGroup *animationGroup = [CAAnimationGroup animation];
    animationGroup.animations = @[[self alphaAnimation],[self scaleAnimation]];
    animationGroup.duration = 0.8;
    animationGroup.autoreverses = NO;
    animationGroup.repeatCount = 1;
    animationGroup.removedOnCompletion = NO;
    [qyParm_shapeLayer addAnimation:animationGroup forKey:kHMD("animationGroup")];

    
    CAReplicatorLayer *qyParm_replicatorLayer = [CAReplicatorLayer layer];
    qyParm_replicatorLayer.frame = CGRectMake(0, 0, button.width, button.height);
    qyParm_replicatorLayer.instanceDelay = 0.5;
    qyParm_replicatorLayer.instanceCount = 3;
    [qyParm_replicatorLayer addSublayer:qyParm_shapeLayer];
    
    [button.layer insertSublayer:qyParm_replicatorLayer atIndex:0];
}

- (CABasicAnimation *)alphaAnimation{
    CABasicAnimation *alpha = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];


    alpha.fromValue = @(1.0);
    alpha.toValue = @(0.0);
    return alpha;
}


- (CABasicAnimation *)scaleAnimation{
    CABasicAnimation *scale = [CABasicAnimation animationWithKeyPath:@"transform"];

    scale.fromValue = [NSValue valueWithCATransform3D:CATransform3DScale(CATransform3DIdentity, 1, 1, 0.0)];
    scale.toValue = [NSValue valueWithCATransform3D:CATransform3DScale(CATransform3DIdentity, 1.5, 1.5, 0.0)];
    return scale;
}

- (void)settingPlayStaus {
    
    button2.selected = false;
    self.centerLabel.text = @"试听";
}

@end
