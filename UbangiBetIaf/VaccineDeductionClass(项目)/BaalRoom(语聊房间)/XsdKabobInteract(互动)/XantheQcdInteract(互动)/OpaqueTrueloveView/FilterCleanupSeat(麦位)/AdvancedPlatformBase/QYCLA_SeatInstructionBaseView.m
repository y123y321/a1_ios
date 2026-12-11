
#define TITLE_HEIGHT kScaleWidth(44)

#import "QYCLA_SeatInstructionBaseView.h"
#import "QYCLA_WebBaseView.h"

@interface QYCLA_SeatInstructionBaseView ()<UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) QYCLA_WebBaseView *qyParm_web;
@property (nonatomic, weak) UILabel *titleLabel;

@end

@implementation QYCLA_SeatInstructionBaseView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
      
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
        
        [self qyFunc_addGesture];
        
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

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)qyFunc_setUpView {
    
    CGFloat containerViewW = kScaleWidth(326);
    CGFloat containerViewH = kScaleWidth(384);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
   [self addSubview:containerView];
   self.containerView = containerView;
    [containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(9)];
    
    

    QYCLA_WebBaseView *qyParm_web = [[QYCLA_WebBaseView alloc] init];
    [containerView addSubview:qyParm_web];
    self.qyParm_web = qyParm_web;
    
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:@"white_close"] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
}

- (void)setQyParm_webUrl:(NSString *)qyParm_webUrl {
    _qyParm_webUrl = qyParm_webUrl;
    
    self.qyParm_web.url = qyParm_webUrl;
}


- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.alpha = 1;
        self.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
    
}

- (void)qyFunc_hideView {
    
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.alpha = 0;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    
    CGFloat closeButtonW = kScaleWidth(33);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = self.containerView.width - closeButtonW - kScaleWidth(4);
    CGFloat closeButtonY = (TITLE_HEIGHT - closeButtonH) * 0.5 + 0;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    CGFloat webX = 0;
    CGFloat webY = 0;
    CGFloat webW = self.containerView.width - webX * 2;
    CGFloat webH = self.containerView.height - webY;
    self.qyParm_web.frame = CGRectMake(webX, webY, webW, webH);
}

@end
