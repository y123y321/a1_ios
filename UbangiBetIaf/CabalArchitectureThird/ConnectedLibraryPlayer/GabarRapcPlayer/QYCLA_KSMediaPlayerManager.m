// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_KSMediaPlayerManager.h"
#import "QYCLA_ZFPlayerView.h"
#import "ZFPlayer.h"
#if __has_include(<KSYMediaPlayer/KSYMediaPlayer.h>)

@interface QYCLA_KSMediaPlayerManager ()
@property (nonatomic, strong) KSYMoviePlayerController *player;
@property (nonatomic, assign) BOOL qyParm_isReadyToPlay;
@property (nonatomic, strong) NSTimer *timer;

@end

@implementation QYCLA_KSMediaPlayerManager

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

- (void)destory {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    _isPlaying = NO;
    _qyParm_isPreparedToPlay = NO;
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

- (void)play {
    if (!_qyParm_isPreparedToPlay) {
        [self prepareToPlay];
    } else {
        [self.player play];
        self.player.playbackSpeed = self.rate;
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
    [self.player stop];
    [self.player.view removeFromSuperview];
    [self destory];
    self.player = nil;
    self->_currentTime = 0;
    self->_qyParm_totalTime = 0;
    self->_qyParm_bufferTime = 0;
    self.qyParm_isReadyToPlay = NO;
    [self.timer invalidate];
    self.timer = nil;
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
        [self.player seekTo:time accurate:YES];
        if (completionHandler) completionHandler(YES);
    } else {
        self.qyParm_seekTime = time;
    }
}

- (UIImage *)thumbnailImageAtCurrentTime {
    return [self.player thumbnailImageAtCurrentTime];
}

- (void)reloadPlayer {
    self.qyParm_seekTime = self.currentTime;
    [self prepareToPlay];
}

- (void)initializePlayer {
    if (self.player) [self.player stop];
    self.player = [[KSYMoviePlayerController alloc] initWithContentURL:_qyParm_assetURL];
    self.player.shouldAutoplay = self.qyParm_shouldAutoPlay;
    [self.player prepareToPlay];
    [self addPlayerNotification];
    
    [self.view insertSubview:self.player.view atIndex:2];
    self.player.view.backgroundColor = [UIColor clearColor];
    self.player.view.frame = self.view.bounds;
    self.player.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.qyParm_scalingMode = _qyParm_scalingMode;
    self.player.controlStyle = MPMovieControlStyleNone;
}

- (void)addPlayerNotification {
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(videoPrepared:)
                                                 name:MPMediaPlaybackIsPreparedToPlayDidChangeNotification
                                               object:self.player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(playbackStateDidChange:)
                                                 name:MPMoviePlayerPlaybackStateDidChangeNotification
                                               object:self.player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(videoFinish:)
                                                 name:MPMoviePlayerPlaybackDidFinishNotification
                                               object:self.player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(bufferChange:)
                                                 name:MPMoviePlayerLoadStateDidChangeNotification
                                               object:self.player];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(sizeAvailableChange:)
                                                 name:MPMovieNaturalSizeAvailableNotification
                                               object:self.player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(videoFirstFrame:)
                                                 name:MPMoviePlayerFirstVideoFrameRenderedNotification
                                               object:self.player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(playbackStatusChange:)
                                                 name:MPMoviePlayerPlaybackStatusNotification
                                               object:self.player];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(seekDone:)
                                                 name:MPMoviePlayerSeekCompleteNotification
                                               object:self.player];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(suggestReloadChange:)
                                                 name:MPMoviePlayerSuggestReloadNotification
                                               object:self.player];
}

- (void)timerUpdate {
    if (self.player.currentPlaybackTime > 0 && !self.qyParm_isReadyToPlay) {
        self.qyParm_isReadyToPlay = YES;
        self.qyParm_loadState = ZFPlayerLoadStatePlaythroughOK;
    }
    self->_currentTime = self.player.currentPlaybackTime > 0 ? self.player.currentPlaybackTime : 0;
    self->_qyParm_totalTime = self.player.duration;
    self->_qyParm_bufferTime = self.player.playableDuration;
    if (self.qyParm_playerPlayTimeChanged) self.qyParm_playerPlayTimeChanged(self, self->_currentTime, self->_qyParm_totalTime);
    if (self.qyParm_playerBufferTimeChanged) self.qyParm_playerBufferTimeChanged(self, self->_qyParm_bufferTime);
}


- (void)videoPrepared:(NSNotification *)notify {
    if (!self.timer) {
        self.timer = [NSTimer scheduledTimerWithTimeInterval:self.qyParm_timeRefreshInterval > 0 ? self.qyParm_timeRefreshInterval : 0.1 target:self selector:@selector(timerUpdate) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    }
    self.player.shouldMute = self.muted;
    if (self.qyParm_seekTime > 0) {
        [self seekToTime:self.qyParm_seekTime completionHandler:nil];
        self.qyParm_seekTime = 0; 
    }
    [self play];
    self.player.shouldMute = self.muted;
    if (self.qyParm_playerReadyToPlay) self.qyParm_playerReadyToPlay(self, self.qyParm_assetURL);
}

- (void)videoFinish:(NSNotification *)notify {
    NSInteger reason = [[notify.userInfo valueForKey:MPMoviePlayerPlaybackDidFinishReasonUserInfoKey] integerValue];
    if (reason == MPMovieFinishReasonPlaybackEnded) {
        self.qyParm_playState = ZFPlayerPlayStatePlayStopped;
        if (self.qyParm_playerDidToEnd) self.qyParm_playerDidToEnd(self);
    } else if (reason == MPMovieFinishReasonPlaybackError) {
        self.qyParm_playState = ZFPlayerPlayStatePlayFailed;
        NSString *error = [notify.userInfo valueForKey:kHMD("error")];

        ZFPlayerLog(@"player Error : %@", error);
        if (self.qyParm_playerPlayFailed) self.qyParm_playerPlayFailed(self, error);
    } else if (reason == MPMovieFinishReasonUserExited) {
    }
}

- (void)seekDone:(NSNotification *)notify {
    [self play];
}

- (void)sizeAvailableChange:(NSNotification *)notify {
    self->_qyParm_presentationSize = self.player.naturalSize;
    if (self.qyParm_presentationSizeChanged) {
        self.qyParm_presentationSizeChanged(self, self->_presentationSize);
    }
}

- (void)bufferChange:(NSNotification *)notify {
    if (self.player.qyParm_loadState == MPMovieLoadStateStalled) { 
        ZFPlayerLog(@"player start caching");
        self.qyParm_loadState = ZFPlayerLoadStateStalled;
    } else {
        if (self.player.currentPlaybackTime > 0) {
            self.qyParm_loadState = ZFPlayerLoadStatePlayable;
        }
    }
}

- (void)videoFirstFrame:(NSNotification *)notify {

}

- (void)playbackStateDidChange:(NSNotification *)notify {
    ZFPlayerLog(@"player playback state: %ld", (long)self.player.playbackState);
}

- (void)playbackStatusChange:(NSNotification *)notify {
    int status = [[[notify userInfo] valueForKey:MPMoviePlayerPlaybackStatusUserInfoKey] intValue];
    if (MPMovieStatusVideoDecodeWrong == status) {
        ZFPlayerLog(@"Video Decode Wrong!\n");
    } else if(MPMovieStatusAudioDecodeWrong == status) {
        ZFPlayerLog(@"Audio Decode Wrong!\n");
    } else if (MPMovieStatusHWCodecUsed == status ) {
        ZFPlayerLog(@"Hardware Codec used\n");
    } else if (MPMovieStatusSWCodecUsed == status ) {
        ZFPlayerLog(@"Software Codec used\n");
    } else if(MPMovieStatusDLCodecUsed == status) {
        ZFPlayerLog(@"AVSampleBufferDisplayLayer  Codec used");
    }
}

- (void)suggestReloadChange:(NSNotification *)notify {
    [self.player reload:self.qyParm_assetURL];
}


- (QYCLA_ZFPlayerView *)view {
    if (!_view) {
        _view = [[QYCLA_ZFPlayerView alloc] init];
    }
    return _view;
}

- (float)rate {
    return _rate == 0 ?1:_rate;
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
    self.player.playbackSpeed = rate;
}

- (void)setMuted:(BOOL)muted {
    _muted = muted;
    self.player.shouldMute = muted;
}

- (void)setVolume:(float)volume {
    _volume = MIN(MAX(0, volume), 2);
    [self.player setVolume:volume rigthVolume:volume];
}

- (void)setQyParm_scalingMode:(ZFPlayerScalingMode)qyParm_scalingMode {
    _qyParm_scalingMode = qyParm_scalingMode;
    switch (qyParm_scalingMode) {
        case ZFPlayerScalingModeNone:
            self.player.qyParm_scalingMode = MPMovieScalingModeNone;
            break;
        case ZFPlayerScalingModeAspectFit:
            self.player.qyParm_scalingMode = MPMovieScalingModeAspectFit;
            break;
        case ZFPlayerScalingModeAspectFill:
            self.player.qyParm_scalingMode = MPMovieScalingModeAspectFill;
            break;
        case ZFPlayerScalingModeFill:
            self.player.qyParm_scalingMode = MPMovieScalingModeFill;
            break;
        default:
            break;
    }
}

@end

#endif
