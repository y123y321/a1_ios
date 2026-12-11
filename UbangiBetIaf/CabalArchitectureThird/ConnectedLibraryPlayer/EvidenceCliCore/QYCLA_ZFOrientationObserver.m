
// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFOrientationObserver.h"
#import "ZFPlayer.h"

#define SysVersion [[UIDevice currentDevice] systemVersion].floatValue

@interface UIWindow (CurrentViewController)




+ (UIViewController*)zf_currentViewController;

@end

@implementation UIWindow (CurrentViewController)

+ (UIViewController*)zf_currentViewController; {
    UIWindow *window = [[UIApplication sharedApplication].delegate window];
    UIViewController *topViewController = [window rootViewController];
    while (true) {
        if (topViewController.presentedViewController) {
            topViewController = topViewController.presentedViewController;
        } else if ([topViewController isKindOfClass:[UINavigationController class]] && [(UINavigationController*)topViewController topViewController]) {
            topViewController = [(UINavigationController *)topViewController topViewController];
        } else if ([topViewController isKindOfClass:[UITabBarController class]]) {
            UITabBarController *tab = (UITabBarController *)topViewController;
            topViewController = tab.selectedViewController;
        } else {
            break;
        }
    }
    return topViewController;
}

@end

@interface QYCLA_ZFOrientationObserver ()

@property (nonatomic, weak) UIView *view;

@property (nonatomic, assign, getter=qyParm_isFullScreen) BOOL qyParm_fullScreen;

@property (nonatomic, strong) UIView *cell;

@property (nonatomic, assign) NSInteger qyParm_playerViewTag;

@property (nonatomic, assign) ZFRotateType qyParm_roateType;

@property (nonatomic, strong) UIView *qyParm_blackView;

@end

@implementation QYCLA_ZFOrientationObserver

- (instancetype)init {
    self = [super init];
    if (self) {
        _duration = 0.30;
        _qyParm_fullScreenMode = ZFFullScreenModeLandscape;
        _qyParm_supportInterfaceOrientation = ZFInterfaceOrientationMaskAllButUpsideDown;
        _allowOrentitaionRotation = YES;
        _qyParm_roateType = ZFRotateTypeNormal;
    }
    return self;
}

- (void)updateRotateView:(UIView *)rotateView
           containerView:(UIView *)containerView {
    self.view = rotateView;
    self.containerView = containerView;
}

- (void)cellModelRotateView:(UIView *)rotateView rotateViewAtCell:(UIView *)cell qyParm_playerViewTag:(NSInteger)qyParm_playerViewTag {
    self.qyParm_roateType = ZFRotateTypeCell;
    self.view = rotateView;
    self.cell = cell;
    self.qyParm_playerViewTag = qyParm_playerViewTag;
}

- (void)cellOtherModelRotateView:(UIView *)rotateView containerView:(UIView *)containerView {
    self.qyParm_roateType = ZFRotateTypeCellOther;
    self.view = rotateView;
    self.containerView = containerView;
}

- (void)dealloc {
    [self removeDeviceOrientationObserver];
    [self.qyParm_blackView removeFromSuperview];
}

- (void)addDeviceOrientationObserver {
    if (![UIDevice currentDevice].generatesDeviceOrientationNotifications) {
        [[UIDevice currentDevice] beginGeneratingDeviceOrientationNotifications];
    }
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(handleDeviceOrientationChange) name:UIDeviceOrientationDidChangeNotification object:nil];
}

- (void)removeDeviceOrientationObserver {
    if (![UIDevice currentDevice].generatesDeviceOrientationNotifications) {
        [[UIDevice currentDevice] endGeneratingDeviceOrientationNotifications];
    }
    [[NSNotificationCenter defaultCenter] removeObserver:self name:UIDeviceOrientationDidChangeNotification object:nil];
}

- (void)handleDeviceOrientationChange {
    if (self.qyParm_fullScreenMode == ZFFullScreenModePortrait || !self.allowOrentitaionRotation) return;
    if (UIDeviceOrientationIsValidInterfaceOrientation([UIDevice currentDevice].orientation)) {
        _qyParm_currentOrientation = (UIInterfaceOrientation)[UIDevice currentDevice].orientation;
    } else {
        _qyParm_currentOrientation = UIInterfaceOrientationUnknown;
        return;
    }
    
    UIInterfaceOrientation qyParm_currentOrientation = [UIApplication sharedApplication].statusBarOrientation;
    if (_qyParm_currentOrientation == qyParm_currentOrientation && ![self isNeedAdaptiveiOS8Rotation] && !self.qyParm_forceDeviceOrientation) return;
    
    switch (_qyParm_currentOrientation) {
        case UIInterfaceOrientationPortrait: {
            if ([self isSupportedPortrait]) {
                [self enterLandscapeFullScreen:UIInterfaceOrientationPortrait animated:YES];
            }
        }
            break;
        case UIInterfaceOrientationLandscapeLeft: {
            if ([self isSupportedLandscapeLeft]) {
                [self enterLandscapeFullScreen:UIInterfaceOrientationLandscapeLeft animated:YES];
            }
        }
            break;
        case UIInterfaceOrientationLandscapeRight: {
             if ([self isSupportedLandscapeRight]) {
                 [self enterLandscapeFullScreen:UIInterfaceOrientationLandscapeRight animated:YES];
             }
        }
            break;
        default: break;
    }
}

- (void)enterLandscapeFullScreen:(UIInterfaceOrientation)orientation animated:(BOOL)animated {
    if (self.qyParm_fullScreenMode == ZFFullScreenModePortrait) return;
    _qyParm_currentOrientation = orientation;
    UIView *superview = nil;
    CGRect frame;
    if ([self isNeedAdaptiveiOS8Rotation] || self.qyParm_forceDeviceOrientation) {
        if (UIInterfaceOrientationIsLandscape(orientation)) {
            if (self.qyParm_fullScreen) return;
            superview = self.qyParm_fullScreenContainerView;
            self.qyParm_fullScreen = YES;
        } else {
            if (!self.qyParm_fullScreen) return;
            if (self.qyParm_roateType == ZFRotateTypeCell) superview = [self.cell viewWithTag:self.qyParm_playerViewTag];
            else superview = self.containerView;
            self.qyParm_fullScreen = NO;
            if (self.qyParm_blackView.superview != nil) [self.qyParm_blackView removeFromSuperview];
        }
        if (self.qyParm_orientationWillChange) self.qyParm_orientationWillChange(self, self.qyParm_isFullScreen);
        
        [superview addSubview:self.view];
        if (animated) {
            [UIView animateWithDuration:self.duration animations:^{
                self.view.frame = superview.bounds;
                [self.view layoutIfNeeded];
                [self interfaceOrientation:orientation];
            } completion:^(BOOL finished) {
                if (self.qyParm_fullScreen) {
                    [superview insertSubview:self.qyParm_blackView belowSubview:self.view];
                    self.qyParm_blackView.frame = superview.bounds;
                }
                if (self.qyParm_orientationDidChanged) self.qyParm_orientationDidChanged(self, self.qyParm_isFullScreen);
            }];
        } else {
            self.view.frame = superview.bounds;
            [self.view layoutIfNeeded];
            [UIView animateWithDuration:0 animations:^{
                [self interfaceOrientation:orientation];
            }];
            if (self.qyParm_fullScreen) {
                [superview insertSubview:self.qyParm_blackView belowSubview:self.view];
                self.qyParm_blackView.frame = superview.bounds;
            }
            if (self.qyParm_orientationDidChanged) self.qyParm_orientationDidChanged(self, self.qyParm_isFullScreen);
        }
        return;
    }
    
    if (UIInterfaceOrientationIsLandscape(orientation)) {
        superview = self.qyParm_fullScreenContainerView;
        if (!self.qyParm_isFullScreen) { 
            self.view.frame = [self.view convertRect:self.view.frame toView:superview];
        }
        self.qyParm_fullScreen = YES;
        [superview addSubview:_view];
    } else {
        if (self.qyParm_roateType == ZFRotateTypeCell) superview = [self.cell viewWithTag:self.qyParm_playerViewTag];
        else superview = self.containerView;
        self.qyParm_fullScreen = NO;
        if (self.qyParm_blackView.superview != nil) [self.qyParm_blackView removeFromSuperview];
    }
    frame = [superview convertRect:superview.bounds toView:self.qyParm_fullScreenContainerView];
    
    [UIApplication sharedApplication].statusBarOrientation = orientation;
    
    if (SysVersion >= 8.0 && SysVersion < 9.0) {
        NSInteger windowCount = [[[UIApplication sharedApplication] windows] count];
        if(windowCount > 1) {
            UIWindow *keyboardWindow = [[[UIApplication sharedApplication] windows] objectAtIndex:(windowCount-1)];
            if (UIInterfaceOrientationIsLandscape(orientation)) {
                keyboardWindow.bounds = CGRectMake(0, 0, MAX(ZFPlayerScreenHeight, ZFPlayerScreenWidth), MIN(ZFPlayerScreenHeight, ZFPlayerScreenWidth));
            } else {
                keyboardWindow.bounds = CGRectMake(0, 0, MIN(ZFPlayerScreenHeight, ZFPlayerScreenWidth), MAX(ZFPlayerScreenHeight, ZFPlayerScreenWidth));
            }
            keyboardWindow.transform = [self getTransformRotationAngle:orientation];
        }
    }
    
    if (self.qyParm_orientationWillChange) self.qyParm_orientationWillChange(self, self.qyParm_isFullScreen);
    if (animated) {
        [UIView animateWithDuration:self.duration animations:^{
            self.view.transform = [self getTransformRotationAngle:orientation];
            [UIView animateWithDuration:self.duration animations:^{
                self.view.frame = frame;
                [self.view layoutIfNeeded];
            }];
        } completion:^(BOOL finished) {
            [superview addSubview:self.view];
            self.view.frame = superview.bounds;
            if (self.qyParm_fullScreen) {
                [superview insertSubview:self.qyParm_blackView belowSubview:self.view];
                self.qyParm_blackView.frame = superview.bounds;
            }
            if (self.qyParm_orientationDidChanged) self.qyParm_orientationDidChanged(self, self.qyParm_isFullScreen);
        }];
    } else {
        self.view.transform = [self getTransformRotationAngle:orientation];
        [superview addSubview:self.view];
        self.view.frame = superview.bounds;
        [self.view layoutIfNeeded];
        if (self.qyParm_fullScreen) {
            [superview insertSubview:self.qyParm_blackView belowSubview:self.view];
            self.qyParm_blackView.frame = superview.bounds;
        }
        if (self.qyParm_orientationDidChanged) self.qyParm_orientationDidChanged(self, self.qyParm_isFullScreen);
    }
}

- (void)interfaceOrientation:(UIInterfaceOrientation)orientation {
    if ([[UIDevice currentDevice] respondsToSelector:@selector(setOrientation:)]) {
        SEL selector = NSSelectorFromString(kHMD("setOrientation:"));

        NSInvocation *invocation = [NSInvocation invocationWithMethodSignature:[UIDevice instanceMethodSignatureForSelector:selector]];
        [invocation setSelector:selector];
        [invocation setTarget:[UIDevice currentDevice]];
        int val = orientation;
        [invocation setArgument:&val atIndex:2];
        [invocation invoke];
    }
}

- (BOOL)isNeedAdaptiveiOS8Rotation {
    NSArray<NSString *> *versionStrArr = [[UIDevice currentDevice].systemVersion componentsSeparatedByString:@"."];

    int firstVer = [[versionStrArr objectAtIndex:0] intValue];
    int secondVer = [[versionStrArr objectAtIndex:1] intValue];
    if (firstVer == 8) {
        if (secondVer >= 1 && secondVer <= 3) {
            return YES;
        }
    }
    return NO;
}

- (CGAffineTransform)getTransformRotationAngle:(UIInterfaceOrientation)orientation {
    if (orientation == UIInterfaceOrientationPortrait) {
        return CGAffineTransformIdentity;
    } else if (orientation == UIInterfaceOrientationLandscapeLeft){
        return CGAffineTransformMakeRotation(-M_PI_2);
    } else if(orientation == UIInterfaceOrientationLandscapeRight){
        return CGAffineTransformMakeRotation(M_PI_2);
    }
    return CGAffineTransformIdentity;
}

- (void)enterPortraitFullScreen:(BOOL)qyParm_fullScreen animated:(BOOL)animated {
    if (self.qyParm_fullScreenMode == ZFFullScreenModeLandscape) return;
    UIView *superview = nil;
    if (qyParm_fullScreen) {
        superview = self.qyParm_fullScreenContainerView;
        self.view.frame = [self.view convertRect:self.view.frame toView:superview];
        [superview addSubview:self.view];
        self.qyParm_fullScreen = YES;
    } else {
        if (self.qyParm_roateType == ZFRotateTypeCell) {
            superview = [self.cell viewWithTag:self.qyParm_playerViewTag];
        } else {
            superview = self.containerView;
        }
        self.qyParm_fullScreen = NO;
    }
    if (self.qyParm_orientationWillChange) self.qyParm_orientationWillChange(self, self.qyParm_isFullScreen);
    CGRect frame = [superview convertRect:superview.bounds toView:self.qyParm_fullScreenContainerView];
    if (animated) {
        [UIView animateWithDuration:self.duration animations:^{
            self.view.frame = frame;
            [self.view layoutIfNeeded];
        } completion:^(BOOL finished) {
            [superview addSubview:self.view];
            self.view.frame = superview.bounds;
            if (self.qyParm_orientationDidChanged) self.qyParm_orientationDidChanged(self, self.qyParm_isFullScreen);
        }];
    } else {
        [superview addSubview:self.view];
        self.view.frame = superview.bounds;
        [self.view layoutIfNeeded];
        if (self.qyParm_orientationDidChanged) self.qyParm_orientationDidChanged(self, self.qyParm_isFullScreen);
    }
}

- (void)exitFullScreenWithAnimated:(BOOL)animated {
    if (self.qyParm_fullScreenMode == ZFFullScreenModeLandscape) {
        [self enterLandscapeFullScreen:UIInterfaceOrientationPortrait animated:animated];
    } else if (self.qyParm_fullScreenMode == ZFFullScreenModePortrait) {
        [self enterPortraitFullScreen:NO animated:animated];
    }
}

- (BOOL)isSupportedPortrait {
    return self.qyParm_supportInterfaceOrientation & ZFInterfaceOrientationMaskPortrait;
}

- (BOOL)isSupportedLandscapeLeft {
    return self.qyParm_supportInterfaceOrientation & ZFInterfaceOrientationMaskLandscapeLeft;
}

- (BOOL)isSupportedLandscapeRight {
    return self.qyParm_supportInterfaceOrientation & ZFInterfaceOrientationMaskLandscapeRight;
}

- (UIView *)qyParm_blackView {
    if (!_qyParm_blackView) {
        _qyParm_blackView = [UIView new];
        _qyParm_blackView.backgroundColor = [UIColor blackColor];
    }
    return _qyParm_blackView;
}


- (void)setQyParm_lockedScreen:(BOOL)qyParm_lockedScreen {
    _qyParm_lockedScreen = qyParm_lockedScreen;
    if (qyParm_lockedScreen) {
        [self removeDeviceOrientationObserver];
    } else {
        [self addDeviceOrientationObserver];
    }
}

- (UIView *)qyParm_fullScreenContainerView {
    if (!_qyParm_fullScreenContainerView) {
        _qyParm_fullScreenContainerView = [UIApplication sharedApplication].keyWindow;
    }
    return _qyParm_fullScreenContainerView;
}

- (void)setQyParm_fullScreen:(BOOL)qyParm_fullScreen {
    _qyParm_fullScreen = qyParm_fullScreen;
    [[UIWindow zf_currentViewController] setNeedsStatusBarAppearanceUpdate];
}

- (void)setQyParm_statusBarHidden:(BOOL)qyParm_statusBarHidden {
    _qyParm_statusBarHidden = qyParm_statusBarHidden;
    [[UIWindow zf_currentViewController] setNeedsStatusBarAppearanceUpdate];
}

@end
