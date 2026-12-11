
#import "QYCLA_BaseGiftContinueView.h"
#import "QYCLA_ProgressCircleView.h"
@interface QYCLA_BaseGiftContinueView ()
@property (nonatomic, weak) UIView *shadowView;
@property (nonatomic, weak) QYCLA_ProgressCircleView *qyParm_circleView;

@property (nonatomic, strong) dispatch_source_t qyParm_continueTimer;
@property (nonatomic, assign) CGFloat qyParm_continueTime;
@end
static CGFloat const qyParm_CONTINUE_TOTAL_TIME = 3;
static CGFloat const qyParm_PER_TIME = 0.05;
@implementation QYCLA_BaseGiftContinueView

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.hidden = YES;
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIView *shadowView = [[UIView alloc] init];
    [self addSubview:shadowView];
    self.shadowView = shadowView;
    
    UIButton *qyParm_continueButton = [[UIButton alloc] init];
    qyParm_continueButton.layer.masksToBounds = YES;
    [qyParm_continueButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("gift_begain")] forState:UIControlStateNormal];

    [qyParm_continueButton addTarget:self action:@selector(qyFunc_continueSend) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_continueButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_continueButton.titleLabel.font = [UIFont fontWithName:kHMD("Impact") size:kScaleWidth(22)];


    qyParm_continueButton.contentEdgeInsets = UIEdgeInsetsMake(-15, 0, 0, 0);
    [self addSubview:qyParm_continueButton];
    
    self.qyParm_continueButton = qyParm_continueButton;
    
    
    QYCLA_ProgressCircleView *qyParm_circleView = [[QYCLA_ProgressCircleView alloc] initWithFrame:CGRectZero];
    qyParm_circleView.userInteractionEnabled = NO;
    qyParm_circleView.needShowCenterLabel = NO;
    qyParm_circleView.lineCapStyle = kCGLineCapRound;
    qyParm_circleView.qyParm_arcFinishColor = kColor(0xD7BFFF);
    qyParm_circleView.qyParm_arcUnfinishColor = [UIColor clearColor];
    qyParm_circleView.qyParm_arcBackColor = [UIColor clearColor];
    qyParm_circleView.qyParm_baseColor = kColor(0xD7BFFF);
    qyParm_circleView.width = kScaleWidth(5);
    qyParm_circleView.qyParm_totalSecond = qyParm_CONTINUE_TOTAL_TIME;
    qyParm_circleView.qyParm_isStartDisplay = YES;
    [self addSubview:qyParm_circleView];
    self.qyParm_circleView = qyParm_circleView;
    
}

- (void)qyFunc_setContinueContentWithNumber:(NSString *)number {
    
    NSInteger qyParm_num = number.intValue;
    
    if (qyParm_num > 1) {
        [self.qyParm_continueButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("gift_lj")] forState:UIControlStateNormal];

        [self.qyParm_continueButton setTitle:number forState:(UIControlStateNormal)];
    } else {
        [self.qyParm_continueButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("gift_begain")] forState:UIControlStateNormal];

        [self.qyParm_continueButton setTitle:@"" forState:(UIControlStateNormal)];




    }

    CAKeyframeAnimation *animation = [CAKeyframeAnimation animation];
    animation.keyPath = kHMD("transform.scale");

    animation.values = @[@0.5,@1.0];
    animation.duration = 0.25;
    animation.calculationMode = kCAAnimationCubicPaced;
    [self.qyParm_continueButton.layer addAnimation:animation forKey:nil];
    [self.qyParm_circleView.layer addAnimation:animation forKey:nil];
}

- (void)qyFunc_showContinueView {
    self.hidden = NO;
    self.qyParm_continueTime = qyParm_CONTINUE_TOTAL_TIME;
    self.qyParm_circleView.second = self.qyParm_continueTime;
    [self qyFunc_addTimer];
}

- (void)qyFunc_hideContinueView {
    self.hidden = YES;
    [self qyFunc_removeTimer];
}


- (void)qyFunc_addTimer {
    
    if (!self.qyParm_continueTimer) {
        dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
        self.qyParm_continueTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
        dispatch_time_t start = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC));
        uint64_t interval = (uint64_t)(qyParm_PER_TIME * NSEC_PER_SEC);
        dispatch_source_set_timer(self.qyParm_continueTimer, start, interval, 0.0 * NSEC_PER_SEC);
        dispatch_source_set_event_handler(self.qyParm_continueTimer, ^{
            
            self.qyParm_continueTime -= qyParm_PER_TIME;
            
            dispatch_async(dispatch_get_main_queue(), ^{
              
                self.qyParm_circleView.second = self.qyParm_continueTime;
                
                if (self.qyParm_continueTime <= 0) {
                    
                    [self qyFunc_removeTimer];
                    
                    self.hidden = YES;
                    
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didEndContinueWithView:)]) {
                        [self.delegate qyFunc_didEndContinueWithView:self];
                    }
                    
                }
            });
        });
        dispatch_resume(self.qyParm_continueTimer);
    }
    
}


- (void)qyFunc_removeTimer {
    
    if (self.qyParm_continueTimer) {
        dispatch_cancel(self.qyParm_continueTimer);
        self.qyParm_continueTimer = nil;
    }
}

- (void)qyFunc_continueSend {
    
    self.qyParm_continueTime = qyParm_CONTINUE_TOTAL_TIME;
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchContinueWithView:)])
        [self.delegate qyFunc_didTouchContinueWithView:self];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    CGFloat continueButtonW = kScaleWidth(74);
    CGFloat continueButtonH = kScaleWidth(76);
    CGFloat continueButtonX = self.width - continueButtonW - kScaleWidth(8);
    CGFloat continueButtonY = self.height - continueButtonH  - kSafeAreaBottomHeight;
    self.qyParm_continueButton.frame = CGRectMake(continueButtonX, continueButtonY, continueButtonW, continueButtonH);
    [self.qyParm_continueButton qyFunc_cornerAllCornersWithCornerRadius:continueButtonH * 0.5];
    
    
    CGFloat shadowViewW = kScaleWidth(80);
    CGFloat shadowViewH = kScaleWidth(80);
    CGFloat shadowViewX = continueButtonX + (continueButtonW - shadowViewW) * 0.5;
    CGFloat shadowViewY = continueButtonY + (continueButtonH - shadowViewH) * 0.5;
    self.shadowView.frame = CGRectMake(shadowViewX, shadowViewY, shadowViewW, shadowViewH);
    
    self.qyParm_circleView.frame = self.shadowView.frame;
    
    
    
    
    
    
    
}

@end
