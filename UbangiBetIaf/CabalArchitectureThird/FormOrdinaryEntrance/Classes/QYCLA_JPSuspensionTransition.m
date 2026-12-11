
#import "QYCLA_JPSuspensionTransition.h"
#import "QYCLA_JPSuspensionView.h"
#import "QYCLA_JPSuspensionEntrance.h"

@interface QYCLA_JPSuspensionTransition () <CAAnimationDelegate>
@property (nonatomic, assign) BOOL qyParm_isInteraction;

@property (nonatomic, assign) id <UIViewControllerContextTransitioning> qyParm_transitionContext;
@property (nonatomic, weak) UIView *containerView;

@property (nonatomic, weak) UIViewController<JPSuspensionEntranceProtocol> *qyParm_fromVC;
@property (nonatomic, weak) UIViewController<JPSuspensionEntranceProtocol> *qyParm_toVC;

@property (nonatomic, weak) UIView *qyParm_bgView;

@property (nonatomic, weak) UITabBar *tabBar;
@property (nonatomic, weak) UIView *qyParm_tabBarSuperView;
@property (nonatomic, assign) NSInteger qyParm_tabBarIndex;

@property (nonatomic, weak) UINavigationBar *qyParm_navBar;
@property (nonatomic, weak) UIView *qyParm_navBarSuperView;
@property (nonatomic, assign) NSInteger qyParm_navBarIndex;

@property (nonatomic, assign) BOOL qyParm_isTransitionCompletion;

@property (nonatomic, assign) BOOL qyParm_fromViewOriginEnabled;
@property (nonatomic, assign) BOOL qyParm_toViewOriginEnabled;

@property (nonatomic, assign) BOOL qyParm_isHideFromVCNavBar;
@property (nonatomic, assign) BOOL qyParm_isHideToVCNavBar;

@property (nonatomic, assign) BOOL qyParm_isCurrSuspensionView;
@end

@implementation QYCLA_JPSuspensionTransition

+ (QYCLA_JPSuspensionTransition *)basicPopTransitionWithIsInteraction:(BOOL)qyParm_isInteraction {
    QYCLA_JPSuspensionTransition *qyParm_suspensionTransition = [[self alloc] initWithTransitionType:JPBasicPopTransitionType];
    qyParm_suspensionTransition.qyParm_isInteraction = qyParm_isInteraction;
    return qyParm_suspensionTransition;
}

+ (QYCLA_JPSuspensionTransition *)spreadTransitionWithSuspensionView:(QYCLA_JPSuspensionView *)qyParm_suspensionView {
    QYCLA_JPSuspensionTransition *qyParm_suspensionTransition = [[self alloc] initWithTransitionType:JPSpreadSuspensionViewTransitionType];
    qyParm_suspensionTransition.qyParm_suspensionView = qyParm_suspensionView;
    return qyParm_suspensionTransition;
}

+ (QYCLA_JPSuspensionTransition *)shrinkTransitionWithSuspensionView:(QYCLA_JPSuspensionView *)qyParm_suspensionView {
    QYCLA_JPSuspensionTransition *qyParm_suspensionTransition = [[self alloc] initWithTransitionType:JPShrinkSuspensionViewTransitionType];
    qyParm_suspensionTransition.qyParm_suspensionView = qyParm_suspensionView;
    return qyParm_suspensionTransition;
}

- (instancetype)initWithTransitionType:(JPSuspensionTransitionType)qyParm_transitionType {
    if (self = [super init]) {
        _qyParm_transitionType = qyParm_transitionType;
    }
    return self;
}


- (NSTimeInterval)transitionDuration:(id <UIViewControllerContextTransitioning>)qyParm_transitionContext {
    switch (_qyParm_transitionType) {
        case JPBasicPopTransitionType:
        {
            return 0.0;
        }
        case JPSpreadSuspensionViewTransitionType:
        case JPShrinkSuspensionViewTransitionType:
        {
            return 0.0;
        }
    }
}




- (void)animateTransition:(id <UIViewControllerContextTransitioning>)qyParm_transitionContext {
    self.qyParm_isShrinkSuspension = NO;
    
    self.qyParm_transitionContext = qyParm_transitionContext;
    self.containerView = [qyParm_transitionContext containerView];
    
    self.qyParm_fromVC = (UIViewController<JPSuspensionEntranceProtocol> *)[qyParm_transitionContext viewControllerForKey:UITransitionContextFromViewControllerKey];
    self.qyParm_toVC = (UIViewController<JPSuspensionEntranceProtocol> *)[qyParm_transitionContext viewControllerForKey:UITransitionContextToViewControllerKey];
    
    self.qyParm_isHideFromVCNavBar = [self.qyParm_fromVC conformsToProtocol:@protocol(JPSuspensionEntranceProtocol)] ? [self.qyParm_fromVC jp_isHideNavigationBar] : JPSEInstance.qyParm_isHideNavBar;
    self.qyParm_isHideToVCNavBar = [self.qyParm_toVC conformsToProtocol:@protocol(JPSuspensionEntranceProtocol)] ? [self.qyParm_toVC jp_isHideNavigationBar] : JPSEInstance.qyParm_isHideNavBar;
    
    self.qyParm_fromViewOriginEnabled = self.qyParm_fromVC.view.userInteractionEnabled;
    self.qyParm_toViewOriginEnabled = self.qyParm_toVC.view.userInteractionEnabled;
    self.qyParm_fromVC.view.userInteractionEnabled = NO;
    self.qyParm_toVC.view.userInteractionEnabled = NO;
    
    UIViewController *qyParm_targetVC = _qyParm_transitionType == JPSpreadSuspensionViewTransitionType ? self.qyParm_toVC : self.qyParm_fromVC;
    if (qyParm_targetVC.hidesBottomBarWhenPushed) {
        UITabBarController *tabBarController = self.qyParm_toVC.tabBarController ? self.qyParm_toVC.tabBarController : self.qyParm_fromVC.tabBarController;
        UITabBar *tabBar = tabBarController.tabBar;
        if (tabBar && tabBar.superview) {
            self.tabBar = tabBar;
            self.qyParm_tabBarSuperView = tabBar.superview;
            self.qyParm_tabBarIndex = [tabBar.superview.subviews indexOfObject:tabBar];
        }
    }
    
    switch (_qyParm_transitionType) {
        case JPBasicPopTransitionType:
        {
            [self basicPopAnimation];
            break;
        }
        case JPSpreadSuspensionViewTransitionType:
        {
            [self spreadSuspensionViewAnimation];
            break;
        }
        case JPShrinkSuspensionViewTransitionType:
        {
            [self shrinkSuspensionViewAnimation];
            break;
        }
    }
}


- (void)basicPopAnimation {
    NSTimeInterval duration = [self transitionDuration:self.qyParm_transitionContext];
    
    CGRect toVCFrame = CGRectIsNull(self.qyParm_toVC.qyParm_jp_apearFrame) ? self.qyParm_toVC.view.frame : self.qyParm_toVC.qyParm_jp_apearFrame;
    toVCFrame.origin.x = -JPSEInstance.window.bounds.size.width * 0.3;
    self.qyParm_toVC.view.frame = toVCFrame;
    toVCFrame.origin.x = 0;
    
    QYCLA_JPSuspensionView *qyParm_suspensionView = [QYCLA_JPSuspensionView suspensionViewWithViewController:self.qyParm_fromVC];
    
    CGRect fromVCFrame = self.qyParm_fromVC.view.frame;
    fromVCFrame.origin.x = 0;
    qyParm_suspensionView.frame = fromVCFrame;
    fromVCFrame.origin.x = JPSEInstance.window.bounds.size.width;
    
    self.qyParm_fromVC.view.frame = qyParm_suspensionView.bounds;
    [qyParm_suspensionView addSubview:self.qyParm_fromVC.view];
    
    [self.containerView addSubview:self.qyParm_toVC.view];
    [self.containerView addSubview:self.tabBar];
    [self.containerView addSubview:qyParm_suspensionView];
    self.qyParm_suspensionView = qyParm_suspensionView;
    
    UINavigationController *qyParm_navCtr = self.qyParm_toVC.navigationController;
    UINavigationBar *qyParm_navBar = qyParm_navCtr.navigationBar;
    CGRect navBarFrame = qyParm_navBar.frame;
    [qyParm_navCtr setNavigationBarHidden:self.qyParm_isHideToVCNavBar animated:YES];
    if (qyParm_navBar && qyParm_navBar.superview) {
        self.qyParm_navBar = qyParm_navBar;
        self.qyParm_navBarSuperView = qyParm_navBar.superview;
        self.qyParm_navBarIndex = [qyParm_navBar.superview.subviews indexOfObject:qyParm_navBar];
        if (self.qyParm_isHideFromVCNavBar) {
            [qyParm_navBar.layer removeAllAnimations];
            navBarFrame.origin.x = self.qyParm_toVC.view.frame.origin.x;
            qyParm_navBar.frame = navBarFrame;
            navBarFrame.origin.x = 0;
            [self.containerView insertSubview:self.qyParm_navBar belowSubview:qyParm_suspensionView];
            qyParm_suspensionView.layer.zPosition = 1;
        }
    }
    
    CGRect tabBarFrame = CGRectZero;
    if (self.tabBar) {
        [self.tabBar.layer removeAllAnimations];
        tabBarFrame = self.tabBar.frame;
        tabBarFrame.origin.x = self.qyParm_toVC.view.frame.origin.x;
        self.tabBar.frame = tabBarFrame;
        tabBarFrame.origin.x = 0;
    }
    
    UIViewAnimationOptions options = self.qyParm_isInteraction ? UIViewAnimationOptionCurveLinear : UIViewAnimationOptionCurveEaseOut;
    [UIView animateWithDuration:duration delay:0 options:options animations:^{
        if (self.tabBar) self.tabBar.frame = tabBarFrame;
        if (self.qyParm_navBar) self.qyParm_navBar.frame = navBarFrame;
        self.qyParm_toVC.view.frame = toVCFrame;
        qyParm_suspensionView.frame = fromVCFrame;
    } completion:^(BOOL finished) {
        if (!self.qyParm_isShrinkSuspension) {
            [self transitionCompletion];
        }
    }];
}

- (void)spreadSuspensionViewAnimation {
    NSTimeInterval duration = [self transitionDuration:self.qyParm_transitionContext];
    
    if (self.qyParm_isHideToVCNavBar) self.qyParm_toVC.view.frame = JPSEInstance.window.bounds;
    
    self.qyParm_suspensionView.alpha = 0;
    
    UIView *qyParm_bgView = [[UIView alloc] initWithFrame:[UIApplication sharedApplication].keyWindow.bounds];
    qyParm_bgView.backgroundColor = [UIColor clearColor];
    qyParm_bgView.alpha = 0;
    
    [self.containerView addSubview:self.qyParm_fromVC.view];
    [self.containerView addSubview:self.tabBar];
    [self.containerView addSubview:qyParm_bgView];
    [self.containerView addSubview:self.qyParm_toVC.view];
    self.qyParm_bgView = qyParm_bgView;
    
    UINavigationController *qyParm_navCtr = self.qyParm_toVC.navigationController;
    UINavigationBar *qyParm_navBar = qyParm_navCtr.navigationBar;
    [qyParm_navCtr setNavigationBarHidden:self.qyParm_isHideToVCNavBar animated:YES];
    if (qyParm_navBar && qyParm_navBar.superview) {
        self.qyParm_navBar = qyParm_navBar;
        self.qyParm_navBarSuperView = qyParm_navBar.superview;
        self.qyParm_navBarIndex = [qyParm_navBar.superview.subviews indexOfObject:qyParm_navBar];
        if (self.qyParm_isHideToVCNavBar) [self.containerView insertSubview:self.qyParm_navBar belowSubview:qyParm_bgView];
    }
    
    CGRect tabBarFrame = CGRectZero;
    if (self.tabBar) {
        [self.tabBar.layer removeAllAnimations];
        tabBarFrame = self.tabBar.frame;
        tabBarFrame.origin.x = 0;
        self.tabBar.frame = tabBarFrame;
        if (!self.qyParm_isHideToVCNavBar) tabBarFrame.origin.x = JPSEInstance.window.bounds.size.width;
    }
    
    [JPSEInstance playSoundForSpread:YES delay:duration * 0.25];
    
    
    [UIView animateWithDuration:0 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        qyParm_bgView.alpha = 1;
        if (self.tabBar) self.tabBar.frame = tabBarFrame;
    } completion:^(BOOL finished) {
        [self transitionCompletion];
    }];
}

- (void)shrinkSuspensionViewAnimation {
    NSTimeInterval duration = [self transitionDuration:self.qyParm_transitionContext];
    
    UIView *qyParm_bgView = [[UIView alloc] initWithFrame:[UIApplication sharedApplication].keyWindow.bounds];
    qyParm_bgView.backgroundColor = [UIColor clearColor];
    
    [self.containerView addSubview:self.qyParm_toVC.view];
    [self.containerView addSubview:self.tabBar];
    [self.containerView addSubview:qyParm_bgView];
    self.qyParm_bgView = qyParm_bgView;
    
    UINavigationController *qyParm_navCtr = self.qyParm_toVC.navigationController;
    UINavigationBar *qyParm_navBar = qyParm_navCtr.navigationBar;
    [qyParm_navCtr setNavigationBarHidden:self.qyParm_isHideToVCNavBar animated:YES];
    if (qyParm_navBar && qyParm_navBar.superview) {
        self.qyParm_navBar = qyParm_navBar;
        self.qyParm_navBarSuperView = qyParm_navBar.superview;
        self.qyParm_navBarIndex = [qyParm_navBar.superview.subviews indexOfObject:qyParm_navBar];
        if (self.qyParm_isHideFromVCNavBar) [self.containerView insertSubview:self.qyParm_navBar belowSubview:qyParm_bgView];
    }
    
    if (self.tabBar) {
        [self.tabBar.layer removeAllAnimations];
        CGRect tabBarFrame = self.tabBar.frame;
        tabBarFrame.origin.x = 0;
        self.tabBar.frame = tabBarFrame;
    }
    
    self.qyParm_isCurrSuspensionView = JPSEInstance.qyParm_suspensionView == self.qyParm_suspensionView;
    if (self.qyParm_isCurrSuspensionView) {
        
        
        [self.containerView addSubview:self.qyParm_fromVC.view];
        
        [JPSEInstance playSoundForSpread:NO delay:duration * 0.5];
        
    } else {
        [self.containerView addSubview:self.qyParm_suspensionView];
        [self.qyParm_suspensionView shrinkSuspensionViewAnimationWithComplete:nil];
    }
    
    [UIView animateWithDuration:0 delay:0 options:UIViewAnimationOptionCurveLinear animations:^{
        qyParm_bgView.alpha = 0;
    } completion:^(BOOL finished) {
        [self transitionCompletion];
    }];
}


- (void)transitionCompletion {
    if (self.qyParm_isTransitionCompletion) return;
    self.qyParm_isTransitionCompletion = YES;
    
    [self.qyParm_tabBarSuperView insertSubview:self.tabBar atIndex:self.qyParm_tabBarIndex];
    [self.qyParm_navBarSuperView insertSubview:self.qyParm_navBar atIndex:self.qyParm_navBarIndex];
    
    self.qyParm_fromVC.view.userInteractionEnabled = self.qyParm_fromViewOriginEnabled;
    self.qyParm_toVC.view.userInteractionEnabled = self.qyParm_toViewOriginEnabled;
    
    switch (self.qyParm_transitionType) {
        case JPBasicPopTransitionType:
        {
            [self basicPopTransitionCompletion];
            break;
        }
        case JPSpreadSuspensionViewTransitionType:
        {
            [self spreadSuspensionViewTransitionCompletion];
            break;
        }
        case JPShrinkSuspensionViewTransitionType:
        {
            [self shrinkSuspensionViewTransitionCompletion];
            break;
        }
    }
}

- (void)basicPopTransitionCompletion {
    if ([self.qyParm_transitionContext transitionWasCancelled]) {
        if (self.qyParm_isHideFromVCNavBar) {
            [self.qyParm_toVC.navigationController setNavigationBarHidden:self.qyParm_isHideFromVCNavBar animated:YES];
        } else {
            [self.qyParm_navBar.layer removeAllAnimations];
            self.qyParm_navBar.alpha = 1;
        }
        [self.containerView addSubview:self.qyParm_fromVC.view];
        [self.qyParm_suspensionView removeFromSuperview];
        [self.qyParm_transitionContext completeTransition:NO];
    } else {
        if (!self.qyParm_suspensionView.qyParm_isSuspensionState) [self.qyParm_suspensionView removeFromSuperview];
        [self.qyParm_transitionContext completeTransition:YES];
    }
}

- (void)spreadSuspensionViewTransitionCompletion {
    [self.qyParm_bgView removeFromSuperview];
    [self.containerView addSubview:self.qyParm_toVC.view];
    self.qyParm_toVC.view.layer.mask = nil;
    [self.qyParm_transitionContext completeTransition:YES];
}

- (void)shrinkSuspensionViewTransitionCompletion {
    if (self.qyParm_isCurrSuspensionView) [JPSEInstance insertTransitionView:self.qyParm_fromVC.view];
    [UIView animateWithDuration:0 animations:^{
        self.qyParm_suspensionView.alpha = 1;
        if (self.qyParm_isCurrSuspensionView) self.qyParm_fromVC.view.alpha = 0;
    } completion:^(BOOL finished) {
        [self.qyParm_bgView removeFromSuperview];
        [self.qyParm_fromVC.view removeFromSuperview];
        self.qyParm_fromVC.view.alpha = 1;
        self.qyParm_fromVC.view.layer.mask = nil;
        [self.qyParm_transitionContext completeTransition:YES];
    }];
}

@end

