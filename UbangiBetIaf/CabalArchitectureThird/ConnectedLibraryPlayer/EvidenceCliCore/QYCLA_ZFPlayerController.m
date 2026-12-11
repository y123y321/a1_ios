// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFPlayerController.h"
#import <objc/runtime.h>
#import <MediaPlayer/MediaPlayer.h>
#import <AVFoundation/AVFoundation.h>
#import "UIScrollView+NewTT_ZFPlayer.h"
#import "QYCLA_ZFReachabilityManager.h"
#import "ZFPlayer.h"

@interface QYCLA_ZFPlayerController ()

@property (nonatomic, strong) QYCLA_ZFPlayerNotification *notification;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, strong) UISlider *qyParm_volumeViewSlider;
@property (nonatomic, assign) NSInteger qyParm_containerViewTag;
@property (nonatomic, assign) ZFPlayerContainerType qyParm_containerType;
@property (nonatomic, strong) QYCLA_ZFFloatView *qyParm_smallFloatView;
@property (nonatomic, assign) BOOL qyParm_isSmallFloatViewShow;
@property (nonatomic, nullable) NSIndexPath *qyParm_playingIndexPath;

@end

@implementation QYCLA_ZFPlayerController

- (instancetype)init {
    self = [super init];
    if (self) {
        @weakify(self)
        [[QYCLA_ZFReachabilityManager sharedManager] startMonitoring];
        [[QYCLA_ZFReachabilityManager sharedManager] setReachabilityStatusChangeBlock:^(ZFReachabilityStatus status) {
            @strongify(self)
            if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:reachabilityChanged:)]) {
                [self.controlView qyParm_videoPlayer:self reachabilityChanged:status];
            }
        }];
        [self configureVolume];
    }
    return self;
}

- (void)configureVolume {
    MPVolumeView *qyParm_volumeView = [[MPVolumeView alloc] init];
    self.qyParm_volumeViewSlider = nil;
    for (UIView *view in [qyParm_volumeView subviews]){
        if ([view.class.description isEqualToString:kHMD("MPVolumeSlider")]){

            self.qyParm_volumeViewSlider = (UISlider *)view;
            break;
        }
    }
}

- (void)dealloc {
    [self.qyParm_currentPlayerManager stop];
}

+ (instancetype)playerWithPlayerManager:(id<ZFPlayerMediaPlayback>)playerManager containerView:(nonnull UIView *)containerView {
    QYCLA_ZFPlayerController *player = [[self alloc] initWithPlayerManager:playerManager containerView:containerView];
    return player;
}

+ (instancetype)playerWithScrollView:(UIScrollView *)scrollView playerManager:(id<ZFPlayerMediaPlayback>)playerManager qyParm_containerViewTag:(NSInteger)qyParm_containerViewTag {
    QYCLA_ZFPlayerController *player = [[self alloc] initWithScrollView:scrollView playerManager:playerManager qyParm_containerViewTag:qyParm_containerViewTag];
    return player;
}

+ (instancetype)playerWithScrollView:(UIScrollView *)scrollView playerManager:(id<ZFPlayerMediaPlayback>)playerManager containerView:(UIView *)containerView {
    QYCLA_ZFPlayerController *player = [[self alloc] initWithScrollView:scrollView playerManager:playerManager containerView:containerView];
    return player;
}

- (instancetype)initWithPlayerManager:(id<ZFPlayerMediaPlayback>)playerManager containerView:(nonnull UIView *)containerView {
    QYCLA_ZFPlayerController *player = [self init];
    player.containerView = containerView;
    player.qyParm_currentPlayerManager = playerManager;
    player.qyParm_containerType = ZFPlayerContainerTypeView;
    return player;
}

- (instancetype)initWithScrollView:(UIScrollView *)scrollView playerManager:(id<ZFPlayerMediaPlayback>)playerManager qyParm_containerViewTag:(NSInteger)qyParm_containerViewTag {
    QYCLA_ZFPlayerController *player = [self init];
    player.scrollView = scrollView;
    player.qyParm_containerViewTag = qyParm_containerViewTag;
    player.qyParm_currentPlayerManager = playerManager;
    player.qyParm_containerType = ZFPlayerContainerTypeCell;
    return player;
}

- (instancetype)initWithScrollView:(UIScrollView *)scrollView playerManager:(id<ZFPlayerMediaPlayback>)playerManager containerView:(UIView *)containerView {
    QYCLA_ZFPlayerController *player = [self init];
    player.scrollView = scrollView;
    player.containerView = containerView;
    player.qyParm_currentPlayerManager = playerManager;
    player.qyParm_containerType = ZFPlayerContainerTypeView;
    return player;
}

- (void)playerManagerCallbcak {
    @weakify(self)
    self.qyParm_currentPlayerManager.qyParm_playerPrepareToPlay = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset, NSURL * _Nonnull qyParm_assetURL) {
        @strongify(self)
        self.qyParm_currentPlayerManager.view.hidden = NO;
        [self.notification addNotification];
        [self addDeviceOrientationObserver];
        if (self.scrollView) {
            self.scrollView.qyParm_zf_stopPlay = NO;
        }
        [self layoutPlayerSubViews];
        if (self.qyParm_playerPrepareToPlay) self.qyParm_playerPrepareToPlay(asset,qyParm_assetURL);
        if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:prepareToPlay:)]) {
            [self.controlView qyParm_videoPlayer:self prepareToPlay:qyParm_assetURL];
        }
    };
    
    self.qyParm_currentPlayerManager.qyParm_playerReadyToPlay = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset, NSURL * _Nonnull qyParm_assetURL) {
        @strongify(self)
        if (self.qyParm_playerReadyToPlay) self.qyParm_playerReadyToPlay(asset,qyParm_assetURL);
        if (!self.qyParm_customAudioSession) {
            [[AVAudioSession sharedInstance] setCategory:AVAudioSessionCategoryPlayback withOptions:AVAudioSessionCategoryOptionAllowBluetooth error:nil];
            [[AVAudioSession sharedInstance] setActive:YES error:nil];
        }
    };
    
    self.qyParm_currentPlayerManager.qyParm_playerPlayTimeChanged = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset, NSTimeInterval currentTime, NSTimeInterval duration) {
        @strongify(self)
        if (self.qyParm_playerPlayTimeChanged) self.qyParm_playerPlayTimeChanged(asset,currentTime,duration);
        if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:currentTime:qyParm_totalTime:)]) {
            [self.controlView qyParm_videoPlayer:self currentTime:currentTime qyParm_totalTime:duration];
        }
    };
    
    self.qyParm_currentPlayerManager.qyParm_playerBufferTimeChanged = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset, NSTimeInterval qyParm_bufferTime) {
        @strongify(self)
        if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:qyParm_bufferTime:)]) {
            [self.controlView qyParm_videoPlayer:self qyParm_bufferTime:qyParm_bufferTime];
        }
        if (self.qyParm_playerBufferTimeChanged) self.qyParm_playerBufferTimeChanged(asset,qyParm_bufferTime);
    };
    
    self.qyParm_currentPlayerManager.qyParm_playerPlayStateChanged = ^(id  _Nonnull asset, ZFPlayerPlaybackState qyParm_playState) {
        @strongify(self)
        if (self.qyParm_playerPlayStateChanged) self.qyParm_playerPlayStateChanged(asset, qyParm_playState);
        if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:playStateChanged:)]) {
            [self.controlView qyParm_videoPlayer:self playStateChanged:qyParm_playState];
        }
    };
    
    self.qyParm_currentPlayerManager.qyParm_playerLoadStateChanged = ^(id  _Nonnull asset, ZFPlayerLoadState qyParm_loadState) {
        @strongify(self)
        if (self.qyParm_playerLoadStateChanged) self.qyParm_playerLoadStateChanged(asset, qyParm_loadState);
        if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:loadStateChanged:)]) {
            [self.controlView qyParm_videoPlayer:self loadStateChanged:qyParm_loadState];
        }
    };
    
    self.qyParm_currentPlayerManager.qyParm_playerDidToEnd = ^(id  _Nonnull asset) {
        @strongify(self)
        if (self.qyParm_playerDidToEnd) self.qyParm_playerDidToEnd(asset);
        if ([self.controlView respondsToSelector:@selector(videoPlayerPlayEnd:)]) {
            [self.controlView videoPlayerPlayEnd:self];
        }
    };
    
    self.qyParm_currentPlayerManager.qyParm_playerPlayFailed = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset, id  _Nonnull error) {
        @strongify(self)
        if (self.qyParm_playerPlayFailed) self.qyParm_playerPlayFailed(asset, error);
        if ([self.controlView respondsToSelector:@selector(videoPlayerPlayFailed:error:)]) {
            [self.controlView videoPlayerPlayFailed:self error:error];
        }
    };
    
    self.qyParm_currentPlayerManager.qyParm_presentationSizeChanged = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset, CGSize size){
        @strongify(self)
        if (self.qyParm_orientationObserver.qyParm_fullScreenMode == ZFFullScreenModeAutomatic) {
            if (size.width > size.height) {
                self.qyParm_orientationObserver.qyParm_fullScreenMode = ZFFullScreenModeLandscape;
            } else {
                self.qyParm_orientationObserver.qyParm_fullScreenMode = ZFFullScreenModePortrait;
            }
        }
        if (self.qyParm_presentationSizeChanged) self.qyParm_presentationSizeChanged(asset, size);
        if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:qyParm_presentationSizeChanged:)]) {
            [self.controlView qyParm_videoPlayer:self qyParm_presentationSizeChanged:size];
        }
    };
}

- (void)layoutPlayerSubViews {
    if (self.containerView && self.qyParm_currentPlayerManager.view) {
        UIView *superview = nil;
        if (self.qyParm_isFullScreen) {
            superview = self.qyParm_orientationObserver.qyParm_fullScreenContainerView;
        } else if (self.containerView) {
            superview = self.containerView;
        }
        [superview addSubview:self.qyParm_currentPlayerManager.view];
        [self.qyParm_currentPlayerManager.view addSubview:self.controlView];
        
        self.qyParm_currentPlayerManager.view.frame = superview.bounds;
        self.qyParm_currentPlayerManager.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        self.controlView.frame = self.qyParm_currentPlayerManager.view.bounds;
        self.controlView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    }
}


- (QYCLA_ZFPlayerNotification *)notification {
    if (!_notification) {
        _notification = [[QYCLA_ZFPlayerNotification alloc] init];
        @weakify(self)
        _notification.qyParm_willResignActive = ^(QYCLA_ZFPlayerNotification * _Nonnull registrar) {
            @strongify(self)
            if (self.isViewControllerDisappear) return;
            if (self.qyParm_pauseWhenAppResignActive && self.qyParm_currentPlayerManager.isPlaying) {
                self.qyParm_pauseByEvent = YES;
            }
            if (self.qyParm_isFullScreen && !self.isLockedScreen) self.qyParm_orientationObserver.qyParm_lockedScreen = YES;
            [[UIApplication sharedApplication].keyWindow endEditing:YES];
            if (!self.qyParm_pauseWhenAppResignActive) {
                [[UIApplication sharedApplication] beginReceivingRemoteControlEvents];
                [[AVAudioSession sharedInstance] setActive:YES error:nil];
            }
        };
        _notification.qyParm_didBecomeActive = ^(QYCLA_ZFPlayerNotification * _Nonnull registrar) {
            @strongify(self)
            if (self.isViewControllerDisappear) return;
            if (self.isPauseByEvent) self.qyParm_pauseByEvent = NO;
            if (self.qyParm_isFullScreen && !self.isLockedScreen) self.qyParm_orientationObserver.qyParm_lockedScreen = NO;
        };
        _notification.qyParm_oldDeviceUnavailable = ^(QYCLA_ZFPlayerNotification * _Nonnull registrar) {
            @strongify(self)
            if (self.qyParm_currentPlayerManager.isPlaying) {
                [self.qyParm_currentPlayerManager play];
            }
        };
    }
    return _notification;
}

- (QYCLA_ZFFloatView *)qyParm_smallFloatView {
    if (!_qyParm_smallFloatView) {
        _qyParm_smallFloatView = [[QYCLA_ZFFloatView alloc] init];
        _qyParm_smallFloatView.qyParm_parentView = [UIApplication sharedApplication].keyWindow;
        _qyParm_smallFloatView.hidden = YES;
    }
    return _qyParm_smallFloatView;
}


- (void)setQyParm_currentPlayerManager:(id<ZFPlayerMediaPlayback>)qyParm_currentPlayerManager {
    if (!qyParm_currentPlayerManager) return;
    if (_qyParm_currentPlayerManager.qyParm_isPreparedToPlay) {
        [_qyParm_currentPlayerManager stop];
        [_qyParm_currentPlayerManager.view removeFromSuperview];
        [self.qyParm_orientationObserver removeDeviceOrientationObserver];
        [self.qyParm_gestureControl removeGestureToView:self.qyParm_currentPlayerManager.view];
    }
    _qyParm_currentPlayerManager = qyParm_currentPlayerManager;
    _qyParm_currentPlayerManager.view.hidden = YES;
    self.qyParm_gestureControl.qyParm_disableTypes = self.qyParm_disableGestureTypes;
    [self.qyParm_gestureControl addGestureToView:qyParm_currentPlayerManager.view];
    [self playerManagerCallbcak];
    [self.qyParm_orientationObserver updateRotateView:qyParm_currentPlayerManager.view containerView:self.containerView];
    self.controlView.player = self;
    [self layoutPlayerSubViews];
}

- (void)setContainerView:(UIView *)containerView {
    _containerView = containerView;
    if (self.scrollView) {
        self.scrollView.qyParm_zf_containerView = containerView;
    }
    if (!containerView) return;
    containerView.userInteractionEnabled = YES;
    [self layoutPlayerSubViews];
}

- (void)setControlView:(UIView<ZFPlayerMediaControl> *)controlView {
    _controlView = controlView;
    if (!controlView) return;
    controlView.player = self;
    [self layoutPlayerSubViews];
}

- (void)setQyParm_containerType:(ZFPlayerContainerType)qyParm_containerType {
    _qyParm_containerType = qyParm_containerType;
    if (self.scrollView) {
        self.scrollView.qyParm_zf_containerType = qyParm_containerType;
    }
}

@end

@implementation QYCLA_ZFPlayerController (ZFPlayerTimeControl)

- (NSTimeInterval)currentTime {
    return self.qyParm_currentPlayerManager.currentTime;
}

- (NSTimeInterval)qyParm_totalTime {
    return self.qyParm_currentPlayerManager.qyParm_totalTime;
}

- (NSTimeInterval)qyParm_bufferTime {
    return self.qyParm_currentPlayerManager.qyParm_bufferTime;
}

- (float)progress {
    if (self.qyParm_totalTime == 0) return 0;
    return self.currentTime/self.qyParm_totalTime;
}

- (float)qyParm_bufferProgress {
    if (self.qyParm_totalTime == 0) return 0;
    return self.qyParm_bufferTime/self.qyParm_totalTime;
}

- (void)seekToTime:(NSTimeInterval)time completionHandler:(void (^)(BOOL))completionHandler {
    [self.qyParm_currentPlayerManager seekToTime:time completionHandler:completionHandler];
}

@end

@implementation QYCLA_ZFPlayerController (ZFPlayerPlaybackControl)

- (void)playTheNext {
    if (self.qyParm_assetURLs.count > 0) {
        NSInteger index = self.qyParm_currentPlayIndex + 1;
        if (index >= self.qyParm_assetURLs.count) return;
        NSURL *qyParm_assetURL = [self.qyParm_assetURLs objectAtIndex:index];
        self.qyParm_assetURL = qyParm_assetURL;
        self.qyParm_currentPlayIndex = [self.qyParm_assetURLs indexOfObject:qyParm_assetURL];
    }
}

- (void)playThePrevious {
    if (self.qyParm_assetURLs.count > 0) {
        NSInteger index = self.qyParm_currentPlayIndex - 1;
        if (index < 0) return;
        NSURL *qyParm_assetURL = [self.qyParm_assetURLs objectAtIndex:index];
        self.qyParm_assetURL = qyParm_assetURL;
        self.qyParm_currentPlayIndex = [self.qyParm_assetURLs indexOfObject:qyParm_assetURL];
    }
}

- (void)playTheIndex:(NSInteger)index {
    if (self.qyParm_assetURLs.count > 0) {
        if (index >= self.qyParm_assetURLs.count) return;
        NSURL *qyParm_assetURL = [self.qyParm_assetURLs objectAtIndex:index];
        self.qyParm_assetURL = qyParm_assetURL;
        self.qyParm_currentPlayIndex = index;
    }
}

- (void)stop {
    [self.notification removeNotification];
    [self.qyParm_orientationObserver removeDeviceOrientationObserver];
    if (self.qyParm_isFullScreen && self.qyParm_exitFullScreenWhenStop) {
        [self.qyParm_orientationObserver exitFullScreenWithAnimated:NO];
    }
    [self.qyParm_currentPlayerManager stop];
    [self.qyParm_currentPlayerManager.view removeFromSuperview];
    if (self.scrollView) {
        self.scrollView.qyParm_zf_stopPlay = YES;
    }
}

- (void)replaceCurrentPlayerManager:(id<ZFPlayerMediaPlayback>)playerManager {
    self.qyParm_currentPlayerManager = playerManager;
}

- (void)addPlayerViewToCell {
    self.qyParm_isSmallFloatViewShow = NO;
    self.qyParm_smallFloatView.hidden = YES;
    UIView *cell = [self.scrollView zf_getCellForIndexPath:self.qyParm_playingIndexPath];
    self.containerView = [cell viewWithTag:self.qyParm_containerViewTag];
    [self.containerView addSubview:self.qyParm_currentPlayerManager.view];
    self.qyParm_currentPlayerManager.view.frame = self.containerView.bounds;
    self.qyParm_currentPlayerManager.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.qyParm_orientationObserver cellModelRotateView:self.qyParm_currentPlayerManager.view rotateViewAtCell:cell qyParm_playerViewTag:self.qyParm_containerViewTag];
    if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:floatViewShow:)]) {
        [self.controlView qyParm_videoPlayer:self floatViewShow:NO];
    }
}

- (void)addPlayerViewToContainerView:(UIView *)containerView {
    self.qyParm_isSmallFloatViewShow = NO;
    self.qyParm_smallFloatView.hidden = YES;
    self.containerView = containerView;
    [self.containerView addSubview:self.qyParm_currentPlayerManager.view];
    self.qyParm_currentPlayerManager.view.frame = self.containerView.bounds;
    self.qyParm_currentPlayerManager.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.qyParm_orientationObserver cellOtherModelRotateView:self.qyParm_currentPlayerManager.view containerView:self.containerView];
    if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:floatViewShow:)]) {
        [self.controlView qyParm_videoPlayer:self floatViewShow:NO];
    }
}

- (void)addPlayerViewToKeyWindow {
    self.qyParm_isSmallFloatViewShow = YES;
    self.qyParm_smallFloatView.hidden = NO;
    [self.qyParm_smallFloatView addSubview:self.qyParm_currentPlayerManager.view];
    self.qyParm_currentPlayerManager.view.frame = self.qyParm_smallFloatView.bounds;
    self.qyParm_currentPlayerManager.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.qyParm_orientationObserver cellOtherModelRotateView:self.qyParm_currentPlayerManager.view containerView:self.qyParm_smallFloatView];
    if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:floatViewShow:)]) {
        [self.controlView qyParm_videoPlayer:self floatViewShow:YES];
    }
}

- (void)stopCurrentPlayingView {
    if (self.containerView) {
        [self stop];
        self.qyParm_isSmallFloatViewShow = NO;
        if (self.qyParm_smallFloatView) self.qyParm_smallFloatView.hidden = YES;
    }
}

- (void)stopCurrentPlayingCell {
    if (self.scrollView.qyParm_zf_playingIndexPath) {
        [self stop];
        self.qyParm_isSmallFloatViewShow = NO;
        self.qyParm_playingIndexPath = nil;
        if (self.qyParm_smallFloatView) self.qyParm_smallFloatView.hidden = YES;
    }
}


- (NSURL *)qyParm_assetURL {
    return objc_getAssociatedObject(self, _cmd);
}

- (NSArray<NSURL *> *)qyParm_assetURLs {
    return objc_getAssociatedObject(self, _cmd);
}

- (BOOL)qyParm_isLastAssetURL {
    if (self.qyParm_assetURLs.count > 0) {
        return self.qyParm_assetURL == self.qyParm_assetURLs.lastObject;
    }
    return NO;
}

- (BOOL)qyParm_isFirstAssetURL {
    if (self.qyParm_assetURLs.count > 0) {
        return self.qyParm_assetURL == self.qyParm_assetURLs.firstObject;
    }
    return NO;
}

- (BOOL)isPauseByEvent {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (float)qyParm_brightness {
    return [UIScreen mainScreen].brightness;
}

- (float)volume {
    CGFloat volume = self.qyParm_volumeViewSlider.value;
    if (volume == 0) {
        volume = [[AVAudioSession sharedInstance] outputVolume];
    }
    return volume;
}

- (BOOL)isMuted {
    return self.volume == 0;
}

- (float)lastVolumeValue {
    return [objc_getAssociatedObject(self, _cmd) floatValue];
}

- (ZFPlayerPlaybackState)qyParm_playState {
    return self.qyParm_currentPlayerManager.qyParm_playState;
}

- (BOOL)isPlaying {
    return self.qyParm_currentPlayerManager.isPlaying;
}

- (BOOL)qyParm_pauseWhenAppResignActive {
    NSNumber *number = objc_getAssociatedObject(self, _cmd);
    if (number) return number.boolValue;
    self.qyParm_pauseWhenAppResignActive = YES;
    return YES;
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull, NSURL * _Nonnull))qyParm_playerPrepareToPlay {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull, NSURL * _Nonnull))qyParm_playerReadyToPlay {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull, NSTimeInterval, NSTimeInterval))qyParm_playerPlayTimeChanged {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull, NSTimeInterval))qyParm_playerBufferTimeChanged {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull, ZFPlayerPlaybackState))qyParm_playerPlayStateChanged {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull, ZFPlayerLoadState))qyParm_playerLoadStateChanged {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull))qyParm_playerDidToEnd {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull, id _Nonnull))qyParm_playerPlayFailed {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(id<ZFPlayerMediaPlayback> _Nonnull, CGSize ))qyParm_presentationSizeChanged {
    return objc_getAssociatedObject(self, _cmd);
}

- (NSInteger)qyParm_currentPlayIndex {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}

- (BOOL)isViewControllerDisappear {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (BOOL)qyParm_customAudioSession {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}


- (void)setQyParm_assetURL:(NSURL *)qyParm_assetURL {
    objc_setAssociatedObject(self, @selector(qyParm_assetURL), qyParm_assetURL, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.qyParm_currentPlayerManager.qyParm_assetURL = qyParm_assetURL;
}

- (void)setQyParm_assetURLs:(NSArray<NSURL *> * _Nullable)qyParm_assetURLs {
    objc_setAssociatedObject(self, @selector(qyParm_assetURLs), qyParm_assetURLs, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setVolume:(float)volume {
    volume = MIN(MAX(0, volume), 1);
    objc_setAssociatedObject(self, @selector(volume), @(volume), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.qyParm_volumeViewSlider.value = volume;
}

- (void)setMuted:(BOOL)muted {
    if (muted) {
        if (self.qyParm_volumeViewSlider.value > 0) {
            self.lastVolumeValue = self.qyParm_volumeViewSlider.value;
        }
        self.qyParm_volumeViewSlider.value = 0;
    } else {
        self.qyParm_volumeViewSlider.value = self.lastVolumeValue;
    }
}

- (void)setLastVolumeValue:(float)lastVolumeValue {
    objc_setAssociatedObject(self, @selector(lastVolumeValue), @(lastVolumeValue), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_brightness:(float)qyParm_brightness {
    qyParm_brightness = MIN(MAX(0, qyParm_brightness), 1);
    objc_setAssociatedObject(self, @selector(qyParm_brightness), @(qyParm_brightness), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [UIScreen mainScreen].brightness = qyParm_brightness;
}

- (void)setQyParm_pauseByEvent:(BOOL)qyParm_pauseByEvent {
    objc_setAssociatedObject(self, @selector(isPauseByEvent), @(qyParm_pauseByEvent), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (qyParm_pauseByEvent) {
        [self.qyParm_currentPlayerManager pause];
    } else {
        [self.qyParm_currentPlayerManager play];
    }
}

- (void)setQyParm_pauseWhenAppResignActive:(BOOL)qyParm_pauseWhenAppResignActive {
    objc_setAssociatedObject(self, @selector(qyParm_pauseWhenAppResignActive), @(qyParm_pauseWhenAppResignActive), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_playerPrepareToPlay:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull, NSURL * _Nonnull))qyParm_playerPrepareToPlay {
    objc_setAssociatedObject(self, @selector(qyParm_playerPrepareToPlay), qyParm_playerPrepareToPlay, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_playerReadyToPlay:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull, NSURL * _Nonnull))qyParm_playerReadyToPlay {
    objc_setAssociatedObject(self, @selector(qyParm_playerReadyToPlay), qyParm_playerReadyToPlay, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_playerPlayTimeChanged:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull, NSTimeInterval, NSTimeInterval))qyParm_playerPlayTimeChanged {
    objc_setAssociatedObject(self, @selector(qyParm_playerPlayTimeChanged), qyParm_playerPlayTimeChanged, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_playerBufferTimeChanged:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull, NSTimeInterval))qyParm_playerBufferTimeChanged {
    objc_setAssociatedObject(self, @selector(qyParm_playerBufferTimeChanged), qyParm_playerBufferTimeChanged, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_playerPlayStateChanged:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull, ZFPlayerPlaybackState))qyParm_playerPlayStateChanged {
    objc_setAssociatedObject(self, @selector(qyParm_playerPlayStateChanged), qyParm_playerPlayStateChanged, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_playerLoadStateChanged:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull, ZFPlayerLoadState))qyParm_playerLoadStateChanged {
    objc_setAssociatedObject(self, @selector(qyParm_playerLoadStateChanged), qyParm_playerLoadStateChanged, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_playerDidToEnd:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull))qyParm_playerDidToEnd {
    objc_setAssociatedObject(self, @selector(qyParm_playerDidToEnd), qyParm_playerDidToEnd, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_playerPlayFailed:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull, id _Nonnull))qyParm_playerPlayFailed {
    objc_setAssociatedObject(self, @selector(qyParm_playerPlayFailed), qyParm_playerPlayFailed, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_presentationSizeChanged:(void (^)(id<ZFPlayerMediaPlayback> _Nonnull, CGSize))qyParm_presentationSizeChanged {
    objc_setAssociatedObject(self, @selector(qyParm_presentationSizeChanged), qyParm_presentationSizeChanged, OBJC_ASSOCIATION_COPY);
}

- (void)setQyParm_currentPlayIndex:(NSInteger)qyParm_currentPlayIndex {
    objc_setAssociatedObject(self, @selector(qyParm_currentPlayIndex), @(qyParm_currentPlayIndex), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setViewControllerDisappear:(BOOL)viewControllerDisappear {
    objc_setAssociatedObject(self, @selector(isViewControllerDisappear), @(viewControllerDisappear), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (self.scrollView) self.scrollView.qyParm_zf_viewControllerDisappear = viewControllerDisappear;
    if (!self.qyParm_currentPlayerManager.qyParm_isPreparedToPlay) return;
    if (viewControllerDisappear) {
        [self removeDeviceOrientationObserver];
        if (self.qyParm_currentPlayerManager.isPlaying) self.qyParm_pauseByEvent = YES;
    } else {
        if (self.isPauseByEvent) self.qyParm_pauseByEvent = NO;
        [self addDeviceOrientationObserver];
    }
}

- (void)setQyParm_customAudioSession:(BOOL)qyParm_customAudioSession {
    objc_setAssociatedObject(self, @selector(qyParm_customAudioSession), @(qyParm_customAudioSession), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@end

@implementation QYCLA_ZFPlayerController (ZFPlayerOrientationRotation)

- (void)addDeviceOrientationObserver {
    [self.qyParm_orientationObserver addDeviceOrientationObserver];
}

- (void)removeDeviceOrientationObserver {
    [self.qyParm_orientationObserver removeDeviceOrientationObserver];
}

- (void)enterLandscapeFullScreen:(UIInterfaceOrientation)orientation animated:(BOOL)animated {
    self.qyParm_orientationObserver.qyParm_fullScreenMode = ZFFullScreenModeLandscape;
    [self.qyParm_orientationObserver enterLandscapeFullScreen:orientation animated:animated];
}

- (void)enterPortraitFullScreen:(BOOL)qyParm_fullScreen animated:(BOOL)animated {
    self.qyParm_orientationObserver.qyParm_fullScreenMode = ZFFullScreenModePortrait;
    [self.qyParm_orientationObserver enterPortraitFullScreen:qyParm_fullScreen animated:animated];
}

- (void)enterFullScreen:(BOOL)qyParm_fullScreen animated:(BOOL)animated {
    if (self.qyParm_orientationObserver.qyParm_fullScreenMode == ZFFullScreenModePortrait) {
        [self.qyParm_orientationObserver enterPortraitFullScreen:qyParm_fullScreen animated:animated];
    } else {
        UIInterfaceOrientation orientation = UIInterfaceOrientationUnknown;
        orientation = qyParm_fullScreen? UIInterfaceOrientationLandscapeRight : UIInterfaceOrientationPortrait;
        [self.qyParm_orientationObserver enterLandscapeFullScreen:orientation animated:animated];
    }
}

- (BOOL)shouldForceDeviceOrientation {
    if (self.qyParm_forceDeviceOrientation) return YES;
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


- (QYCLA_ZFOrientationObserver *)qyParm_orientationObserver {
    @weakify(self)
    QYCLA_ZFOrientationObserver *qyParm_orientationObserver = objc_getAssociatedObject(self, _cmd);
    if (!qyParm_orientationObserver) {
        qyParm_orientationObserver = [[QYCLA_ZFOrientationObserver alloc] init];
        qyParm_orientationObserver.qyParm_orientationWillChange = ^(QYCLA_ZFOrientationObserver * _Nonnull qyParm_observer, BOOL qyParm_isFullScreen) {
            @strongify(self)
            if (self.qyParm_orientationWillChange) self.qyParm_orientationWillChange(self, qyParm_isFullScreen);
            if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:qyParm_orientationWillChange:)]) {
                [self.controlView qyParm_videoPlayer:self qyParm_orientationWillChange:qyParm_observer];
            }
            [self.controlView setNeedsLayout];
            [self.controlView layoutIfNeeded];
        };
        qyParm_orientationObserver.qyParm_orientationDidChanged = ^(QYCLA_ZFOrientationObserver * _Nonnull qyParm_observer, BOOL qyParm_isFullScreen) {
            @strongify(self)
            if (self.qyParm_orientationDidChanged) self.qyParm_orientationDidChanged(self, qyParm_isFullScreen);
            if ([self.controlView respondsToSelector:@selector(qyParm_videoPlayer:qyParm_orientationDidChanged:)]) {
                [self.controlView qyParm_videoPlayer:self qyParm_orientationDidChanged:qyParm_observer];
            }
        };
        objc_setAssociatedObject(self, _cmd, qyParm_orientationObserver, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    return qyParm_orientationObserver;
}

- (void (^)(QYCLA_ZFPlayerController * _Nonnull, BOOL))qyParm_orientationWillChange {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(QYCLA_ZFPlayerController * _Nonnull, BOOL))qyParm_orientationDidChanged {
    return objc_getAssociatedObject(self, _cmd);
}

- (BOOL)qyParm_isFullScreen {
    return self.qyParm_orientationObserver.qyParm_isFullScreen;
}

- (BOOL)qyParm_exitFullScreenWhenStop {
    NSNumber *number = objc_getAssociatedObject(self, _cmd);
    if (number) return number.boolValue;
    self.qyParm_exitFullScreenWhenStop = YES;
    return YES;
}

- (UIInterfaceOrientation)qyParm_currentOrientation {
    return self.qyParm_orientationObserver.qyParm_currentOrientation;
}

- (BOOL)isStatusBarHidden {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (BOOL)isLockedScreen {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (BOOL)qyParm_shouldAutorotate {
    return [self shouldForceDeviceOrientation];
}

- (BOOL)allowOrentitaionRotation {
    NSNumber *number = objc_getAssociatedObject(self, _cmd);
    if (number) return number.boolValue;
    self.allowOrentitaionRotation = YES;
    return YES;
}

- (BOOL)qyParm_forceDeviceOrientation {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}


- (void)setQyParm_orientationWillChange:(void (^)(QYCLA_ZFPlayerController * _Nonnull, BOOL))qyParm_orientationWillChange {
    objc_setAssociatedObject(self, @selector(qyParm_orientationWillChange), qyParm_orientationWillChange, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_orientationDidChanged:(void (^)(QYCLA_ZFPlayerController * _Nonnull, BOOL))qyParm_orientationDidChanged {
    objc_setAssociatedObject(self, @selector(qyParm_orientationDidChanged), qyParm_orientationDidChanged, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_statusBarHidden:(BOOL)qyParm_statusBarHidden {
    objc_setAssociatedObject(self, @selector(isStatusBarHidden), @(qyParm_statusBarHidden), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.qyParm_orientationObserver.qyParm_statusBarHidden = qyParm_statusBarHidden;
}

- (void)setQyParm_lockedScreen:(BOOL)qyParm_lockedScreen {
    objc_setAssociatedObject(self, @selector(isLockedScreen), @(qyParm_lockedScreen), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.qyParm_orientationObserver.qyParm_lockedScreen = qyParm_lockedScreen;
    if ([self.controlView respondsToSelector:@selector(lockedVideoPlayer:qyParm_lockedScreen:)]) {
        [self.controlView lockedVideoPlayer:self qyParm_lockedScreen:qyParm_lockedScreen];
    }
}

- (void)setAllowOrentitaionRotation:(BOOL)allowOrentitaionRotation {
    objc_setAssociatedObject(self, @selector(allowOrentitaionRotation), @(allowOrentitaionRotation), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.qyParm_orientationObserver.allowOrentitaionRotation = allowOrentitaionRotation;
}

- (void)setQyParm_forceDeviceOrientation:(BOOL)qyParm_forceDeviceOrientation {
    objc_setAssociatedObject(self, @selector(qyParm_forceDeviceOrientation), @(qyParm_forceDeviceOrientation), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.qyParm_orientationObserver.qyParm_forceDeviceOrientation = qyParm_forceDeviceOrientation;
}

- (void)setQyParm_exitFullScreenWhenStop:(BOOL)qyParm_exitFullScreenWhenStop {
    objc_setAssociatedObject(self, @selector(qyParm_exitFullScreenWhenStop), @(qyParm_exitFullScreenWhenStop), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@end


@implementation QYCLA_ZFPlayerController (ZFPlayerViewGesture)


- (QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl {
    QYCLA_ZFPlayerGestureControl *qyParm_gestureControl = objc_getAssociatedObject(self, _cmd);
    if (!qyParm_gestureControl) {
        qyParm_gestureControl = [[QYCLA_ZFPlayerGestureControl alloc] init];
        @weakify(self)
        qyParm_gestureControl.qyParm_triggerCondition = ^BOOL(QYCLA_ZFPlayerGestureControl * _Nonnull control, ZFPlayerGestureType type, UIGestureRecognizer * _Nonnull gesture, UITouch *touch) {
            @strongify(self)
            if ([self.controlView respondsToSelector:@selector(gestureTriggerCondition:gestureType:gestureRecognizer:touch:)]) {
                return [self.controlView gestureTriggerCondition:control gestureType:type gestureRecognizer:gesture touch:touch];
            }
            return YES;
        };
        
        qyParm_gestureControl.qyParm_singleTapped = ^(QYCLA_ZFPlayerGestureControl * _Nonnull control) {
            @strongify(self)
            if ([self.controlView respondsToSelector:@selector(gestureSingleTapped:)]) {
                [self.controlView gestureSingleTapped:control];
            }
        };
        
        qyParm_gestureControl.qyParm_doubleTapped = ^(QYCLA_ZFPlayerGestureControl * _Nonnull control) {
            @strongify(self)
            if ([self.controlView respondsToSelector:@selector(gestureDoubleTapped:)]) {
                [self.controlView gestureDoubleTapped:control];
            }
        };
        
        qyParm_gestureControl.qyParm_beganPan = ^(QYCLA_ZFPlayerGestureControl * _Nonnull control, ZFPanDirection direction, ZFPanLocation location) {
            @strongify(self)
            if ([self.controlView respondsToSelector:@selector(gestureBeganPan:qyParm_panDirection:qyParm_panLocation:)]) {
                [self.controlView gestureBeganPan:control qyParm_panDirection:direction qyParm_panLocation:location];
            }
        };
        
        qyParm_gestureControl.qyParm_changedPan = ^(QYCLA_ZFPlayerGestureControl * _Nonnull control, ZFPanDirection direction, ZFPanLocation location, CGPoint velocity) {
            @strongify(self)
            if ([self.controlView respondsToSelector:@selector(gestureChangedPan:qyParm_panDirection:qyParm_panLocation:withVelocity:)]) {
                [self.controlView gestureChangedPan:control qyParm_panDirection:direction qyParm_panLocation:location withVelocity:velocity];
            }
        };
        
        qyParm_gestureControl.qyParm_endedPan = ^(QYCLA_ZFPlayerGestureControl * _Nonnull control, ZFPanDirection direction, ZFPanLocation location) {
            @strongify(self)
            if ([self.controlView respondsToSelector:@selector(gestureEndedPan:qyParm_panDirection:qyParm_panLocation:)]) {
                [self.controlView gestureEndedPan:control qyParm_panDirection:direction qyParm_panLocation:location];
            }
        };
        
        qyParm_gestureControl.qyParm_pinched = ^(QYCLA_ZFPlayerGestureControl * _Nonnull control, float scale) {
            @strongify(self)
            if ([self.controlView respondsToSelector:@selector(gesturePinched:scale:)]) {
                [self.controlView gesturePinched:control scale:scale];
            }
        };
        objc_setAssociatedObject(self, _cmd, qyParm_gestureControl, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    return qyParm_gestureControl;
}

- (ZFPlayerDisableGestureTypes)qyParm_disableGestureTypes {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}

- (ZFPlayerDisablePanMovingDirection)qyParm_disablePanMovingDirection {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}


- (void)setQyParm_disableGestureTypes:(ZFPlayerDisableGestureTypes)qyParm_disableGestureTypes {
    objc_setAssociatedObject(self, @selector(qyParm_disableGestureTypes), @(qyParm_disableGestureTypes), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.qyParm_gestureControl.qyParm_disableTypes = qyParm_disableGestureTypes;
}

- (void)setQyParm_disablePanMovingDirection:(ZFPlayerDisablePanMovingDirection)qyParm_disablePanMovingDirection {
    objc_setAssociatedObject(self, @selector(qyParm_disablePanMovingDirection), @(qyParm_disablePanMovingDirection), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.qyParm_gestureControl.qyParm_disablePanMovingDirection = qyParm_disablePanMovingDirection;
}

@end

@implementation QYCLA_ZFPlayerController (ZFPlayerScrollView)

+ (void)load {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        SEL selectors[] = {
            NSSelectorFromString(kHMD("dealloc"))

        };
        
        for (NSInteger index = 0; index < sizeof(selectors) / sizeof(SEL); ++index) {
            SEL originalSelector = selectors[index];
            SEL swizzledSelector = NSSelectorFromString([kHMD("zf_") stringByAppendingString:NSStringFromSelector(originalSelector)]);

            Method originalMethod = class_getInstanceMethod(self, originalSelector);
            Method swizzledMethod = class_getInstanceMethod(self, swizzledSelector);
            if (class_addMethod(self, originalSelector, method_getImplementation(swizzledMethod), method_getTypeEncoding(swizzledMethod))) {
                class_replaceMethod(self, swizzledSelector, method_getImplementation(originalMethod), method_getTypeEncoding(originalMethod));
            } else {
                method_exchangeImplementations(originalMethod, swizzledMethod);
            }
        }
    });
}

- (void)zf_dealloc {
    [self.qyParm_smallFloatView removeFromSuperview];
    self.qyParm_smallFloatView = nil;
    [self zf_dealloc];
}


- (void)setScrollView:(UIScrollView *)scrollView {
    objc_setAssociatedObject(self, @selector(scrollView), scrollView, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.scrollView.qyParm_zf_WWANAutoPlay = self.isWWANAutoPlay;
    @weakify(self)
    scrollView.qyParm_zf_playerWillAppearInScrollView = ^(NSIndexPath * _Nonnull indexPath) {
        @strongify(self)
        if (self.qyParm_isFullScreen) return;
        if (self.qyParm_zf_playerWillAppearInScrollView) self.qyParm_zf_playerWillAppearInScrollView(indexPath);
        if ([self.controlView respondsToSelector:@selector(playerDidAppearInScrollView:)]) {
            [self.controlView playerDidAppearInScrollView:self];
        }
    };
    
    scrollView.qyParm_zf_playerDidAppearInScrollView = ^(NSIndexPath * _Nonnull indexPath) {
        @strongify(self)
        if (self.qyParm_isFullScreen) return;
        if (self.qyParm_zf_playerDidAppearInScrollView) self.qyParm_zf_playerDidAppearInScrollView(indexPath);
        if ([self.controlView respondsToSelector:@selector(playerDidAppearInScrollView:)]) {
            [self.controlView playerDidAppearInScrollView:self];
        }
    };
    
    scrollView.qyParm_zf_playerWillDisappearInScrollView = ^(NSIndexPath * _Nonnull indexPath) {
        @strongify(self)
        if (self.qyParm_isFullScreen) return;
        if (self.qyParm_zf_playerWillDisappearInScrollView) self.qyParm_zf_playerWillDisappearInScrollView(indexPath);
        if ([self.controlView respondsToSelector:@selector(playerWillDisappearInScrollView:)]) {
            [self.controlView playerWillDisappearInScrollView:self];
        }
    };
    
    scrollView.qyParm_zf_playerDidDisappearInScrollView = ^(NSIndexPath * _Nonnull indexPath) {
        @strongify(self)
        if (self.qyParm_isFullScreen) return;
        if (self.qyParm_zf_playerDidDisappearInScrollView) self.qyParm_zf_playerDidDisappearInScrollView(indexPath);
        if ([self.controlView respondsToSelector:@selector(playerDidDisappearInScrollView:)]) {
            [self.controlView playerDidDisappearInScrollView:self];
        }
    };
    
    scrollView.qyParm_zf_playerAppearingInScrollView = ^(NSIndexPath * _Nonnull indexPath, CGFloat qyParm_playerApperaPercent) {
        @strongify(self)
        if (self.qyParm_isFullScreen) return;
        if (self.qyParm_zf_playerAppearingInScrollView) self.qyParm_zf_playerAppearingInScrollView(indexPath, qyParm_playerApperaPercent);
        if ([self.controlView respondsToSelector:@selector(playerAppearingInScrollView:qyParm_playerApperaPercent:)]) {
            [self.controlView playerAppearingInScrollView:self qyParm_playerApperaPercent:qyParm_playerApperaPercent];
        }
        if (!self.qyParm_stopWhileNotVisible && qyParm_playerApperaPercent >= self.qyParm_playerApperaPercent) {
            if (self.qyParm_containerType == ZFPlayerContainerTypeView) {
                [self addPlayerViewToContainerView:self.containerView];
            } else if (self.qyParm_containerType == ZFPlayerContainerTypeCell) {
                [self addPlayerViewToCell];
            }
        }
    };
    
    scrollView.qyParm_zf_playerDisappearingInScrollView = ^(NSIndexPath * _Nonnull indexPath, CGFloat qyParm_playerDisapperaPercent) {
        @strongify(self)
        if (self.qyParm_isFullScreen) return;
        if (self.qyParm_zf_playerDisappearingInScrollView) self.qyParm_zf_playerDisappearingInScrollView(indexPath, qyParm_playerDisapperaPercent);
        if ([self.controlView respondsToSelector:@selector(playerDisappearingInScrollView:qyParm_playerDisapperaPercent:)]) {
            [self.controlView playerDisappearingInScrollView:self qyParm_playerDisapperaPercent:qyParm_playerDisapperaPercent];
        }
        if (self.qyParm_stopWhileNotVisible && qyParm_playerDisapperaPercent >= self.qyParm_playerDisapperaPercent) {
            if (self.qyParm_containerType == ZFPlayerContainerTypeView) {
                [self stopCurrentPlayingView];
            } else if (self.qyParm_containerType == ZFPlayerContainerTypeCell) {
                [self stopCurrentPlayingCell];
            }
        }
        if (!self.qyParm_stopWhileNotVisible && qyParm_playerDisapperaPercent >= self.qyParm_playerDisapperaPercent) [self addPlayerViewToKeyWindow];
    };
}

- (void)setQyParm_WWANAutoPlay:(BOOL)qyParm_WWANAutoPlay {
    objc_setAssociatedObject(self, @selector(isWWANAutoPlay), @(qyParm_WWANAutoPlay), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (self.scrollView) self.scrollView.qyParm_zf_WWANAutoPlay = self.isWWANAutoPlay;
}

- (void)setQyParm_stopWhileNotVisible:(BOOL)qyParm_stopWhileNotVisible {
    self.scrollView.qyParm_zf_stopWhileNotVisible = qyParm_stopWhileNotVisible;
    objc_setAssociatedObject(self, @selector(qyParm_stopWhileNotVisible), @(qyParm_stopWhileNotVisible), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_containerViewTag:(NSInteger)qyParm_containerViewTag {
    objc_setAssociatedObject(self, @selector(qyParm_containerViewTag), @(qyParm_containerViewTag), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.scrollView.qyParm_zf_containerViewTag = qyParm_containerViewTag;
}

- (void)setQyParm_playingIndexPath:(NSIndexPath *)qyParm_playingIndexPath {
    objc_setAssociatedObject(self, @selector(qyParm_playingIndexPath), qyParm_playingIndexPath, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (qyParm_playingIndexPath) {
        [self stopCurrentPlayingCell];
        UIView *cell = [self.scrollView zf_getCellForIndexPath:qyParm_playingIndexPath];
        self.containerView = [cell viewWithTag:self.qyParm_containerViewTag];
        [self.qyParm_orientationObserver cellModelRotateView:self.qyParm_currentPlayerManager.view rotateViewAtCell:cell qyParm_playerViewTag:self.qyParm_containerViewTag];
        [self addDeviceOrientationObserver];
        self.scrollView.qyParm_zf_playingIndexPath = qyParm_playingIndexPath;
        [self layoutPlayerSubViews];
    } else {
        self.scrollView.qyParm_zf_playingIndexPath = qyParm_playingIndexPath;
    }
}

- (void)setQyParm_shouldAutoPlay:(BOOL)qyParm_shouldAutoPlay {
    objc_setAssociatedObject(self, @selector(qyParm_shouldAutoPlay), @(qyParm_shouldAutoPlay), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    self.scrollView.qyParm_zf_shouldAutoPlay = qyParm_shouldAutoPlay;
}

- (void)setQyParm_sectionAssetURLs:(NSArray<NSArray<NSURL *> *> * _Nullable)qyParm_sectionAssetURLs {
    objc_setAssociatedObject(self, @selector(qyParm_sectionAssetURLs), qyParm_sectionAssetURLs, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_playerDisapperaPercent:(CGFloat)qyParm_playerDisapperaPercent {
    qyParm_playerDisapperaPercent = MIN(MAX(0.0, qyParm_playerDisapperaPercent), 1.0);
    self.scrollView.qyParm_zf_playerDisapperaPercent = qyParm_playerDisapperaPercent;
    objc_setAssociatedObject(self, @selector(qyParm_playerDisapperaPercent), @(qyParm_playerDisapperaPercent), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_playerApperaPercent:(CGFloat)qyParm_playerApperaPercent {
    qyParm_playerApperaPercent = MIN(MAX(0.0, qyParm_playerApperaPercent), 1.0);
    self.scrollView.qyParm_zf_playerApperaPercent = qyParm_playerApperaPercent;
    objc_setAssociatedObject(self, @selector(qyParm_playerApperaPercent), @(qyParm_playerApperaPercent), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_playerAppearingInScrollView:(void (^)(NSIndexPath * _Nonnull, CGFloat))qyParm_zf_playerAppearingInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerAppearingInScrollView), qyParm_zf_playerAppearingInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerDisappearingInScrollView:(void (^)(NSIndexPath * _Nonnull, CGFloat))qyParm_zf_playerDisappearingInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerDisappearingInScrollView), qyParm_zf_playerDisappearingInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerDidAppearInScrollView:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerDidAppearInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerDidAppearInScrollView), qyParm_zf_playerDidAppearInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerWillDisappearInScrollView:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerWillDisappearInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerWillDisappearInScrollView), qyParm_zf_playerWillDisappearInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerWillAppearInScrollView:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerWillAppearInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerWillAppearInScrollView), qyParm_zf_playerWillAppearInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerDidDisappearInScrollView:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerDidDisappearInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerDidDisappearInScrollView), qyParm_zf_playerDidDisappearInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_scrollViewDidStopScrollCallback:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_scrollViewDidStopScrollCallback {
    objc_setAssociatedObject(self, @selector(qyParm_zf_scrollViewDidStopScrollCallback), qyParm_zf_scrollViewDidStopScrollCallback, OBJC_ASSOCIATION_COPY_NONATOMIC);
}


- (UIScrollView *)scrollView {
    UIScrollView *scrollView = objc_getAssociatedObject(self, _cmd);
    return scrollView;
}

- (BOOL)isWWANAutoPlay {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (BOOL)qyParm_stopWhileNotVisible {
    NSNumber *number = objc_getAssociatedObject(self, _cmd);
    if (number) return number.boolValue;
    self.qyParm_stopWhileNotVisible = YES;
    return YES;
}

- (NSInteger)qyParm_containerViewTag {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}

- (NSIndexPath *)qyParm_playingIndexPath {
    return objc_getAssociatedObject(self, _cmd);
}

- (NSArray<NSArray<NSURL *> *> *)qyParm_sectionAssetURLs {
    return objc_getAssociatedObject(self, _cmd);
}

- (BOOL)qyParm_shouldAutoPlay {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (CGFloat)qyParm_playerDisapperaPercent {
    NSNumber *number = objc_getAssociatedObject(self, _cmd);
    if (number) return number.floatValue;
    self.qyParm_playerDisapperaPercent = 0.5;
    return 0.5;
}

- (CGFloat)qyParm_playerApperaPercent {
    NSNumber *number = objc_getAssociatedObject(self, _cmd);
    if (number) return number.floatValue;
    self.qyParm_playerApperaPercent = 0.0;
    return 0.0;
}

- (void (^)(NSIndexPath * _Nonnull, CGFloat))qyParm_zf_playerAppearingInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull, CGFloat))qyParm_zf_playerDisappearingInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerDidAppearInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerWillDisappearInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerWillAppearInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerDidDisappearInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_scrollViewDidStopScrollCallback {
    return objc_getAssociatedObject(self, _cmd);
}


- (void)playTheIndexPath:(NSIndexPath *)indexPath {
    self.qyParm_playingIndexPath = indexPath;
    NSURL *qyParm_assetURL;
    if (self.qyParm_sectionAssetURLs.count) {
        qyParm_assetURL = self.qyParm_sectionAssetURLs[indexPath.section][indexPath.row];
    } else if (self.qyParm_assetURLs.count) {
        qyParm_assetURL = self.qyParm_assetURLs[indexPath.row];
        self.qyParm_currentPlayIndex = indexPath.row;
    }
    self.qyParm_assetURL = qyParm_assetURL;
}

- (void)playTheIndexPath:(NSIndexPath *)indexPath scrollToTop:(BOOL)scrollToTop completionHandler:(void (^ _Nullable)(void))completionHandler {
    NSURL *qyParm_assetURL;
    if (self.qyParm_sectionAssetURLs.count) {
        qyParm_assetURL = self.qyParm_sectionAssetURLs[indexPath.section][indexPath.row];
    } else if (self.qyParm_assetURLs.count) {
        qyParm_assetURL = self.qyParm_assetURLs[indexPath.row];
        self.qyParm_currentPlayIndex = indexPath.row;
    }
    if (scrollToTop) {
        @weakify(self)
        [self.scrollView zf_scrollToRowAtIndexPath:indexPath completionHandler:^{
            @strongify(self)
            if (completionHandler) completionHandler();
            self.qyParm_playingIndexPath = indexPath;
            self.qyParm_assetURL = qyParm_assetURL;
        }];
    } else {
        if (completionHandler) completionHandler();
        self.qyParm_playingIndexPath = indexPath;
        self.qyParm_assetURL = qyParm_assetURL;
    }
}

- (void)playTheIndexPath:(NSIndexPath *)indexPath scrollToTop:(BOOL)scrollToTop {
    if ([indexPath compare:self.qyParm_playingIndexPath] == NSOrderedSame) return;
    if (scrollToTop) {
        @weakify(self)
        [self.scrollView zf_scrollToRowAtIndexPath:indexPath completionHandler:^{
            @strongify(self)
            [self playTheIndexPath:indexPath];
        }];
    } else {
        [self playTheIndexPath:indexPath];
    }
}

- (void)playTheIndexPath:(NSIndexPath *)indexPath qyParm_assetURL:(NSURL *)qyParm_assetURL scrollToTop:(BOOL)scrollToTop {
    self.qyParm_playingIndexPath = indexPath;
    self.qyParm_assetURL = qyParm_assetURL;
    if (scrollToTop) {
        [self.scrollView zf_scrollToRowAtIndexPath:indexPath completionHandler:nil];
    }
}

@end

@implementation QYCLA_ZFPlayerController (ZFPlayerDeprecated)

- (void)updateScrollViewPlayerToCell {
    if (self.qyParm_currentPlayerManager.view && self.qyParm_playingIndexPath && self.qyParm_containerViewTag) {
        UIView *cell = [self.scrollView zf_getCellForIndexPath:self.qyParm_playingIndexPath];
        self.containerView = [cell viewWithTag:self.qyParm_containerViewTag];
        [self.qyParm_orientationObserver cellModelRotateView:self.qyParm_currentPlayerManager.view rotateViewAtCell:cell qyParm_playerViewTag:self.qyParm_containerViewTag];
        [self layoutPlayerSubViews];
    }
}

- (void)updateNoramlPlayerWithContainerView:(UIView *)containerView {
    if (self.qyParm_currentPlayerManager.view && self.containerView) {
        self.containerView = containerView;
        [self.qyParm_orientationObserver cellOtherModelRotateView:self.qyParm_currentPlayerManager.view containerView:self.containerView];
        [self layoutPlayerSubViews];
    }
}

@end
