
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_JPPopInteraction.h"
#import "QYCLA_JPSuspensionTransition.h"
#import <AudioToolbox/AudioToolbox.h>
#import "QYCLA_VoiceRoomTool.h"

@interface QYCLA_JPSuspensionEntrance () <UINavigationControllerDelegate, UIGestureRecognizerDelegate>

@property (nonatomic, strong) QYCLA_JPPopInteraction *qyParm_popInteraction;

@property (nonatomic, strong) QYCLA_JPSuspensionTransition *qyParm_suspensionTransition;

@property (nonatomic, strong) QYCLA_JPSuspensionView *qyParm_popNewSuspensionView;

@property (nonatomic, assign) BOOL qyParm_isFromSpreadSuspensionView;

@end

@implementation QYCLA_JPSuspensionEntrance
{
    CGFloat _suspensionScreenEdgeBottomInset;
}


static QYCLA_JPSuspensionEntrance *_sharedInstance;


+ (instancetype)sharedInstance {
    if(_sharedInstance == nil) {
        _sharedInstance = [[self alloc] init];
    }
    return _sharedInstance;
}

+ (instancetype)allocWithZone:(struct _NSZone *)zone {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedInstance = [super allocWithZone:zone];
    });
    return _sharedInstance;
}

- (instancetype)init {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedInstance = [super init];
        [_sharedInstance setup];
    });
    return _sharedInstance;
}


- (void)setup {
    _window = [UIApplication sharedApplication].keyWindow;
    [self setupBase];
    [self setupPopInteraction];
    [self setupNotificationCenter];
}

- (void)setupBase {
    CGFloat screenW = [UIScreen mainScreen].bounds.size.width;
    CGFloat screenH = [UIScreen mainScreen].bounds.size.height;
    CGFloat scale = screenW / 375.0;
    BOOL isIphoneX = MAX(screenW, screenH) > 736.0;
    
    
    _qyParm_suspensionViewW = kScaleWidth(125);
    _qyParm_suspensionViewH = kScaleWidth(37);
    
    _qyParm_suspensionLogoMargin = kScaleWidth(3) * scale;
    _qyParm_suspensionScreenEdgeInsets = UIEdgeInsetsMake([UIApplication sharedApplication].statusBarFrame.size.height, 15.0, isIphoneX ? 34.0 : 0, 15.0);
    _suspensionScreenEdgeBottomInset = _qyParm_suspensionScreenEdgeInsets.bottom;
    
    CGFloat x;
    CGFloat y;
    if (screenW < screenH) {
        x = MIN(screenW, screenH);
        y = MAX(screenW, screenH);
    } else {
        x = MAX(screenW, screenH);
        y = MIN(screenW, screenH);
    }
    x = 15;
    y = screenH - kTabbarHeight - 20 - _qyParm_suspensionViewH;
    _qyParm_suspensionFrame = CGRectMake(x, y, self.qyParm_suspensionViewW, self.qyParm_suspensionViewH);
    
    CGFloat imageScale = [UIScreen mainScreen].scale;
    if (imageScale < 2) imageScale = 2;
    if (imageScale > 3) imageScale = 3;
    NSString *imageScaleStr = [NSString stringWithFormat:kHMD("%.0lf"), imageScale];

    
    NSBundle *bundle = [NSBundle bundleForClass:self.class];
    NSString *bundleName = [NSString stringWithFormat:@"%@.bundle", bundle.infoDictionary[@"CFBundleName"]];
    NSString *type = kHMD("png");

    
    self.qyParm_suspensiconIconPath = [bundle pathForResource:[NSString stringWithFormat:@"circle_little@%@x", imageScaleStr] ofType:type inDirectory:bundleName];
    self.qyParm_confimSuspensionIconPath = [bundle pathForResource:[NSString stringWithFormat:@"circle_big@%@x", imageScaleStr] ofType:type inDirectory:bundleName];
    self.qyParm_removeSuspensionIconPath = [bundle pathForResource:[NSString stringWithFormat:@"circle_delete@%@x", imageScaleStr] ofType:type inDirectory:bundleName];
}

- (void)setupPopInteraction {
    self.qyParm_popInteraction = [[QYCLA_JPPopInteraction alloc] init];
    self.qyParm_popInteraction.qyParm_edgeLeftPanGR.delegate = self;
    
    __weak typeof(self) weakSelf = self;
    
    self.qyParm_popInteraction.qyParm_panBegan = ^(UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR) {
        if (!weakSelf) return;
        __strong typeof(weakSelf) strongSelf = weakSelf;
        [strongSelf.qyParm_navCtr popViewControllerAnimated:YES];
        if (!strongSelf.qyParm_isFromSpreadSuspensionView) {
            strongSelf.qyParm_decideView.qyParm_isDecideDelete = NO;
        }
    };
    
    self.qyParm_popInteraction.qyParm_panChanged = ^(CGFloat persent, UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR) {
        if (!weakSelf) return;
        __strong typeof(weakSelf) strongSelf = weakSelf;
        CGFloat kPersent = persent * 2.0;
        if (kPersent > 1) kPersent = 1;
        if (strongSelf.qyParm_isFromSpreadSuspensionView) {
            strongSelf.qyParm_suspensionView.alpha = kPersent;
        } else {
            if (strongSelf.qyParm_popInteraction.qyParm_interaction) {
                CGPoint point = [qyParm_edgeLeftPanGR locationInView:strongSelf.window];
                strongSelf.qyParm_decideView.showPersent = kPersent;
                strongSelf.qyParm_decideView.qyParm_touchPoint = point;
            }
        }
    };
    
    self.qyParm_popInteraction.qyParm_panWillEnded = ^(BOOL isToFinish, UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR) {
        if (!weakSelf) return;
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (strongSelf.qyParm_isFromSpreadSuspensionView) {
            if (isToFinish) {
                strongSelf.qyParm_suspensionTransition.qyParm_isShrinkSuspension = YES;
                [strongSelf.qyParm_suspensionTransition.qyParm_suspensionView shrinkSuspensionViewAnimationWithComplete:^{
                    [strongSelf.qyParm_suspensionTransition transitionCompletion];
                }];
            }
        } else {
            if (strongSelf.qyParm_decideView.qyParm_isTouch) {
                strongSelf.qyParm_suspensionTransition.qyParm_isShrinkSuspension = YES;
                [strongSelf.qyParm_suspensionTransition.qyParm_suspensionView shrinkSuspensionViewAnimationWithComplete:^{
                    [strongSelf.qyParm_suspensionTransition transitionCompletion];
                }];
            }
            [strongSelf.qyParm_decideView hideWithSuspensionView:nil];
        }
    };
    
    self.qyParm_popInteraction.qyParm_panEnded = ^(BOOL isFinish, UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR) {
        if (!weakSelf) return;
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf.qyParm_suspensionTransition.qyParm_isShrinkSuspension) {
            [strongSelf.qyParm_suspensionTransition transitionCompletion];
        }
        if (strongSelf.qyParm_isFromSpreadSuspensionView) {
            strongSelf.qyParm_suspensionView.alpha = isFinish ? 1 : 0;
            strongSelf.qyParm_isFromSpreadSuspensionView = NO;
        } else {
            [strongSelf.qyParm_decideView hideWithSuspensionView:nil];
        }
    };
}

- (void)setupNotificationCenter {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(didChangeStatusBarOrientation) name:UIApplicationDidChangeStatusBarOrientationNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
}




- (void)setWindow:(UIWindow *)window {
    _window = window;
    [window addSubview:_qyParm_decideView];
    [window addSubview:_qyParm_suspensionView];
}

- (void)setQyParm_navCtr:(UINavigationController *)qyParm_navCtr {
    if (_qyParm_navCtr && _qyParm_navCtr == qyParm_navCtr) return;
    if (_qyParm_navCtr) {
        _qyParm_navCtr.delegate = nil;
        _qyParm_navCtr.interactivePopGestureRecognizer.delegate = self;
    }
    _qyParm_navCtr = qyParm_navCtr;
    
    qyParm_navCtr.delegate = self;
    qyParm_navCtr.interactivePopGestureRecognizer.delegate = self;
}

- (void)setQyParm_isHideNavBar:(BOOL)qyParm_isHideNavBar {
    _qyParm_isHideNavBar = qyParm_isHideNavBar;
    if (self.qyParm_navCtr.viewControllers.count == 1 || ![self.qyParm_navCtr.viewControllers.lastObject conformsToProtocol:@protocol(JPSuspensionEntranceProtocol)]) {
        [self.qyParm_navCtr setNavigationBarHidden:qyParm_isHideNavBar animated:NO];
    }
}

- (void)setQyParm_suspensionView:(QYCLA_JPSuspensionView *)qyParm_suspensionView {
    if (self.qyParm_popNewSuspensionView) {
        if (self.qyParm_popNewSuspensionView != qyParm_suspensionView) {
            [self.qyParm_popNewSuspensionView removeFromSuperview];
        }
        self.qyParm_popNewSuspensionView = nil;
    }
    
    _qyParm_suspensionView.qyParm_tapGR.delegate = nil;
    _qyParm_suspensionView.qyParm_panGR.delegate = nil;
    _qyParm_suspensionView.qyParm_panBegan = nil;
    _qyParm_suspensionView.qyParm_panChanged = nil;
    _qyParm_suspensionView.qyParm_panEnded = nil;
    _qyParm_suspensionView.qyParm_suspensionFrameDidChanged = nil;
    [_qyParm_suspensionView removeFromSuperview];
    
    _qyParm_suspensionView = qyParm_suspensionView;
    
    NSString *cacheMsg = nil;
    if (qyParm_suspensionView) {
        if (qyParm_suspensionView.superview && qyParm_suspensionView.superview != self.window) qyParm_suspensionView.frame = [qyParm_suspensionView.superview convertRect:qyParm_suspensionView.frame toView:self.window];
        [self.window addSubview:qyParm_suspensionView];
        
        qyParm_suspensionView.qyParm_tapGR.delegate = self;
        qyParm_suspensionView.qyParm_panGR.delegate = self;
        
        __weak typeof(self) weakSelf = self;
        
        qyParm_suspensionView.qyParm_panBegan = ^(UIPanGestureRecognizer *qyParm_panGR) {
            if (!weakSelf) return;
            __strong typeof(weakSelf) strongSelf = weakSelf;
            strongSelf.qyParm_decideView.qyParm_isDecideDelete = YES;
            [strongSelf.qyParm_decideView show];
        };
        
        qyParm_suspensionView.qyParm_panChanged = ^(UIPanGestureRecognizer *qyParm_panGR) {
            if (!weakSelf) return;
            __strong typeof(weakSelf) strongSelf = weakSelf;
            CGPoint point = [qyParm_panGR locationInView:strongSelf.window];
            strongSelf.qyParm_decideView.qyParm_touchPoint = point;
        };
        
        qyParm_suspensionView.qyParm_panEnded = ^BOOL(QYCLA_JPSuspensionView *targetSuspensionView, UIPanGestureRecognizer *qyParm_panGR) {
            if (!weakSelf) return NO;
            __strong typeof(weakSelf) strongSelf = weakSelf;
            [strongSelf.qyParm_decideView hideWithSuspensionView:(strongSelf.qyParm_decideView.qyParm_isTouch ? targetSuspensionView : nil)];
            return strongSelf.qyParm_decideView.qyParm_isTouch;
        };
        
        qyParm_suspensionView.qyParm_suspensionFrameDidChanged = ^(CGRect qyParm_suspensionFrame) {
            if (!weakSelf) return;
            __strong typeof(weakSelf) strongSelf = weakSelf;
            strongSelf.qyParm_suspensionFrame = qyParm_suspensionFrame;
        };
        
        if ([qyParm_suspensionView.qyParm_targetVC respondsToSelector:@selector(jp_suspensionCacheMsg)]) {
            cacheMsg = [qyParm_suspensionView.qyParm_targetVC jp_suspensionCacheMsg];
        }
    }
    
    !self.qyParm_cacheMsgBlock ? : self.qyParm_cacheMsgBlock(cacheMsg);
}

- (void)setQyParm_suspensionFrame:(CGRect)qyParm_suspensionFrame {
    _qyParm_suspensionFrame = qyParm_suspensionFrame;
    !self.qyParm_cacheSuspensionFrameBlock ? : self.qyParm_cacheSuspensionFrameBlock(qyParm_suspensionFrame);
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


- (void)didChangeStatusBarOrientation {
    [self fixSuspensionFrame];
    [self.qyParm_suspensionView updateSuspensionFrame:self.qyParm_suspensionFrame animated:YES];
}

- (void)keyboardWillChangeFrame:(NSNotification *)notification {
    if (!self.qyParm_suspensionView) return;
    NSDictionary *userInfo = notification.userInfo;
    CGFloat qyParm_keyboardY = [userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue].origin.y;
    CGFloat alpha = qyParm_keyboardY < CGRectGetMaxY(self.qyParm_suspensionFrame) ? 0 : 1;
    NSTimeInterval duration = [userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];
    [UIView animateWithDuration:duration animations:^{
        self.qyParm_suspensionView.alpha = alpha;
    }];
}


- (void)fixSuspensionFrame {
    CGFloat x = self.qyParm_suspensionFrame.origin.x;
    CGFloat y = self.qyParm_suspensionFrame.origin.y;
    CGFloat w = self.qyParm_suspensionViewW;
    CGFloat h = self.qyParm_suspensionViewH;
    if (x < self.qyParm_suspensionScreenEdgeInsets.left) x = self.qyParm_suspensionScreenEdgeInsets.left;
    if (CGRectGetMaxX(self.qyParm_suspensionFrame) > self.window.bounds.size.width - self.qyParm_suspensionScreenEdgeInsets.right) x = self.window.bounds.size.width - self.qyParm_suspensionScreenEdgeInsets.right - w;
    if (y < self.qyParm_suspensionScreenEdgeInsets.top) y = self.qyParm_suspensionScreenEdgeInsets.top;
    if (CGRectGetMaxY(self.qyParm_suspensionFrame) > (self.window.bounds.size.height - self.qyParm_suspensionScreenEdgeInsets.bottom)) y = self.window.bounds.size.height - self.qyParm_suspensionScreenEdgeInsets.bottom - h;
    self.qyParm_suspensionFrame = CGRectMake(x, y, w, h);
}


- (void)setupSuspensionViewWithTargetVC:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC suspensionXY:(CGPoint)suspensionXY {
    _qyParm_suspensionFrame = CGRectMake(suspensionXY.x, suspensionXY.y, _qyParm_suspensionViewW, _qyParm_suspensionViewH);
    [self fixSuspensionFrame];
    QYCLA_JPSuspensionView *qyParm_suspensionView = [QYCLA_JPSuspensionView suspensionViewWithViewController:qyParm_targetVC qyParm_isSuspensionState:YES];
    self.qyParm_suspensionView = qyParm_suspensionView;
}

- (void)insertTransitionView:(UIView *)transitionView {
    if (_qyParm_suspensionView && transitionView == _qyParm_suspensionView) {
        [self.window addSubview:transitionView];
    } else {
        if (_qyParm_decideView) {
            [self.window insertSubview:transitionView belowSubview:_qyParm_decideView];
        } else if (_qyParm_suspensionView) {
            [self.window insertSubview:transitionView belowSubview:_qyParm_suspensionView];
        } else {
            [self.window addSubview:transitionView];
        }
    }
}

- (void)playSoundForSpread:(BOOL)isSpread delay:(NSTimeInterval)delay {
    if (!self.qyParm_canPlaySound) return;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delay * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (isSpread) {
            if (self.qyParm_playSpreadSoundBlock) {
                self.qyParm_playSpreadSoundBlock();
            } else {
                AudioServicesPlaySystemSound(1397);
            }
        } else {
            if (self.qyParm_playShrinkSoundBlock) {
                self.qyParm_playShrinkSoundBlock();
            } else {
                AudioServicesPlaySystemSound(1396);
            }
        }
    });
}

- (void)pushViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC {
    if (!qyParm_targetVC) return;
    !self.qyParm_willSpreadSuspensionViewControllerBlock ? : self.qyParm_willSpreadSuspensionViewControllerBlock(qyParm_targetVC);
    [self.qyParm_navCtr pushViewController:qyParm_targetVC animated:YES];
}

- (void)popViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC {
    if (!qyParm_targetVC) return;
    self.qyParm_popNewSuspensionView = [QYCLA_JPSuspensionView suspensionViewWithViewController:qyParm_targetVC];
    [self.qyParm_navCtr popViewControllerAnimated:YES];
}

- (void)suspensionPushViewController:(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_targetVC toViewController:(UIViewController *)qyParm_toVC {
    if (!qyParm_targetVC) return;
    self.qyParm_popNewSuspensionView = [QYCLA_JPSuspensionView suspensionViewWithViewController:qyParm_targetVC];
   [self.qyParm_navCtr pushViewController:qyParm_toVC animated:YES];
    
}






- (id<UIViewControllerAnimatedTransitioning>)navigationController:(UINavigationController *)navigationController animationControllerForOperation:(UINavigationControllerOperation)operation fromViewController:(UIViewController *)qyParm_fromVC toViewController:(UIViewController *)qyParm_toVC {
    BOOL isPush = operation == UINavigationControllerOperationPush;
    self.qyParm_suspensionTransition = nil;
    BOOL isToVCConformsToProtocol = [qyParm_toVC conformsToProtocol:@protocol(JPSuspensionEntranceProtocol)];
    if (isPush) {
        qyParm_fromVC.qyParm_jp_apearFrame = qyParm_fromVC.view.frame;

        if (![qyParm_fromVC conformsToProtocol:@protocol(JPSuspensionEntranceProtocol)])  {
            if (!isToVCConformsToProtocol) return nil;
            if (self.qyParm_suspensionView && self.qyParm_suspensionView.qyParm_targetVC == qyParm_toVC) {
                self.qyParm_suspensionTransition = [QYCLA_JPSuspensionTransition spreadTransitionWithSuspensionView:self.qyParm_suspensionView];
            }
        } else {
            if (!self.qyParm_popInteraction.qyParm_interaction) {
                if (self.qyParm_popNewSuspensionView) {
                    self.qyParm_suspensionTransition = [QYCLA_JPSuspensionTransition shrinkTransitionWithSuspensionView:self.qyParm_popNewSuspensionView];
                } else if (self.qyParm_suspensionView && self.qyParm_suspensionView.qyParm_targetVC == qyParm_fromVC) {
                    self.qyParm_suspensionTransition = [QYCLA_JPSuspensionTransition shrinkTransitionWithSuspensionView:self.qyParm_suspensionView];
                }
            } else {
                self.qyParm_isFromSpreadSuspensionView = qyParm_fromVC == self.qyParm_suspensionView.qyParm_targetVC;
                self.qyParm_suspensionTransition = [QYCLA_JPSuspensionTransition basicPopTransitionWithIsInteraction:self.qyParm_popInteraction.qyParm_interaction];
            }
        }
        
        
    } else {
        if (![qyParm_fromVC conformsToProtocol:@protocol(JPSuspensionEntranceProtocol)]) {
            
            if (!isToVCConformsToProtocol) return nil;
            if (self.qyParm_suspensionView && self.qyParm_suspensionView.qyParm_targetVC == qyParm_toVC) {
                self.qyParm_suspensionTransition = [QYCLA_JPSuspensionTransition spreadTransitionWithSuspensionView:self.qyParm_suspensionView];
            }
            
        } else {
            if (!self.qyParm_popInteraction.qyParm_interaction) {
                if (self.qyParm_popNewSuspensionView) {
                    self.qyParm_suspensionTransition = [QYCLA_JPSuspensionTransition shrinkTransitionWithSuspensionView:self.qyParm_popNewSuspensionView];
                } else if (self.qyParm_suspensionView && self.qyParm_suspensionView.qyParm_targetVC == qyParm_fromVC) {
                    self.qyParm_suspensionTransition = [QYCLA_JPSuspensionTransition shrinkTransitionWithSuspensionView:self.qyParm_suspensionView];
                }
            } else {
                self.qyParm_isFromSpreadSuspensionView = qyParm_fromVC == self.qyParm_suspensionView.qyParm_targetVC;
                self.qyParm_suspensionTransition = [QYCLA_JPSuspensionTransition basicPopTransitionWithIsInteraction:self.qyParm_popInteraction.qyParm_interaction];
            }
        };
        
    }
    if (!self.qyParm_suspensionTransition) {
        BOOL qyParm_isHideNavBar = isToVCConformsToProtocol ? [(UIViewController<JPSuspensionEntranceProtocol> *)qyParm_toVC jp_isHideNavigationBar] : JPSEInstance.qyParm_isHideNavBar;
        [navigationController setNavigationBarHidden:qyParm_isHideNavBar animated:YES];
    }
    return self.qyParm_suspensionTransition;
}




- (id<UIViewControllerInteractiveTransitioning>)navigationController:(UINavigationController *)navigationController interactionControllerForAnimationController:(id<UIViewControllerAnimatedTransitioning>)animationController {
    if ([animationController isKindOfClass:QYCLA_JPSuspensionTransition.class] &&
        self.qyParm_popInteraction.qyParm_interaction) return self.qyParm_popInteraction;
    return nil;
}



- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    if (gestureRecognizer == self.qyParm_navCtr.interactivePopGestureRecognizer ||
        gestureRecognizer == self.qyParm_popInteraction.qyParm_edgeLeftPanGR) {
        if (self.qyParm_navCtr.viewControllers.count <= 1) {
            return NO;
        }
        BOOL conformsToProtocol = [self.qyParm_navCtr.viewControllers.lastObject conformsToProtocol:@protocol(JPSuspensionEntranceProtocol)];
        if (gestureRecognizer == self.qyParm_navCtr.interactivePopGestureRecognizer && conformsToProtocol) {
            return NO;
        }
        if (gestureRecognizer == self.qyParm_popInteraction.qyParm_edgeLeftPanGR) {
            if (!conformsToProtocol || (self.qyParm_suspensionView.qyParm_panGR.state == UIGestureRecognizerStateBegan || self.qyParm_suspensionView.qyParm_panGR.state == UIGestureRecognizerStateChanged) ) {
                return NO;
            }
        }
    }
    if (gestureRecognizer == self.qyParm_suspensionView.qyParm_panGR) {
        if (self.qyParm_popInteraction.qyParm_edgeLeftPanGR.state == UIGestureRecognizerStateBegan || self.qyParm_popInteraction.qyParm_edgeLeftPanGR.state == UIGestureRecognizerStateChanged) {
            return NO;
        }
    }
    return YES;
}

@end

