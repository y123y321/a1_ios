
#import "QYCLA_DatingFailureView.h"

@interface QYCLA_DatingFailureView ()<UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIImageView *qyParm_containerImageView;

@end

@implementation QYCLA_DatingFailureView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.qyParm_containerImageView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_containerImageView = [[UIImageView alloc] init];
    qyParm_containerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("dating_result_failure")];

    [self addSubview:qyParm_containerImageView];
    self.qyParm_containerImageView = qyParm_containerImageView;
}


- (void)qyFunc_showView {
   
    self.qyParm_containerImageView.alpha = 0;
    self.backgroundColor = [UIColor clearColor];
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_containerImageView.alpha = 1;
        self.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_containerImageView.alpha = 0;
        self.backgroundColor = [UIColor clearColor];
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containerImageViewW = kScaleWidth(343);
    CGFloat containerImageViewH = kScaleWidth(134);
    CGFloat containerImageViewX = (self.width - containerImageViewW) * 0.5;
    CGFloat containerImageViewY = kScaleWidth(145);
    self.qyParm_containerImageView.frame = CGRectMake(containerImageViewX, containerImageViewY, containerImageViewW, containerImageViewH);
    
}

@end
