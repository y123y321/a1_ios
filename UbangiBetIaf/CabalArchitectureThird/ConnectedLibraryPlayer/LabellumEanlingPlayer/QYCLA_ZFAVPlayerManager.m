// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFAVPlayerManager.h"
#import <UIKit/UIKit.h>
#import "ZFPlayer.h"
#import "QYCLA_ZFReachabilityManager.h"





static NSString *const kStatus                   = @"status";
static NSString *const kLoadedTimeRanges         = @"loadedTimeRanges";
static NSString *const kPlaybackBufferEmpty      = @"playbackBufferEmpty";
static NSString *const kPlaybackLikelyToKeepUp   = @"playbackLikelyToKeepUp";
static NSString *const kPresentationSize         = @"presentationSize";

@interface ZFPlayerPresentView : QYCLA_ZFPlayerView

@property (nonatomic, strong) AVPlayer *player;
@property (nonatomic, strong) AVLayerVideoGravity videoGravity;

@end

@implementation ZFPlayerPresentView

+ (Class)layerClass {
    return [AVPlayerLayer class];
}

- (AVPlayerLayer *)avLayer {
    return (AVPlayerLayer *)self.layer;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.9];
    }
    return self;
}

- (void)setPlayer:(AVPlayer *)player {
    if (player == _player) return;
    self.avLayer.player = player;
}

- (void)setVideoGravity:(AVLayerVideoGravity)videoGravity {
    if (videoGravity == self.videoGravity) return;
    [self avLayer].videoGravity = videoGravity;
}

- (AVLayerVideoGravity)videoGravity {
    return [self avLayer].videoGravity;
}

@end

@interface QYCLA_ZFAVPlayerManager () {
    id _timeObserver;
    id _itemEndObserver;
    QYCLA_ZFKVOController *_playerItemKVO;
}
@property (nonatomic, strong) AVPlayerLayer *qyParm_playerLayer;
@property (nonatomic, assign) BOOL qyParm_isBuffering;
@property (nonatomic, assign) BOOL qyParm_isReadyToPlay;

@end

@implementation QYCLA_ZFAVPlayerManager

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
    self.qyParm_seekTime = self.currentTime;
    [self prepareToPlay];
}

- (void)play {
    if (!_qyParm_isPreparedToPlay) {
        [self prepareToPlay];
    } else {
        [self.player play];
        self.player.rate = self.rate;
        self->_isPlaying = YES;
        self.qyParm_playState = ZFPlayerPlayStatePlaying;
    }
}

- (void)pause {
    [self.player pause];
    self->_isPlaying = NO;
    self.qyParm_playState = ZFPlayerPlayStatePaused;
    [_qyParm_playerItem cancelPendingSeeks];
    [_asset cancelLoading];
}

- (void)stop {
    [_playerItemKVO safelyRemoveAllObservers];
    self.qyParm_loadState = ZFPlayerLoadStateUnknown;
    if (self.player.rate != 0) [self.player pause];
    [self.player removeTimeObserver:_timeObserver];
    [self.player replaceCurrentItemWithPlayerItem:nil];
    _timeObserver = nil;
    [[NSNotificationCenter defaultCenter] removeObserver:_itemEndObserver name:AVPlayerItemDidPlayToEndTimeNotification object:self.qyParm_playerItem];
    _itemEndObserver = nil;
    _isPlaying = NO;
    _player = nil;
    _qyParm_assetURL = nil;
    _qyParm_playerItem = nil;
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
    if (self.qyParm_totalTime > 0) {
        CMTime qyParm_seekTime = CMTimeMake(time, 1);
        [_player seekToTime:qyParm_seekTime toleranceBefore:kCMTimeZero toleranceAfter:kCMTimeZero completionHandler:completionHandler];
    } else {
        self.qyParm_seekTime = time;
    }
}

- (UIImage *)thumbnailImageAtCurrentTime {
    AVAssetImageGenerator *imageGenerator = [AVAssetImageGenerator assetImageGeneratorWithAsset:_asset];
    CMTime expectedTime = _qyParm_playerItem.currentTime;
    CGImageRef cgImage = NULL;
    
    imageGenerator.requestedTimeToleranceBefore = kCMTimeZero;
    imageGenerator.requestedTimeToleranceAfter = kCMTimeZero;
    cgImage = [imageGenerator copyCGImageAtTime:expectedTime actualTime:NULL error:NULL];
    
    if (!cgImage) {
        imageGenerator.requestedTimeToleranceBefore = kCMTimePositiveInfinity;
        imageGenerator.requestedTimeToleranceAfter = kCMTimePositiveInfinity;
        cgImage = [imageGenerator copyCGImageAtTime:expectedTime actualTime:NULL error:NULL];
    }
    
    UIImage *image = [UIImage imageWithCGImage:cgImage];
    return image;
}


- (NSTimeInterval)availableDuration {
    NSArray *timeRangeArray = _qyParm_playerItem.loadedTimeRanges;
    CMTime currentTime = [_player currentTime];
    BOOL foundRange = NO;
    CMTimeRange aTimeRange = {0};
    if (timeRangeArray.count) {
        aTimeRange = [[timeRangeArray objectAtIndex:0] CMTimeRangeValue];
        if (CMTimeRangeContainsTime(aTimeRange, currentTime)) {
            foundRange = YES;
        }
    }
    
    if (foundRange) {
        CMTime maxTime = CMTimeRangeGetEnd(aTimeRange);
        NSTimeInterval playableDuration = CMTimeGetSeconds(maxTime);
        if (playableDuration > 0) {
            return playableDuration;
        }
    }
    return 0;
}

- (void)initializePlayer {
    _asset = [AVURLAsset URLAssetWithURL:self.qyParm_assetURL options:self.qyParm_requestHeader];
    _qyParm_playerItem = [AVPlayerItem playerItemWithAsset:_asset];
    _player = [AVPlayer playerWithPlayerItem:_qyParm_playerItem];
    [self enableAudioTracks:YES inPlayerItem:_qyParm_playerItem];
    
    ZFPlayerPresentView *presentView = (ZFPlayerPresentView *)self.view;
    presentView.player = _player;
    self.qyParm_scalingMode = _qyParm_scalingMode;
    if (@available(iOS 9.0, *)) {
        _qyParm_playerItem.canUseNetworkResourcesForLiveStreamingWhilePaused = NO;
    }
    if (@available(iOS 10.0, *)) {
        _qyParm_playerItem.preferredForwardBufferDuration = 5;
        _player.automaticallyWaitsToMinimizeStalling = NO;
    }
    [self itemObserving];
}

- (void)enableAudioTracks:(BOOL)enable inPlayerItem:(AVPlayerItem*)qyParm_playerItem {
    for (AVPlayerItemTrack *track in qyParm_playerItem.tracks){
        if ([track.assetTrack.mediaType isEqual:AVMediaTypeVideo]) {
            track.enabled = enable;
        }
    }
}




- (void)bufferingSomeSecond {
    if (self.qyParm_isBuffering || self.qyParm_playState == ZFPlayerPlayStatePlayStopped) return;
    if ([QYCLA_ZFReachabilityManager sharedManager].qyParm_networkReachabilityStatus == ZFReachabilityStatusNotReachable) return;
    self.qyParm_isBuffering = YES;
    
    [self.player pause];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (!self.isPlaying) {
            self.qyParm_isBuffering = NO;
            return;
        }
        [self play];
        self.qyParm_isBuffering = NO;
        if (!self.qyParm_playerItem.isPlaybackLikelyToKeepUp) [self bufferingSomeSecond];
    });
}

- (void)itemObserving {
    [_playerItemKVO safelyRemoveAllObservers];
    _playerItemKVO = [[QYCLA_ZFKVOController alloc] initWithTarget:_qyParm_playerItem];
    [_playerItemKVO safelyAddObserver:self
                           forKeyPath:kStatus
                              options:NSKeyValueObservingOptionNew
                              context:nil];
    [_playerItemKVO safelyAddObserver:self
                           forKeyPath:kPlaybackBufferEmpty
                              options:NSKeyValueObservingOptionNew
                              context:nil];
    [_playerItemKVO safelyAddObserver:self
                           forKeyPath:kPlaybackLikelyToKeepUp
                              options:NSKeyValueObservingOptionNew
                              context:nil];
    [_playerItemKVO safelyAddObserver:self
                           forKeyPath:kLoadedTimeRanges
                              options:NSKeyValueObservingOptionNew
                              context:nil];
    [_playerItemKVO safelyAddObserver:self
                           forKeyPath:kPresentationSize
                              options:NSKeyValueObservingOptionNew
                              context:nil];
    
    CMTime interval = CMTimeMakeWithSeconds(self.qyParm_timeRefreshInterval > 0 ? self.qyParm_timeRefreshInterval : 0.1, NSEC_PER_SEC);
    @weakify(self)
    _timeObserver = [self.player addPeriodicTimeObserverForInterval:interval queue:dispatch_get_main_queue() usingBlock:^(CMTime time) {
        @strongify(self)
        if (!self) return;
        NSArray *loadedRanges = self.qyParm_playerItem.seekableTimeRanges;
        if (CMTimeGetSeconds(time) > 0 && !self.qyParm_isReadyToPlay) {
            self.qyParm_isReadyToPlay = YES;
            self.qyParm_loadState = ZFPlayerLoadStatePlaythroughOK;
        }
        if (loadedRanges.count > 0) {
            if (self.qyParm_playerPlayTimeChanged) self.qyParm_playerPlayTimeChanged(self, self.currentTime, self.qyParm_totalTime);
        }
    }];
    
    _itemEndObserver = [[NSNotificationCenter defaultCenter] addObserverForName:AVPlayerItemDidPlayToEndTimeNotification object:self.qyParm_playerItem queue:[NSOperationQueue mainQueue] usingBlock:^(NSNotification * _Nonnull note) {
        @strongify(self)
        if (!self) return;
        self.qyParm_playState = ZFPlayerPlayStatePlayStopped;
        if (self.qyParm_playerDidToEnd) self.qyParm_playerDidToEnd(self);
    }];
}

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary<NSKeyValueChangeKey,id> *)change context:(void *)context {
    dispatch_async(dispatch_get_main_queue(), ^{
        if ([keyPath isEqualToString:kStatus]) {
            if (self.player.currentItem.status == AVPlayerItemStatusReadyToPlay) {
                if (self.qyParm_loadState == ZFPlayerLoadStatePrepare) {
                    if (self.qyParm_playerReadyToPlay) self.qyParm_playerReadyToPlay(self, self.qyParm_assetURL);
                }
                if (self.qyParm_seekTime) {
                    [self seekToTime:self.qyParm_seekTime completionHandler:nil];
                    self.qyParm_seekTime = 0;
                }
                if (self.isPlaying) [self play];
                self.player.muted = self.muted;
                NSArray *loadedRanges = self.qyParm_playerItem.seekableTimeRanges;
                if (loadedRanges.count > 0) {
                    /// Fix https://github.com/renzifeng/ZFPlayer/issues/475
                    if (self.qyParm_playerPlayTimeChanged) self.qyParm_playerPlayTimeChanged(self, self.currentTime, self.qyParm_totalTime);
                }
            } else if (self.player.currentItem.status == AVPlayerItemStatusFailed) {
                self.qyParm_playState = ZFPlayerPlayStatePlayFailed;
                NSError *error = self.player.currentItem.error;
                if (self.qyParm_playerPlayFailed) self.qyParm_playerPlayFailed(self, error);
            }
        } else if ([keyPath isEqualToString:kPlaybackBufferEmpty]) {
            if (self.qyParm_playerItem.playbackBufferEmpty) {
                self.qyParm_loadState = ZFPlayerLoadStateStalled;
                [self bufferingSomeSecond];
            }
        } else if ([keyPath isEqualToString:kPlaybackLikelyToKeepUp]) {
            if (self.qyParm_playerItem.playbackLikelyToKeepUp) {
                self.qyParm_loadState = ZFPlayerLoadStatePlayable;
                if (self.isPlaying) [self.player play];
            }
        } else if ([keyPath isEqualToString:kLoadedTimeRanges]) {
            NSTimeInterval qyParm_bufferTime = [self availableDuration];
            self->_qyParm_bufferTime = qyParm_bufferTime;
            if (self.qyParm_playerBufferTimeChanged) self.qyParm_playerBufferTimeChanged(self, qyParm_bufferTime);
        } else if ([keyPath isEqualToString:kPresentationSize]) {
            self->_qyParm_presentationSize = self.qyParm_playerItem.presentationSize;
            if (self.qyParm_presentationSizeChanged) {
                self.qyParm_presentationSizeChanged(self, self->_qyParm_presentationSize);
            }
        } else {
            [super observeValueForKeyPath:keyPath ofObject:object change:change context:context];
        }
    });
}


- (UIView *)view {
    if (!_view) {
        _view = [[ZFPlayerPresentView alloc] init];
    }
    return _view;
}

- (float)rate {
    return _rate == 0 ?1:_rate;
}

- (NSTimeInterval)qyParm_totalTime {
    NSTimeInterval sec = CMTimeGetSeconds(self.player.currentItem.duration);
    if (isnan(sec)) {
        return 0;
    }
    return sec;
}

- (NSTimeInterval)currentTime {
    NSTimeInterval sec = CMTimeGetSeconds(self.qyParm_playerItem.currentTime);
    if (isnan(sec) || sec < 0) {
        return 0;
    }
    return sec;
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
    if (self.player && fabsf(_player.rate) > 0.00001f) {
        self.player.rate = rate;
    }
}

- (void)setMuted:(BOOL)muted {
    _muted = muted;
    self.player.muted = muted;
}

- (void)setQyParm_scalingMode:(ZFPlayerScalingMode)qyParm_scalingMode {
    _qyParm_scalingMode = qyParm_scalingMode;
    ZFPlayerPresentView *presentView = (ZFPlayerPresentView *)self.view;
    switch (qyParm_scalingMode) {
        case ZFPlayerScalingModeNone:
            presentView.videoGravity = AVLayerVideoGravityResizeAspect;
            break;
        case ZFPlayerScalingModeAspectFit:
            presentView.videoGravity = AVLayerVideoGravityResizeAspect;
            break;
        case ZFPlayerScalingModeAspectFill:
            presentView.videoGravity = AVLayerVideoGravityResizeAspectFill;
            break;
        case ZFPlayerScalingModeFill:
            presentView.videoGravity = AVLayerVideoGravityResize;
            break;
        default:
            break;
    }
}

- (void)setVolume:(float)volume {
    _volume = MIN(MAX(0, volume), 1);
    self.player.volume = volume;
}

@end

