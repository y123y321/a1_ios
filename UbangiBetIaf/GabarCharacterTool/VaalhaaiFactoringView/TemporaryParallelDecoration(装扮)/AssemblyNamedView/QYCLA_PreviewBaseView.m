
#import "QYCLA_PreviewBaseView.h"

@interface QYCLA_PreviewBaseView ()<UIGestureRecognizerDelegate>


@end

@implementation QYCLA_PreviewBaseView

- (instancetype)init {
    
    if (self = [super init]) {
        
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
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    QYCLA_GradientButton *qyParm_operationButton = [[QYCLA_GradientButton alloc] init];
    qyParm_operationButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_operationButton.qyParm_gradientColorArrays = @[kThemeColor, kThemeColor];
    [qyParm_operationButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_operationButton.titleLabel.font = kGlobelMediumFont(17);
    [qyParm_operationButton addTarget:self action:@selector(qyFunc_operation) forControlEvents:UIControlEventTouchUpInside];
    [self.containerView addSubview:qyParm_operationButton];
    self.qyParm_operationButton = qyParm_operationButton;
    
    UILabel *qyParm_previewLabel = [[UILabel alloc] init];
    qyParm_previewLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_previewLabel.font = kGlobelRegularFont(12);
    qyParm_previewLabel.text = @"预览";
    qyParm_previewLabel.textColor = kColor(0xffffff);
    qyParm_previewLabel.backgroundColor = kRGBColor(0xacacac9, 0.5);
    [containerView addSubview:qyParm_previewLabel];
    self.qyParm_previewLabel = qyParm_previewLabel;
}

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model {
    self.model = model;
    
   
    
}

- (void)qyFunc_operation {
    
    
    
}



- (void)qyFunc_showView {
    
    self.containerView.alpha = 0;
    self.backgroundColor = [UIColor clearColor];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 1;
        self.backgroundColor = kRGBColor(0x000000, 0.5);
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.alpha = 0;
        self.backgroundColor = [UIColor clearColor];
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
        if (self.qyParm_hideHandler) {
            self.qyParm_hideHandler();
        }
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat containerViewW = kScaleWidth(295);
    CGFloat containerViewH = kScaleWidth(276);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(9)];
    
    CGFloat previewLabelW = kScaleWidth(50);
    CGFloat previewLabelH = kScaleWidth(22);
    CGFloat previewLabelX = containerViewW - previewLabelW - kScaleWidth(15);
    CGFloat previewLabelY = kScaleWidth(15);
    self.qyParm_previewLabel.frame = CGRectMake(previewLabelX, previewLabelY, previewLabelW, previewLabelH);
    [self.qyParm_previewLabel qyFunc_cornerAllCornersWithCornerRadius:previewLabelH * 0.5];
  
    
    CGFloat buyButtonH = kScaleWidth(46);
    CGFloat buyButtonW = self.containerView.width;
    CGFloat buyButtonX = (self.containerView.width - buyButtonW) * 0.5;
    CGFloat buyButtonY = self.containerView.height - buyButtonH;
    self.qyParm_operationButton.frame = CGRectMake(buyButtonX, buyButtonY, buyButtonW, buyButtonH);
    
}

@end
