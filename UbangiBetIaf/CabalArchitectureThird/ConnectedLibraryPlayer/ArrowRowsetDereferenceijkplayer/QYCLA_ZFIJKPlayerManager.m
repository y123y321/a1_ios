// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFIJKPlayerManager.h"
#import "ZFPlayer.h"
#if __has_include(<IJKMediaFramework/IJKMediaFramework.h>)

@interface QYCLA_ZFIJKPlayerManager ()
@property (nonatomic, strong) IJKFFMoviePlayerController *player;
@property (nonatomic, strong) IJKFFOptions *options;
@property (nonatomic, assign) CGFloat qyParm_lastVolume;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, assign) BOOL qyParm_isReadyToPlay;

@end

@implementation QYCLA_ZFIJKPlayerManager
@synthesize view                           = _view;
@synthesize currentTime                    = _currentTime;
@synthesize qyParm_totalTime                      = _qyParm_totalTime;
@synthesize qyParm_playerPlayTimeChanged          = _qyParm_playerPlayTimeChanged;
@synthesize qyParm_playerBufferTimeChanged        = _qyParm_playerBufferTimeChanged;
@synthesize qyParm_playerDidToEnd                 = _qyParm_playerDidToEnd;
@synthesize qyParm_bufferTime                     = _qyParm_bufferTime;
@synthesize qyParm_playState                      = _qyParm_playState;
@synthesize qyParm_loadState                      = _qyParm_loadState;
@synthesize qyParm_assetURL                       = _qyParm_assetURL;
@synthesize qyParm_playerPrepareToPlay            = _qyParm_playerPrepareToPlay;
@synthesize qyParm_playerReadyToPlay              = _qyParm_playerReadyToPlay;
@synthesize qyParm_playerPlayStateChanged         = _qyParm_playerPlayStateChanged;
@synthesize qyParm_playerLoadStateChanged         = _qyParm_playerLoadStateChanged;
@synthesize qyParm_seekTime                       = _qyParm_seekTime;
@synthesize muted                          = _muted;
@synthesize volume                         = _volume;
@synthesize qyParm_presentationSize               = _qyParm_presentationSize;
@synthesize isPlaying                      = _isPlaying;
@synthesize rate                           = _rate;
@synthesize qyParm_isPreparedToPlay               = _qyParm_isPreparedToPlay;
@synthesize qyParm_shouldAutoPlay                 = _qyParm_shouldAutoPlay;
@synthesize qyParm_scalingMode                    = _qyParm_scalingMode;
@synthesize qyParm_playerPlayFailed               = _qyParm_playerPlayFailed;
@synthesize qyParm_presentationSizeChanged        = _qyParm_presentationSizeChanged;

- (void)dealloc {
    [self stop];
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _qyParm_scalingMode = ZFPlayerScalingModeAspectFit;
        _qyParm_shouldAutoPlay = YES;
    }
    return self;
}

- (void)prepareToPlay {
    if (!_qyParm_assetURL) return;
    _qyParm_isPreparedToPlay = YES;
    [self initializePlayer];
    if (self.qyParm_shouldAutoPlay) {
        [self play];
    }
    self.qyParm_loadState = ZFPlayerLoadStatePrepare;
    if (self.qyParm_playerPrepareToPlay) self.qyParm_playerPrepareToPlay(self, self.qyParm_assetURL);
}

- (void)reloadPlayer {
    [self prepareToPlay];
}

- (void)play {
    if (!_qyParm_isPreparedToPlay) {
        [self prepareToPlay];
    } else {
        [self.player play];
        self.player.playbackRate = self.rate;
        _isPlaying = YES;
        self.qyParm_playState = ZFPlayerPlayStatePlaying;
    }
}

- (void)pause {
    [self.player pause];
    _isPlaying = NO;
    self.qyParm_playState = ZFPlayerPlayStatePaused;
}

- (void)stop {
    [self removeMovieNotificationObservers];
    [self.player shutdown];
    [self.player.view removeFromSuperview];
    self.player = nil;
    _qyParm_assetURL = nil;
    [self.timer invalidate];
    self.timer = nil;
    _isPlaying = NO;
    _qyParm_isPreparedToPlay = NO;
    self->_currentTime = 0;
    self->_qyParm_totalTime = 0;
    self->_qyParm_bufferTime = 0;
    self.qyParm_isReadyToPlay = NO;
    self.qyParm_playState = ZFPlayerPlayStatePlayStopped;
}

- (void)replay {
    @weakify(self)
    [self seekToTime:0 completionHandler:^(BOOL finished) {
        @strongify(self)
        [self play];
    }];
}

- (void)seekToTime:(NSTimeInterval)time completionHandler:(void (^ __nullable)(BOOL finished))completionHandler {
    if (self.player.duration > 0) {
        self.player.currentPlaybackTime = time;
        if (completionHandler) completionHandler(YES);
    } else {
        self.qyParm_seekTime = time;
    }
}

- (UIImage *)thumbnailImageAtCurrentTime {
    return [self.player thumbnailImageAtCurrentTime];
}


- (void)initializePlayer {
    self.player = [[IJKFFMoviePlayerController alloc] initWithContentURL:self.qyParm_assetURL withOptions:self.options];
    self.player.shouldAutoplay = self.qyParm_shouldAutoPlay;
    [self.player prepareToPlay];
    
    [self.view insertSubview:self.player.view atIndex:1];
    self.player.view.frame = self.view.bounds;
    self.player.view.backgroundColor = [UIColor clearColor];
    self.player.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.qyParm_scalingMode = self->_qyParm_scalingMode;
    [self addPlayerNotificationObservers];
}

- (void)addPlayerNotificationObservers {
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(loadStateDidChange:)
                                                 name:IJKMPMoviePlayerLoadStateDidChangeNotification
                                               object:_player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(moviePlayBackFinish:)
                                                 name:IJKMPMoviePlayerPlaybackDidFinishNotification
                                               object:_player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(mediaIsPreparedToPlayDidChange:)
                                                 name:IJKMPMediaPlaybackIsPreparedToPlayDidChangeNotification
                                               object:_player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(moviePlayBackStateDidChange:)
                                                 name:IJKMPMoviePlayerPlaybackStateDidChangeNotification
                                               object:_player];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(sizeAvailableChange:)
                                                 name:IJKMPMovieNaturalSizeAvailableNotification
                                               object:self.player];
}

- (void)removeMovieNotificationObservers {
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:IJKMPMoviePlayerLoadStateDidChangeNotification
                                                  object:_player];
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:IJKMPMoviePlayerPlaybackDidFinishNotification
                                                  object:_player];
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:IJKMPMediaPlaybackIsPreparedToPlayDidChangeNotification
                                                  object:_player];
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:IJKMPMoviePlayerPlaybackStateDidChangeNotification
                                                  object:_player];
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:IJKMPMovieNaturalSizeAvailableNotification
                                                  object:_player];
}

- (void)timerUpdate {
    if (self.player.currentPlaybackTime > 0 && !self.qyParm_isReadyToPlay) {
        self.qyParm_isReadyToPlay = YES;
        self.qyParm_loadState = ZFPlayerLoadStatePlaythroughOK;
    }
    self->_currentTime = self.player.currentPlaybackTime > 0 ? self.player.currentPlaybackTime : 0;
    self->_qyParm_totalTime = self.player.duration;
    self->_qyParm_bufferTime = self.player.playableDuration;
    if (self.qyParm_playerPlayTimeChanged) self.qyParm_playerPlayTimeChanged(self, self.currentTime, self.qyParm_totalTime);
    if (self.qyParm_playerBufferTimeChanged) self.qyParm_playerBufferTimeChanged(self, self.qyParm_bufferTime);
}


- (void)moviePlayBackFinish:(NSNotification *)notification {
    int reason = [[[notification userInfo] valueForKey:IJKMPMoviePlayerPlaybackDidFinishReasonUserInfoKey] intValue];
    switch (reason) {
        case IJKMPMovieFinishReasonPlaybackEnded: {
            ZFPlayerLog(@"playbackStateDidChange: 播放完毕: %d\n", reason);
            self.qyParm_playState = ZFPlayerPlayStatePlayStopped;
            if (self.qyParm_playerDidToEnd) self.qyParm_playerDidToEnd(self);
        }
            break;
            
        case IJKMPMovieFinishReasonUserExited: {
            ZFPlayerLog(@"playbackStateDidChange: 用户退出播放: %d\n", reason);
        }
            break;
            
        case IJKMPMovieFinishReasonPlaybackError: {
            ZFPlayerLog(@"playbackStateDidChange: 播放出现错误: %d\n", reason);
            self.qyParm_playState = ZFPlayerPlayStatePlayFailed;
            if (self.qyParm_playerPlayFailed) self.qyParm_playerPlayFailed(self, @(reason));
        }
            break;
            
        default:
            ZFPlayerLog(@"playbackPlayBackDidFinish: ???: %d\n", reason);
            break;
    }
}

- (void)mediaIsPreparedToPlayDidChange:(NSNotification *)notification {
    ZFPlayerLog(@"加载状态变成了已经缓存完成，如果设置了自动播放, 会自动播放");
    if (!self.timer) {
        self.timer = [NSTimer scheduledTimerWithTimeInterval:self.qyParm_timeRefreshInterval > 0 ? self.qyParm_timeRefreshInterval : 0.1 target:self selector:@selector(timerUpdate) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    }
    
    if (self.isPlaying) {
        [self play];
        self.muted = self.muted;
        if (self.qyParm_seekTime > 0) {
            [self seekToTime:self.qyParm_seekTime completionHandler:nil];
            self.qyParm_seekTime = 0; 
            [self play];
        }
    }
    if (self.qyParm_playerReadyToPlay) self.qyParm_playerReadyToPlay(self, self.qyParm_assetURL);
}





- (void)loadStateDidChange:(NSNotification*)notification {
    IJKMPMovieLoadState qyParm_loadState = self.player.qyParm_loadState;
    if ((qyParm_loadState & IJKMPMovieLoadStatePlayable)) {
        ZFPlayerLog(@"加载状态变成了缓存数据足够开始播放，但是视频并没有缓存完全");
        if (self.player.currentPlaybackTime > 0) {
            self.qyParm_loadState = ZFPlayerLoadStatePlayable;
        }
    } else if ((qyParm_loadState & IJKMPMovieLoadStatePlaythroughOK)) {
        ZFPlayerLog(@"加载状态变成了已经缓存完成，如果设置了自动播放, 会自动播放");
    } else if ((qyParm_loadState & IJKMPMovieLoadStateStalled)) {
        ZFPlayerLog(@"网速不好等因素导致了暂停");
        self.qyParm_loadState = ZFPlayerLoadStateStalled;
    } else {
        ZFPlayerLog(@"加载状态变成了未知状态");
        self.qyParm_loadState = ZFPlayerLoadStateUnknown;
    }
}

- (void)moviePlayBackStateDidChange:(NSNotification *)notification {
    switch (self.player.playbackState) {
        case IJKMPMoviePlaybackStateStopped: {
            ZFPlayerLog(@"播放器的播放状态变了，现在是停止状态 %d: stoped", (int)_player.playbackState);
            self.qyParm_playState = ZFPlayerPlayStatePlayStopped;
        }
            break;
            
        case IJKMPMoviePlaybackStatePlaying: {
            ZFPlayerLog(@"播放器的播放状态变了，现在是播放状态 %d: playing", (int)_player.playbackState);
        }
            break;
            
        case IJKMPMoviePlaybackStatePaused: {
            ZFPlayerLog(@"播放器的播放状态变了，现在是暂停状态 %d: paused", (int)_player.playbackState);
        }
            break;
            
        case IJKMPMoviePlaybackStateInterrupted: {
            ZFPlayerLog(@"播放器的播放状态变了，现在是中断状态 %d: interrupted", (int)_player.playbackState);
        }
            break;
            
        case IJKMPMoviePlaybackStateSeekingForward: {
            ZFPlayerLog(@"播放器的播放状态变了，现在是向前拖动状态:%d forward",(int)self.player.playbackState);
        }
            break;
        case IJKMPMoviePlaybackStateSeekingBackward: {
            ZFPlayerLog(@"放器的播放状态变了，现在是向后拖动状态 %d: backward", (int)_player.playbackState);
        }
            break;
            
        default: {
            ZFPlayerLog(@"播放器的播放状态变了，现在是未知状态 %d: unknown", (int)_player.playbackState);
        }
            break;
    }
}

- (void)sizeAvailableChange:(NSNotification *)notify {
    self->_qyParm_presentationSize = self.player.naturalSize;
    if (self.qyParm_presentationSizeChanged) {
        self.qyParm_presentationSizeChanged(self, self->_presentationSize);
    }
}


- (UIView *)view {
    if (!_view) {
        _view = [[QYCLA_ZFPlayerView alloc] init];
    }
    return _view;
}

- (float)rate {
    return _rate == 0 ?1:_rate;
}

- (IJKFFOptions *)options {
    if (!_options) {
        _options = [IJKFFOptions optionsByDefault];
        [_options setPlayerOptionIntValue:1 forKey:kHMD("enable-accurate-seek")];

        [_options setOptionIntValue:1 forKey:kHMD("dns_cache_clear") ofCategory:kIJKFFOptionCategoryFormat];

    }
    return _options;
}


- (void)setQyParm_playState:(ZFPlayerPlaybackState)qyParm_playState {
    _qyParm_playState = qyParm_playState;
    if (self.qyParm_playerPlayStateChanged) self.qyParm_playerPlayStateChanged(self, qyParm_playState);
}

- (void)setQyParm_loadState:(ZFPlayerLoadState)qyParm_loadState {
    _qyParm_loadState = qyParm_loadState;
    if (self.qyParm_playerLoadStateChanged) self.qyParm_playerLoadStateChanged(self, qyParm_loadState);
}

- (void)setQyParm_assetURL:(NSURL *)qyParm_assetURL {
    if (self.player) [self stop];
    _qyParm_assetURL = qyParm_assetURL;
    [self prepareToPlay];
}

- (void)setRate:(float)rate {
    _rate = rate;
    if (self.player && fabsf(_player.playbackRate) > 0.00001f) {
        self.player.playbackRate = rate;
    }
}

- (void)setMuted:(BOOL)muted {
    _muted = muted;
    if (muted) {
        self.qyParm_lastVolume = self.player.playbackVolume;
        self.player.playbackVolume = 0;
    } else {
        if (self.qyParm_lastVolume == 0) self.qyParm_lastVolume = self.player.playbackVolume;
        self.player.playbackVolume = self.qyParm_lastVolume;
    }
}

- (void)setQyParm_scalingMode:(ZFPlayerScalingMode)qyParm_scalingMode {
    _qyParm_scalingMode = qyParm_scalingMode;
    switch (qyParm_scalingMode) {
        case ZFPlayerScalingModeNone:
            self.player.qyParm_scalingMode = IJKMPMovieScalingModeNone;
            break;
        case ZFPlayerScalingModeAspectFit:
            self.player.qyParm_scalingMode = IJKMPMovieScalingModeAspectFit;
            break;
        case ZFPlayerScalingModeAspectFill:
            self.player.qyParm_scalingMode = IJKMPMovieScalingModeAspectFill;
            break;
        case ZFPlayerScalingModeFill:
            self.player.qyParm_scalingMode = IJKMPMovieScalingModeFill;
            break;
        default:
            break;
    }
}

- (void)setVolume:(float)volume {
    _volume = MIN(MAX(0, volume), 1);
    self.player.playbackVolume = volume;
}

@end

#endif
