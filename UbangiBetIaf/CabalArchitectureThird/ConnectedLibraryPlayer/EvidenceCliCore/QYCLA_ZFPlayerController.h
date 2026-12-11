// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "ZFPlayerMediaPlayback.h"
#import "QYCLA_ZFOrientationObserver.h"
#import "ZFPlayerMediaControl.h"
#import "QYCLA_ZFPlayerGestureControl.h"
#import "QYCLA_ZFPlayerNotification.h"
#import "QYCLA_ZFFloatView.h"
#import "UIScrollView+NewTT_ZFPlayer.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ZFPlayerController : NSObject

@property (nonatomic, strong) UIView *containerView;

@property (nonatomic, strong) id<ZFPlayerMediaPlayback> qyParm_currentPlayerManager;

@property (nonatomic, strong) UIView<ZFPlayerMediaControl> *controlView;

@property (nonatomic, strong, readonly) QYCLA_ZFPlayerNotification *notification;

@property (nonatomic, assign, readonly) ZFPlayerContainerType qyParm_containerType;

@property (nonatomic, strong, readonly) QYCLA_ZFFloatView *qyParm_smallFloatView;

@property (nonatomic, assign, readonly) BOOL qyParm_isSmallFloatViewShow;




+ (instancetype)playerWithPlayerManager:(id<ZFPlayerMediaPlayback>)playerManager containerView:(UIView *)containerView;




- (instancetype)initWithPlayerManager:(id<ZFPlayerMediaPlayback>)playerManager containerView:(UIView *)containerView;




+ (instancetype)playerWithScrollView:(UIScrollView *)scrollView playerManager:(id<ZFPlayerMediaPlayback>)playerManager qyParm_containerViewTag:(NSInteger)qyParm_containerViewTag;




- (instancetype)initWithScrollView:(UIScrollView *)scrollView playerManager:(id<ZFPlayerMediaPlayback>)playerManager qyParm_containerViewTag:(NSInteger)qyParm_containerViewTag;




+ (instancetype)playerWithScrollView:(UIScrollView *)scrollView playerManager:(id<ZFPlayerMediaPlayback>)playerManager containerView:(UIView *)containerView;




- (instancetype)initWithScrollView:(UIScrollView *)scrollView playerManager:(id<ZFPlayerMediaPlayback>)playerManager containerView:(UIView *)containerView;

@end

@interface QYCLA_ZFPlayerController (ZFPlayerTimeControl)

@property (nonatomic, readonly) NSTimeInterval currentTime;

@property (nonatomic, readonly) NSTimeInterval qyParm_totalTime;

@property (nonatomic, readonly) NSTimeInterval qyParm_bufferTime;

@property (nonatomic, readonly) float progress;

@property (nonatomic, readonly) float qyParm_bufferProgress;




- (void)seekToTime:(NSTimeInterval)time completionHandler:(void (^ __nullable)(BOOL finished))completionHandler;

@end

@interface QYCLA_ZFPlayerController (ZFPlayerPlaybackControl)

@property (nonatomic) float volume;

@property (nonatomic, getter=isMuted) BOOL muted;

@property (nonatomic) float qyParm_brightness;

@property (nonatomic) NSURL *qyParm_assetURL;

@property (nonatomic, copy, nullable) NSArray <NSURL *>*qyParm_assetURLs;

@property (nonatomic) NSInteger qyParm_currentPlayIndex;

@property (nonatomic, readonly) BOOL qyParm_isLastAssetURL;

@property (nonatomic, readonly) BOOL qyParm_isFirstAssetURL;

@property (nonatomic) BOOL qyParm_pauseWhenAppResignActive;

@property (nonatomic, getter=isPauseByEvent) BOOL qyParm_pauseByEvent;

@property (nonatomic, getter=isViewControllerDisappear) BOOL viewControllerDisappear;

@property (nonatomic, assign) BOOL qyParm_customAudioSession;

@property (nonatomic, copy, nullable) void(^qyParm_playerPrepareToPlay)(id<ZFPlayerMediaPlayback> asset, NSURL *qyParm_assetURL);

@property (nonatomic, copy, nullable) void(^qyParm_playerReadyToPlay)(id<ZFPlayerMediaPlayback> asset, NSURL *qyParm_assetURL);

@property (nonatomic, copy, nullable) void(^qyParm_playerPlayTimeChanged)(id<ZFPlayerMediaPlayback> asset, NSTimeInterval currentTime, NSTimeInterval duration);

@property (nonatomic, copy, nullable) void(^qyParm_playerBufferTimeChanged)(id<ZFPlayerMediaPlayback> asset, NSTimeInterval qyParm_bufferTime);

@property (nonatomic, copy, nullable) void(^qyParm_playerPlayStateChanged)(id<ZFPlayerMediaPlayback> asset, ZFPlayerPlaybackState qyParm_playState);

@property (nonatomic, copy, nullable) void(^qyParm_playerLoadStateChanged)(id<ZFPlayerMediaPlayback> asset, ZFPlayerLoadState qyParm_loadState);

@property (nonatomic, copy, nullable) void(^qyParm_playerPlayFailed)(id<ZFPlayerMediaPlayback> asset, id error);

@property (nonatomic, copy, nullable) void(^qyParm_playerDidToEnd)(id<ZFPlayerMediaPlayback> asset);

@property (nonatomic, copy, nullable) void(^qyParm_presentationSizeChanged)(id<ZFPlayerMediaPlayback> asset, CGSize size);




- (void)playTheNext;




- (void)playThePrevious;




- (void)playTheIndex:(NSInteger)index;




- (void)stop;




- (void)replaceCurrentPlayerManager:(id<ZFPlayerMediaPlayback>)manager;




- (void)addPlayerViewToCell;




- (void)addPlayerViewToContainerView:(UIView *)containerView;




- (void)addPlayerViewToKeyWindow;




- (void)stopCurrentPlayingView;




- (void)stopCurrentPlayingCell;

@end

@interface QYCLA_ZFPlayerController (ZFPlayerOrientationRotation)

@property (nonatomic, readonly) QYCLA_ZFOrientationObserver *qyParm_orientationObserver;

@property (nonatomic, readonly) BOOL qyParm_shouldAutorotate;

@property (nonatomic) BOOL allowOrentitaionRotation;

@property (nonatomic, readonly) BOOL qyParm_isFullScreen;

@property (nonatomic, assign) BOOL qyParm_exitFullScreenWhenStop;

@property (nonatomic, getter=isLockedScreen) BOOL qyParm_lockedScreen;

@property (nonatomic, getter=isStatusBarHidden) BOOL qyParm_statusBarHidden;

@property (nonatomic, assign) BOOL qyParm_forceDeviceOrientation;

@property (nonatomic, readonly) UIInterfaceOrientation qyParm_currentOrientation;



@property (nonatomic, copy, nullable) void(^qyParm_orientationWillChange)(QYCLA_ZFPlayerController *player, BOOL qyParm_isFullScreen);

@property (nonatomic, copy, nullable) void(^qyParm_orientationDidChanged)(QYCLA_ZFPlayerController *player, BOOL qyParm_isFullScreen);




- (void)addDeviceOrientationObserver;




- (void)removeDeviceOrientationObserver;




- (void)enterLandscapeFullScreen:(UIInterfaceOrientation)orientation animated:(BOOL)animated;




- (void)enterPortraitFullScreen:(BOOL)qyParm_fullScreen animated:(BOOL)animated;




- (void)enterFullScreen:(BOOL)qyParm_fullScreen animated:(BOOL)animated;

@end

@interface QYCLA_ZFPlayerController (ZFPlayerViewGesture)

@property (nonatomic, readonly) QYCLA_ZFPlayerGestureControl *qyParm_gestureControl;

@property (nonatomic, assign) ZFPlayerDisableGestureTypes qyParm_disableGestureTypes;

@property (nonatomic) ZFPlayerDisablePanMovingDirection qyParm_disablePanMovingDirection;

@end

@interface QYCLA_ZFPlayerController (ZFPlayerScrollView)

@property (nonatomic, readonly, nullable) UIScrollView *scrollView;

@property (nonatomic) BOOL qyParm_shouldAutoPlay;

@property (nonatomic, getter=isWWANAutoPlay) BOOL qyParm_WWANAutoPlay;

@property (nonatomic, readonly, nullable) NSIndexPath *qyParm_playingIndexPath;

@property (nonatomic, readonly) NSInteger qyParm_containerViewTag;

@property (nonatomic) BOOL qyParm_stopWhileNotVisible;




@property (nonatomic) CGFloat qyParm_playerDisapperaPercent;




@property (nonatomic) CGFloat qyParm_playerApperaPercent;

@property (nonatomic, copy, nullable) NSArray <NSArray <NSURL *>*>*qyParm_sectionAssetURLs;

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerAppearingInScrollView)(NSIndexPath *indexPath, CGFloat qyParm_playerApperaPercent);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerDisappearingInScrollView)(NSIndexPath *indexPath, CGFloat qyParm_playerDisapperaPercent);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerWillAppearInScrollView)(NSIndexPath *indexPath);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerDidAppearInScrollView)(NSIndexPath *indexPath);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerWillDisappearInScrollView)(NSIndexPath *indexPath);

@property (nonatomic, copy, nullable) void(^qyParm_zf_playerDidDisappearInScrollView)(NSIndexPath *indexPath);




- (void)playTheIndexPath:(NSIndexPath *)indexPath;




- (void)playTheIndexPath:(NSIndexPath *)indexPath scrollToTop:(BOOL)scrollToTop;




- (void)playTheIndexPath:(NSIndexPath *)indexPath qyParm_assetURL:(NSURL *)qyParm_assetURL scrollToTop:(BOOL)scrollToTop;




- (void)playTheIndexPath:(NSIndexPath *)indexPath scrollToTop:(BOOL)scrollToTop completionHandler:(void (^ __nullable)(void))completionHandler;

@end

@interface QYCLA_ZFPlayerController (ZFPlayerDeprecated)




- (void)updateScrollViewPlayerToCell  __attribute__((deprecated("use `addPlayerViewToCell:` instead.")));




- (void)updateNoramlPlayerWithContainerView:(UIView *)containerView __attribute__((deprecated("use `addPlayerViewToContainerView:` instead.")));

@end

NS_ASSUME_NONNULL_END
