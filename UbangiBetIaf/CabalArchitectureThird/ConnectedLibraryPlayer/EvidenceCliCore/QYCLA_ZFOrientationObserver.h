// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, ZFFullScreenMode) {
    ZFFullScreenModeAutomatic,  
    ZFFullScreenModeLandscape,  
    ZFFullScreenModePortrait    
};

typedef NS_ENUM(NSUInteger, ZFRotateType) {
    ZFRotateTypeNormal,         
    ZFRotateTypeCell,           
    ZFRotateTypeCellOther       
};




typedef NS_OPTIONS(NSUInteger, ZFInterfaceOrientationMask) {
    ZFInterfaceOrientationMaskPortrait = (1 << 0),
    ZFInterfaceOrientationMaskLandscapeLeft = (1 << 1),
    ZFInterfaceOrientationMaskLandscapeRight = (1 << 2),
    ZFInterfaceOrientationMaskPortraitUpsideDown = (1 << 3),
    ZFInterfaceOrientationMaskLandscape = (ZFInterfaceOrientationMaskLandscapeLeft | ZFInterfaceOrientationMaskLandscapeRight),
    ZFInterfaceOrientationMaskAll = (ZFInterfaceOrientationMaskPortrait | ZFInterfaceOrientationMaskLandscapeLeft | ZFInterfaceOrientationMaskLandscapeRight | ZFInterfaceOrientationMaskPortraitUpsideDown),
    ZFInterfaceOrientationMaskAllButUpsideDown = (ZFInterfaceOrientationMaskPortrait | ZFInterfaceOrientationMaskLandscapeLeft | ZFInterfaceOrientationMaskLandscapeRight),
};

@interface QYCLA_ZFOrientationObserver : NSObject

- (void)updateRotateView:(UIView *)rotateView
           containerView:(UIView *)containerView;

- (void)cellModelRotateView:(UIView *)rotateView
           rotateViewAtCell:(UIView *)cell
              qyParm_playerViewTag:(NSInteger)qyParm_playerViewTag;

- (void)cellOtherModelRotateView:(UIView *)rotateView
                   containerView:(UIView *)containerView;

@property (nonatomic, strong) UIView *qyParm_fullScreenContainerView;

@property (nonatomic, weak) UIView *containerView;

@property (nonatomic, readonly, getter=qyParm_isFullScreen) BOOL qyParm_fullScreen;

@property (nonatomic, assign) BOOL qyParm_forceDeviceOrientation;

@property (nonatomic, getter=isLockedScreen) BOOL qyParm_lockedScreen;

@property (nonatomic, copy, nullable) void(^qyParm_orientationWillChange)(QYCLA_ZFOrientationObserver *qyParm_observer, BOOL qyParm_isFullScreen);

@property (nonatomic, copy, nullable) void(^qyParm_orientationDidChanged)(QYCLA_ZFOrientationObserver *qyParm_observer, BOOL qyParm_isFullScreen);

@property (nonatomic) ZFFullScreenMode qyParm_fullScreenMode;

@property (nonatomic) float duration;

@property (nonatomic, getter=isStatusBarHidden) BOOL qyParm_statusBarHidden;

@property (nonatomic, readonly) UIInterfaceOrientation qyParm_currentOrientation;

@property (nonatomic) BOOL allowOrentitaionRotation;

@property (nonatomic, assign) ZFInterfaceOrientationMask qyParm_supportInterfaceOrientation;

- (void)addDeviceOrientationObserver;

- (void)removeDeviceOrientationObserver;

- (void)enterLandscapeFullScreen:(UIInterfaceOrientation)orientation animated:(BOOL)animated;

- (void)enterPortraitFullScreen:(BOOL)qyParm_fullScreen animated:(BOOL)animated;

- (void)exitFullScreenWithAnimated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END


