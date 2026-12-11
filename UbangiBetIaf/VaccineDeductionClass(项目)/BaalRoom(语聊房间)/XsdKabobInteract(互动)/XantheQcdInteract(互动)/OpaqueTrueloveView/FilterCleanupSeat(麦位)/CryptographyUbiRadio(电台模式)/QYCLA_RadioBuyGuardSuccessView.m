
#import "QYCLA_RadioBuyGuardSuccessView.h"
#import "QYCLA_YZEDelayTool.h"



@interface QYCLA_RadioBuyGuardSuccessView ()<UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIImageView *qyParm_successImageView;

@property (nonatomic, strong) QYCLA_YZEDelayTool *qyParm_tool;

@end

@implementation QYCLA_RadioBuyGuardSuccessView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_showView];
        
        

    }
    return self;
}

- (void)qyFunc_addGesture{
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_successImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_successImageView];
    self.qyParm_successImageView = qyParm_successImageView;
    
    self.qyParm_tool = [QYCLA_YZEDelayTool qyParm_delayTool];
    
    kWeakObj(self);
    [self.qyParm_tool qyParm_delayWithTime:3 handler:^{
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    
}

- (void)qyFunc_guardSuccessWithGuardType:(YZEGuardType)qyParm_guardType {
    
    if (qyParm_guardType == YZEGuardGold) {
        self.qyParm_successImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("guard_success_gold")];

    } else if (qyParm_guardType == YZEGuardSilver) {
        self.qyParm_successImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("guard_success_silver")];

    } else if (qyParm_guardType == YZEGuardBronze) {
        self.qyParm_successImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("guard_success_bronze")];

    }
    
}

- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    self.qyParm_successImageView.alpha = 0;
    [UIView animateWithDuration:0.2 animations:^{
        
        self.qyParm_successImageView.alpha = 1;
        self.backgroundColor = kRGBColor(0x000000, 0.5);
    }];
    
}

- (void)qyFunc_hideView {
    
    [self.qyParm_tool qyParm_cancelDelay];
    
 
    [UIView animateWithDuration:0.2 animations:^{
        
        self.qyParm_successImageView.alpha = 0;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat successImageViewW = kScaleWidth(324);
    CGFloat successImageViewH = kScaleWidth(329);
    CGFloat successImageViewX = (self.width - successImageViewW) * 0.5;
    CGFloat successImageViewY = (self.height - successImageViewH) * 0.5 * 0.3;;
    self.qyParm_successImageView.frame = CGRectMake(successImageViewX, successImageViewY, successImageViewW, successImageViewH);
    
}






 

 


- (void)dealloc {
    kLog(@"---%@", self);
}

@end
