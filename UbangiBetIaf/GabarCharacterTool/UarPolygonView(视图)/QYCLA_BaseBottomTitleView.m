
#import "QYCLA_BaseBottomTitleView.h"

@interface QYCLA_BaseBottomTitleView ()<UIGestureRecognizerDelegate>


@end

@implementation QYCLA_BaseBottomTitleView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        [self eiliao_setUpContainerAndTitle];
        
        [self qyFunc_setUpView];
        
        [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
        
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

- (void)eiliao_setUpContainerAndTitle {
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    

    
    UIView *shadowView = [[UIView alloc] init];
    [containerView addSubview:shadowView];
    self.shadowView = shadowView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(16);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
}

- (void)qyFunc_setTitle:(NSString *)title {
    self.titleLabel.text = title;
}


- (void)qyFunc_setUpView {
    
    
    
}


- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
    
}

- (void)qyFunc_hideView {
    
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.top = self.height;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = self.containerView.width - titleLabelX * 2;
    CGFloat titleLabelH = TITLE_HEIGHT;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    self.shadowView.frame = self.titleLabel.frame;
    [self.shadowView qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
    } shadow:^(YZEShadowRelation * _Nonnull shadowRelation) {
        shadowRelation.shadowColor = kColor(0xf4f5fa);
        shadowRelation.shadowOffset = CGSizeMake(0, 1);
        shadowRelation.shadowOpacity = 1;
        shadowRelation.shadowRadius = 3.0;
    }];
    
    CGFloat closeButtonW = kScaleWidth(33);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = self.containerView.width - closeButtonW - kScaleWidth(4);
    CGFloat closeButtonY = (titleLabelH - closeButtonH) * 0.5 + titleLabelY;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
}


@end
