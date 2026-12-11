
#import "QYCLA_JPSuspensionView.h"
#import "QYCLA_JPSuspensionEntrance.h"


@interface QYCLA_JPSuspensionView ()
@property (nonatomic, weak) UIVisualEffectView *qyParm_effectView;
@property (nonatomic, weak) CAShapeLayer *qyParm_maskLayer;
- (CGFloat)qyParm_suspensionViewW;
- (CGFloat)qyParm_suspensionViewH;
- (CGFloat)qyParm_suspensionLogoMargin;
- (UIEdgeInsets)qyParm_suspensionScreenEdgeInsets;
@end

@implementation QYCLA_JPSuspensionView

- (CGFloat)qyParm_suspensionViewW {
    return JPSEInstance.qyParm_suspensionViewW;
}

- (CGFloat)qyParm_suspensionViewH {
    return JPSEInstance.qyParm_suspensionViewH;
}

- (CGFloat)qyParm_suspensionLogoMargin {
    return JPSEInstance.qyParm_suspensionLogoMargin;
}

- (UIEdgeInsets)qyParm_suspensionScreenEdgeInsets {
    return JPSEInstance.qyParm_suspensionScreenEdgeInsets;
}

+ (QYCLA_JPSuspensionView *)suspensionViewWithViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC {
    return [self suspensionViewWithViewController:qyParm_targetVC qyParm_isSuspensionState:NO];
}

+ (QYCLA_JPSuspensionView *)suspensionViewWithViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC qyParm_isSuspensionState:(BOOL)qyParm_isSuspensionState {
    QYCLA_JPSuspensionView *qyParm_suspensionView = [[self alloc] initWithTargetVC:qyParm_targetVC qyParm_isSuspensionState:qyParm_isSuspensionState];
    return qyParm_suspensionView;
}

- (instancetype)initWithTargetVC:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC qyParm_isSuspensionState:(BOOL)qyParm_isSuspensionState {
    if (self = [super init]) {
        _qyParm_isSuspensionState = qyParm_isSuspensionState;
        self.qyParm_targetVC = qyParm_targetVC;
        self.userInteractionEnabled = qyParm_isSuspensionState;
        
        UITapGestureRecognizer *qyParm_tapGR = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(pushTargetVC)];
        [self addGestureRecognizer:qyParm_tapGR];
        self.qyParm_tapGR = qyParm_tapGR;
        
        UIPanGestureRecognizer *qyParm_panGR = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(panHandle:)];
        [self addGestureRecognizer:qyParm_panGR];
        self.qyParm_panGR = qyParm_panGR;
        
        if (qyParm_isSuspensionState) {
            self.frame = JPSEInstance.qyParm_suspensionFrame;
            self.layer.cornerRadius = self.bounds.size.height * 0.5;
            self.layer.masksToBounds = YES;
            [self createEffectView];
            [self setupLogo];
        } else {
            self.frame = qyParm_targetVC.view.bounds;
            self.layer.shadowPath = [UIBezierPath bezierPathWithRect:qyParm_targetVC.view.bounds].CGPath;
            self.layer.shadowOpacity = 1.0;
            self.layer.shadowRadius = 10.0;
            self.layer.shadowColor = [UIColor colorWithWhite:0.0 alpha:0.35].CGColor;
        }
    }
    return self;
}

- (void)createEffectView {
}

- (void)setupLogo {
    
    if (!self.qyParm_closeButton) {
        
        CGFloat closeButtonW = kScaleWidth(20);
        CGFloat closeButtonH = kScaleWidth(20);
        CGFloat closeButtonX = kScaleWidth(16);
        CGFloat closeButtonY = (self.bounds.size.height - closeButtonH) * 0.5;
        CGRect closeButtonF = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
        UIButton *qyParm_closeButton = [[UIButton alloc] init];
        [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_suspension_close")] forState:UIControlStateNormal];

        qyParm_closeButton.frame = closeButtonF;
        [qyParm_closeButton addTarget:self action:@selector(closeSuspension) forControlEvents:UIControlEventTouchUpInside];
        [qyParm_closeButton setEnlargeEdgeWithTop:5 right:10 bottom:5 left:10];
        [self addSubview:qyParm_closeButton];
        self.qyParm_closeButton = qyParm_closeButton;
    }
    
    if (!self.qyParm_lineView) {
        
        CGFloat lineViewW = kScaleWidth(1);
        CGFloat lineViewH = kScaleWidth(15);
        CGFloat lineViewX = kScaleWidth(47);
        CGFloat lineViewY = (self.bounds.size.height - lineViewH) * 0.5;
        CGRect lineViewF = CGRectMake(lineViewX, lineViewY, lineViewW, lineViewH);
        UIView *qyParm_lineView = [[UIView alloc] init];
        qyParm_lineView.frame = lineViewF;
        qyParm_lineView.backgroundColor = kColor(0xffffff);
        [self addSubview:qyParm_lineView];
        self.qyParm_lineView = qyParm_lineView;
        
    }
    
    if (!self.qyParm_voiceButton) {
        
        CGFloat voiceButtonW = kScaleWidth(20);
        CGFloat voiceButtonH = kScaleWidth(20);
        CGFloat voiceButtonX = kScaleWidth(59);
        CGFloat voiceButtonY = (self.bounds.size.height - voiceButtonH) * 0.5;
        CGRect voiceButtonF = CGRectMake(voiceButtonX, voiceButtonY, voiceButtonW, voiceButtonH);
        UIButton *qyParm_voiceButton = [[UIButton alloc] init];
        qyParm_voiceButton.frame = voiceButtonF;
        [qyParm_voiceButton setEnlargeEdgeWithTop:5 right:10 bottom:5 left:10];
        [qyParm_voiceButton addTarget:self action:@selector(remoteVoice) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:qyParm_voiceButton];
        self.qyParm_voiceButton = qyParm_voiceButton;
        
    }
    
    if (!self.qyParm_logoView) {
        
        CGFloat wh = self.bounds.size.height - 2 * self.qyParm_suspensionLogoMargin;
        CGFloat y = (self.bounds.size.height - wh) * 0.5;
        CGFloat x =  kScaleWidth(91);
        UIImageView *qyParm_logoView = [[UIImageView alloc] initWithFrame:CGRectMake(x, y, wh, wh)];
        qyParm_logoView.contentMode = UIViewContentModeScaleAspectFill;
        qyParm_logoView.layer.cornerRadius = wh * 0.5;
        qyParm_logoView.layer.masksToBounds = YES;
        [self addSubview:qyParm_logoView];
        self.qyParm_logoView = qyParm_logoView;
    }
    
    
    
    
    if ([self.qyParm_targetVC respondsToSelector:@selector(jp_suspensionTitle)]) {
        NSString *title = [self.qyParm_targetVC jp_suspensionTitle];
        self.titleLabel.text = title;
    }
    
    if ([self.qyParm_targetVC respondsToSelector:@selector(jp_suspensionLogoImage)]) {
        UIImage *logoImage = [self.qyParm_targetVC jp_suspensionLogoImage];
        if (logoImage) {
            self.qyParm_logoView.image = logoImage;
        } else {
            if ([self.qyParm_targetVC respondsToSelector:@selector(jp_requestSuspensionLogoImageWithLogoView:)]) [self.qyParm_targetVC jp_requestSuspensionLogoImageWithLogoView:self.qyParm_logoView];
        }
    } else {
        if ([self.qyParm_targetVC respondsToSelector:@selector(jp_requestSuspensionLogoImageWithLogoView:)]) [self.qyParm_targetVC jp_requestSuspensionLogoImageWithLogoView:self.qyParm_logoView];
    }
    
    if ([self.qyParm_targetVC respondsToSelector:@selector(jp_remoteVoiceSwitchWithVoiceButton:)])
        [self.qyParm_targetVC jp_remoteVoiceSwitchWithVoiceButton:self.qyParm_voiceButton];
    
}

- (void)closeSuspension {
 
    
    
    if ([self.qyParm_targetVC respondsToSelector:@selector(jp_clickToClose)])
        [self.qyParm_targetVC jp_clickToClose];
    
    
}

- (void)remoteVoice {
    
    if ([self.qyParm_targetVC respondsToSelector:@selector(jp_remoteVoiceSwitchOperationWithVoiceButton:)]) [self.qyParm_targetVC jp_remoteVoiceSwitchOperationWithVoiceButton:self.qyParm_voiceButton];

}


- (void)shrinkSuspensionViewAnimationWithComplete:(void (^)(void))complete {
    if (_qyParm_isSuspensionState) return;
    _qyParm_isSuspensionState = YES;
    
    self.userInteractionEnabled = NO;
    
    CGRect frame = self.layer.presentationLayer ? self.layer.presentationLayer.frame : self.layer.frame;
    [self.layer removeAllAnimations];
    self.layer.transform = CATransform3DIdentity;
    self.layer.zPosition = 0;
    
    BOOL isHideNavigationBar = [self.qyParm_targetVC respondsToSelector:@selector(jp_isHideNavigationBar)] && [self.qyParm_targetVC jp_isHideNavigationBar];
    if (isHideNavigationBar) {
        self.frame = (self.superview && self.superview != JPSEInstance.window) ? [self.superview convertRect:frame toView:JPSEInstance.window] : frame;
        [JPSEInstance insertTransitionView:self];
    } else {
        self.frame = (self.superview && self.superview != JPSEInstance.qyParm_navCtr.view) ? [self.superview convertRect:frame toView:JPSEInstance.qyParm_navCtr.view] : frame;
        [JPSEInstance.qyParm_navCtr.view insertSubview:self belowSubview:JPSEInstance.qyParm_navCtr.navigationBar];
    }
    
    [self addSubview:self.qyParm_targetVC.view];
    [self createEffectView];
    [self setupLogo];
    self.qyParm_logoView.layer.opacity = 0;
    self.titleLabel.layer.opacity = 0;
    self.qyParm_closeButton.layer.opacity = 0;
    self.qyParm_lineView.layer.opacity = 0;
    self.qyParm_voiceButton.layer.opacity = 0;
    
    
//    NSTimeInterval duration = 0.375;
//    
//    [JPSEInstance playSoundForSpread:NO delay:duration * 0.5];
//    
//    
//    [UIView animateWithDuration:0 delay:0 options:kNilOptions animations:^{
//        
//        
//    } completion:^(BOOL finished) {
        JPSEInstance.qyParm_suspensionView = self;
        
        [self.qyParm_targetVC.view removeFromSuperview];
        self.qyParm_targetVC.view.layer.opacity = 1;
        
        if (!JPSEInstance.inVoice) {
            self.layer.transform = CATransform3DIdentity;
            self.layer.cornerRadius = self.qyParm_suspensionViewH * 0.5;
            self.layer.masksToBounds = YES;
            self.layer.mask = nil;
            self.frame = JPSEInstance.qyParm_suspensionFrame;
        }else{
            self.layer.transform = CATransform3DIdentity;
            self.layer.cornerRadius = 17;
            self.layer.masksToBounds = YES;
            self.layer.mask = nil;
            self.frame = CGRectMake(JPSEInstance.qyParm_suspensionFrame.origin.x, JPSEInstance.qyParm_suspensionFrame.origin.y-100, 100, 80);
            self.userInteractionEnabled = YES;
            !complete ? : complete();
            return;
        }
        
        
        
        
        if (self.qyParm_closeButton) {
            CGFloat closeButtonW = kScaleWidth(20);
            CGFloat closeButtonH = kScaleWidth(20);
            CGFloat closeButtonX = kScaleWidth(16);
            CGFloat closeButtonY = (self.bounds.size.height - closeButtonH) * 0.5;
            self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
        }
        
        if (self.qyParm_lineView) {
            
            CGFloat lineViewW = kScaleWidth(1);
            CGFloat lineViewH = kScaleWidth(15);
            CGFloat lineViewX = kScaleWidth(47);
            CGFloat lineViewY = (self.bounds.size.height - lineViewH) * 0.5;
            self.qyParm_lineView.frame = CGRectMake(lineViewX, lineViewY, lineViewW, lineViewH);
           
        }
        
        
        if (self.qyParm_voiceButton) {
            
            CGFloat voiceButtonW = kScaleWidth(20);
            CGFloat voiceButtonH = kScaleWidth(20);
            CGFloat voiceButtonX = kScaleWidth(59);
            CGFloat voiceButtonY = (self.bounds.size.height - voiceButtonH) * 0.5;
            self.qyParm_voiceButton.frame = CGRectMake(voiceButtonX, voiceButtonY, voiceButtonW, voiceButtonH);
          
        }
        
        
        if (self.qyParm_logoView) {
            
            CGFloat logoMargin = self.qyParm_suspensionLogoMargin;
            self.qyParm_logoView.frame = CGRectMake(kScaleWidth(91), logoMargin, self.qyParm_suspensionViewH - logoMargin * 2, self.qyParm_suspensionViewH - logoMargin * 2);
            self.qyParm_logoView.layer.cornerRadius = self.qyParm_logoView.frame.size.height * 0.5;
            
        }
        
        JPSEInstance.qyParm_suspensionView.alpha = 0;
        self.qyParm_logoView.layer.opacity = 1;
        self.titleLabel.layer.opacity = 1;
        self.qyParm_closeButton.layer.opacity = 1;
        self.qyParm_lineView.layer.opacity = 1;
        self.qyParm_voiceButton.layer.opacity = 1;
        self.userInteractionEnabled = YES;
        !complete ? : complete();
//    }];
}


- (void)pushTargetVC {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    kLog(@"---%@---%@---%@", YZERootViewController, vc.presentingViewController, vc.presentedViewController);
    
    if (vc.presentingViewController != nil) {
        [vc dismissViewControllerAnimated:NO completion:nil];
    }
    
    for (UIViewController *vc in JPSEInstance.qyParm_navCtr.viewControllers) {
        if (vc == self.qyParm_targetVC) {
            [JPSEInstance.qyParm_navCtr popToViewController:self.qyParm_targetVC animated:YES];
            return;
        }
    }

    [JPSEInstance pushViewController:self.qyParm_targetVC];
}

- (void)panHandle:(UIPanGestureRecognizer *)qyParm_panGR {
    
    CGPoint transition = [qyParm_panGR translationInView:self];
    [qyParm_panGR setTranslation:CGPointZero inView:self];
    
    switch (qyParm_panGR.state) {
        case UIGestureRecognizerStateBegan:
        {
            !self.qyParm_panBegan ? : self.qyParm_panBegan(qyParm_panGR);
            break;
        }
        case UIGestureRecognizerStateChanged:
        {
            CGFloat x = self.frame.origin.x + transition.x;
            CGFloat y = self.frame.origin.y + transition.y;
            CGFloat maxX = self.superview.bounds.size.width - self.frame.size.width;
            CGFloat maxY = self.superview.bounds.size.height - self.frame.size.height;
            if (x < 0) x = 0;
            if (x > maxX) x = maxX;
            if (y < 0) y = 0;
            if (y > maxY) y = maxY;
            self.frame = CGRectMake(x, y, self.frame.size.width, self.frame.size.height);
            !self.qyParm_panChanged ? : self.qyParm_panChanged(qyParm_panGR);
            break;
        }
        case UIGestureRecognizerStateEnded:
        case UIGestureRecognizerStateCancelled:
        case UIGestureRecognizerStateFailed:
        {
            if (!self.userInteractionEnabled) return;
            
            BOOL isDelete = NO;
            if (self.qyParm_panEnded) {
                isDelete = self.qyParm_panEnded(self, qyParm_panGR);
            }
            if (isDelete) return;
            
            BOOL isToLeft = CGRectGetMidX(self.frame) < self.superview.bounds.size.width * 0.5;
            CGFloat x;
            CGFloat y = self.frame.origin.y;
            CGFloat w = self.frame.size.width;
            CGFloat h = self.frame.size.height;
            if (isToLeft) {
                x = self.qyParm_suspensionScreenEdgeInsets.left;
            } else {
                x = self.superview.bounds.size.width - self.qyParm_suspensionScreenEdgeInsets.right - w;
            }
            if (y < self.qyParm_suspensionScreenEdgeInsets.top) y = self.qyParm_suspensionScreenEdgeInsets.top;
            if (CGRectGetMaxY(self.frame) > (self.superview.bounds.size.height - self.qyParm_suspensionScreenEdgeInsets.bottom)) y = self.superview.bounds.size.height - self.qyParm_suspensionScreenEdgeInsets.bottom - h;
            CGRect qyParm_suspensionFrame = CGRectMake(x, y, w, h);
            !self.qyParm_suspensionFrameDidChanged ? : self.qyParm_suspensionFrameDidChanged(qyParm_suspensionFrame);
            [self updateSuspensionFrame:qyParm_suspensionFrame animated:YES];
            break;
        }
        default:
            break;
    }
    
}

- (void)updateSuspensionFrame:(CGRect)qyParm_suspensionFrame animated:(BOOL)animated {
    if (JPSEInstance.qyParm_suspensionView != self) return;
    if (animated) {
        self.userInteractionEnabled = NO;
        [UIView animateWithDuration:0.55 delay:0 usingSpringWithDamping:0.78 initialSpringVelocity:0.1 options:kNilOptions animations:^{
            self.frame = qyParm_suspensionFrame;
        } completion:^(BOOL finished) {
            self.userInteractionEnabled = YES;
        }];
    } else {
        self.frame = qyParm_suspensionFrame;
        self.userInteractionEnabled = YES;
    }
}

- (void)drawRect:(CGRect)rect {
    
    if (JPSEInstance.inVoice) {
        [super drawRect: rect];
        return;
    }
    NSArray *qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    NSMutableArray *colors = [NSMutableArray arrayWithCapacity:[qyParm_gradientColorArrays count]];
    [qyParm_gradientColorArrays enumerateObjectsUsingBlock:^(id obj, NSUInteger idx, BOOL *stop) {
        if ([obj isKindOfClass:[UIColor class]]) {
            [colors addObject:(__bridge id)[obj CGColor]];
        } else if (CFGetTypeID((__bridge void *)obj) == CGColorGetTypeID()) {
            [colors addObject:obj];
        } else {
            @throw [NSException exceptionWithName:@"CRGradientLabelError"
                                           reason:@"Object in qyParm_gradientColors array is not a UIColor or CGColorRef"
                                         userInfo:NULL];
        }
    }];
    
    CGContextSaveGState(context);
    CGContextScaleCTM(context, 1.0, -1.0);
    CGContextTranslateCTM(context, 0, -rect.size.height);
    
    CGGradientRef gradient = CGGradientCreateWithColors(NULL, (__bridge CFArrayRef)colors, NULL);
    
    CGSize imageSize = rect.size;
    
    CGPoint startPoint = CGPointMake(0.0, imageSize.height/2);;
    CGPoint endPoint = CGPointMake(imageSize.width, imageSize.height/2);
    

    
    
    CGContextDrawLinearGradient(context, gradient, startPoint, endPoint,
                                kCGGradientDrawsAfterEndLocation | kCGGradientDrawsBeforeStartLocation);
    
    CGGradientRelease(gradient);
    CGContextRestoreGState(context);
    
    [super drawRect: rect];
}


@end
