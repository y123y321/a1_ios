// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFPlayerGestureControl.h"

@interface QYCLA_ZFPlayerGestureControl ()<UIGestureRecognizerDelegate>

@property (nonatomic, strong) UITapGestureRecognizer *qyParm_singleTap;
@property (nonatomic, strong) UITapGestureRecognizer *qyParm_doubleTap;
@property (nonatomic, strong) UIPanGestureRecognizer *qyParm_panGR;
@property (nonatomic, strong) UIPinchGestureRecognizer *qyParm_pinchGR;
@property (nonatomic) ZFPanDirection qyParm_panDirection;
@property (nonatomic) ZFPanLocation qyParm_panLocation;
@property (nonatomic) ZFPanMovingDirection qyParm_panMovingDirection;
@property (nonatomic, weak) UIView *qyParm_targetView;

@end

@implementation QYCLA_ZFPlayerGestureControl

- (void)addGestureToView:(UIView *)view {
    self.qyParm_targetView = view;
    self.qyParm_targetView.multipleTouchEnabled = YES;
    [self.qyParm_singleTap requireGestureRecognizerToFail:self.qyParm_doubleTap];
    [self.qyParm_singleTap  requireGestureRecognizerToFail:self.qyParm_panGR];
    [self.qyParm_targetView addGestureRecognizer:self.qyParm_singleTap];
    [self.qyParm_targetView addGestureRecognizer:self.qyParm_doubleTap];
    [self.qyParm_targetView addGestureRecognizer:self.qyParm_panGR];
    [self.qyParm_targetView addGestureRecognizer:self.qyParm_pinchGR];
}

- (void)removeGestureToView:(UIView *)view {
    [view removeGestureRecognizer:self.qyParm_singleTap];
    [view removeGestureRecognizer:self.qyParm_doubleTap];
    [view removeGestureRecognizer:self.qyParm_panGR];
    [view removeGestureRecognizer:self.qyParm_pinchGR];
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    if (gestureRecognizer == self.qyParm_panGR) {
        CGPoint translation = [(UIPanGestureRecognizer *)gestureRecognizer translationInView:self.qyParm_targetView];
        CGFloat x = fabs(translation.x);
        CGFloat y = fabs(translation.y);
        if (x < y && self.qyParm_disablePanMovingDirection & ZFPlayerDisablePanMovingDirectionVertical) { 
            return NO;
        } else if (x > y && self.qyParm_disablePanMovingDirection & ZFPlayerDisablePanMovingDirectionHorizontal) { 
            return NO;
        }
    }
    return YES;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    ZFPlayerGestureType type = ZFPlayerGestureTypeUnknown;
    if (gestureRecognizer == self.qyParm_singleTap) type = ZFPlayerGestureTypeSingleTap;
    else if (gestureRecognizer == self.qyParm_doubleTap) type = ZFPlayerGestureTypeDoubleTap;
    else if (gestureRecognizer == self.qyParm_panGR) type = ZFPlayerGestureTypePan;
    else if (gestureRecognizer == self.qyParm_pinchGR) type = ZFPlayerGestureTypePinch;
    CGPoint locationPoint = [touch locationInView:touch.view];
    if (locationPoint.x > _qyParm_targetView.bounds.size.width / 2) {
        self.qyParm_panLocation = ZFPanLocationRight;
    } else {
        self.qyParm_panLocation = ZFPanLocationLeft;
    }
    
    switch (type) {
        case ZFPlayerGestureTypeUnknown: break;
        case ZFPlayerGestureTypePan: {
            if (self.qyParm_disableTypes & ZFPlayerDisableGestureTypesPan) {
                return NO;
            }
        }
            break;
        case ZFPlayerGestureTypePinch: {
            if (self.qyParm_disableTypes & ZFPlayerDisableGestureTypesPinch) {
                return NO;
            }
        }
            break;
        case ZFPlayerGestureTypeDoubleTap: {
            if (self.qyParm_disableTypes & ZFPlayerDisableGestureTypesDoubleTap) {
                return NO;
            }
        }
            break;
        case ZFPlayerGestureTypeSingleTap: {
            if (self.qyParm_disableTypes & ZFPlayerDisableGestureTypesSingleTap) {
                return NO;
            }
        }
            break;
    }
    
    if (self.qyParm_triggerCondition) return self.qyParm_triggerCondition(self, type, gestureRecognizer, touch);
    return YES;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer {
    if (otherGestureRecognizer != self.qyParm_singleTap &&
        otherGestureRecognizer != self.qyParm_doubleTap &&
        otherGestureRecognizer != self.qyParm_panGR &&
        otherGestureRecognizer != self.qyParm_pinchGR) return NO;
    
    if (gestureRecognizer == self.qyParm_panGR) {
        CGPoint translation = [(UIPanGestureRecognizer *)gestureRecognizer translationInView:self.qyParm_targetView];
        CGFloat x = fabs(translation.x);
        CGFloat y = fabs(translation.y);
        if (x < y && self.qyParm_disablePanMovingDirection & ZFPlayerDisablePanMovingDirectionVertical) {
            return YES;
        } else if (x > y && self.qyParm_disablePanMovingDirection & ZFPlayerDisablePanMovingDirectionHorizontal) {
            return YES;
        }
    }
    if (gestureRecognizer.numberOfTouches >= 2) {
        return NO;
    }
    return YES;
}

- (UITapGestureRecognizer *)qyParm_singleTap {
    if (!_qyParm_singleTap){
        _qyParm_singleTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleSingleTap:)];
        _qyParm_singleTap.delegate = self;
        _qyParm_singleTap.delaysTouchesBegan = YES;
        _qyParm_singleTap.delaysTouchesEnded = YES;
        _qyParm_singleTap.numberOfTouchesRequired = 1;  
        _qyParm_singleTap.numberOfTapsRequired = 1;
    }
    return _qyParm_singleTap;
}

- (UITapGestureRecognizer *)qyParm_doubleTap {
    if (!_qyParm_doubleTap) {
        _qyParm_doubleTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleDoubleTap:)];
        _qyParm_doubleTap.delegate = self;
        _qyParm_doubleTap.delaysTouchesBegan = YES;
        _qyParm_singleTap.delaysTouchesEnded = YES;
        _qyParm_doubleTap.numberOfTouchesRequired = 1; 
        _qyParm_doubleTap.numberOfTapsRequired = 2;
    }
    return _qyParm_doubleTap;
}

- (UIPanGestureRecognizer *)qyParm_panGR {
    if (!_qyParm_panGR) {
        _qyParm_panGR = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)];
        _qyParm_panGR.delegate = self;
        _qyParm_panGR.delaysTouchesBegan = YES;
        _qyParm_panGR.delaysTouchesEnded = YES;
        _qyParm_panGR.maximumNumberOfTouches = 1;
        _qyParm_panGR.cancelsTouchesInView = YES;
    }
    return _qyParm_panGR;
}

- (UIPinchGestureRecognizer *)qyParm_pinchGR {
    if (!_qyParm_pinchGR) {
        _qyParm_pinchGR = [[UIPinchGestureRecognizer alloc] initWithTarget:self action:@selector(handlePinch:)];
        _qyParm_pinchGR.delegate = self;
        _qyParm_pinchGR.delaysTouchesBegan = YES;
    }
    return _qyParm_pinchGR;
}

- (void)handleSingleTap:(UITapGestureRecognizer *)tap {
    if (self.qyParm_singleTapped) self.qyParm_singleTapped(self);
}

- (void)handleDoubleTap:(UITapGestureRecognizer *)tap {
    if (self.qyParm_doubleTapped) self.qyParm_doubleTapped(self);
}

- (void)handlePan:(UIPanGestureRecognizer *)pan {
    CGPoint translate = [pan translationInView:pan.view];
    CGPoint velocity = [pan velocityInView:pan.view];
    switch (pan.state) {
        case UIGestureRecognizerStateBegan: {
            self.qyParm_panMovingDirection = ZFPanMovingDirectionUnkown;
            CGFloat x = fabs(velocity.x);
            CGFloat y = fabs(velocity.y);
            if (x > y) {
                self.qyParm_panDirection = ZFPanDirectionH;
            } else if (x < y) {
                self.qyParm_panDirection = ZFPanDirectionV;
            } else {
                self.qyParm_panDirection = ZFPanDirectionUnknown;
            }
            
            if (self.qyParm_beganPan) self.qyParm_beganPan(self, self.qyParm_panDirection, self.qyParm_panLocation);
        }
            break;
        case UIGestureRecognizerStateChanged: {
            switch (_qyParm_panDirection) {
                case ZFPanDirectionH: {
                    if (translate.x > 0) {
                        self.qyParm_panMovingDirection = ZFPanMovingDirectionRight;
                    } else if (translate.y < 0) {
                        self.qyParm_panMovingDirection = ZFPanMovingDirectionLeft;
                    }
                }
                    break;
                case ZFPanDirectionV: {
                    if (translate.y > 0) {
                        self.qyParm_panMovingDirection = ZFPanMovingDirectionBottom;
                    } else {
                        self.qyParm_panMovingDirection = ZFPanMovingDirectionTop;
                    }
                }
                    break;
                case ZFPanDirectionUnknown:
                    break;
            }
            if (self.qyParm_changedPan) self.qyParm_changedPan(self, self.qyParm_panDirection, self.qyParm_panLocation, velocity);
        }
            break;
        case UIGestureRecognizerStateFailed:
        case UIGestureRecognizerStateCancelled:
        case UIGestureRecognizerStateEnded: {
            if (self.qyParm_endedPan) self.qyParm_endedPan(self, self.qyParm_panDirection, self.qyParm_panLocation);
        }
            break;
        default:
            break;
    }
    [pan setTranslation:CGPointZero inView:pan.view];
}

- (void)handlePinch:(UIPinchGestureRecognizer *)pinch {
    switch (pinch.state) {
        case UIGestureRecognizerStateEnded: {
            if (self.qyParm_pinched) self.qyParm_pinched(self, pinch.scale);
        }
            break;
        default:
            break;
    }
}

@end
