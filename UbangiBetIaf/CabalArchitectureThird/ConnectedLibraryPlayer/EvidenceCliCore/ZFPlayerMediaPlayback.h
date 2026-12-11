// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>
#import "QYCLA_ZFPlayerView.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, ZFPlayerPlaybackState) {
    ZFPlayerPlayStateUnknown,
    ZFPlayerPlayStatePlaying,
    ZFPlayerPlayStatePaused,
    ZFPlayerPlayStatePlayFailed,
    ZFPlayerPlayStatePlayStopped
};

typedef NS_OPTIONS(NSUInteger, ZFPlayerLoadState) {
    ZFPlayerLoadStateUnknown        = 0,
    ZFPlayerLoadStatePrepare        = 1 << 0,
    ZFPlayerLoadStatePlayable       = 1 << 1,
    ZFPlayerLoadStatePlaythroughOK  = 1 << 2, 
    ZFPlayerLoadStateStalled        = 1 << 3, 
};

typedef NS_ENUM(NSInteger, ZFPlayerScalingMode) {
    ZFPlayerScalingModeNone,       
    ZFPlayerScalingModeAspectFit,  
    ZFPlayerScalingModeAspectFill, 
    ZFPlayerScalingModeFill        
};

@protocol ZFPlayerMediaPlayback <NSObject>

@required
@property (nonatomic) QYCLA_ZFPlayerView *view;

@optional
@property (nonatomic) float volume;

@property (nonatomic, getter=isMuted) BOOL muted;

@property (nonatomic) float rate;

@property (nonatomic, readonly) NSTimeInterval currentTime;

@property (nonatomic, readonly) NSTimeInterval qyParm_totalTime;

@property (nonatomic, readonly) NSTimeInterval qyParm_bufferTime;

@property (nonatomic) NSTimeInterval qyParm_seekTime;

@property (nonatomic, readonly) BOOL isPlaying;

@property (nonatomic) ZFPlayerScalingMode qyParm_scalingMode;




@property (nonatomic, readonly) BOOL qyParm_isPreparedToPlay;

@property (nonatomic) BOOL qyParm_shouldAutoPlay;

@property (nonatomic) NSURL *qyParm_assetURL;

@property (nonatomic, readonly) CGSize qyParm_presentationSize;

@property (nonatomic, readonly) ZFPlayerPlaybackState qyParm_playState;

@property (nonatomic, readonly) ZFPlayerLoadState qyParm_loadState;


@property (nonatomic, copy, nullable) void(^qyParm_playerPrepareToPlay)(id<ZFPlayerMediaPlayback> asset, NSURL *qyParm_assetURL);

@property (nonatomic, copy, nullable) void(^qyParm_playerReadyToPlay)(id<ZFPlayerMediaPlayback> asset, NSURL *qyParm_assetURL);

@property (nonatomic, copy, nullable) void(^qyParm_playerPlayTimeChanged)(id<ZFPlayerMediaPlayback> asset, NSTimeInterval currentTime, NSTimeInterval duration);

@property (nonatomic, copy, nullable) void(^qyParm_playerBufferTimeChanged)(id<ZFPlayerMediaPlayback> asset, NSTimeInterval qyParm_bufferTime);

@property (nonatomic, copy, nullable) void(^qyParm_playerPlayStateChanged)(id<ZFPlayerMediaPlayback> asset, ZFPlayerPlaybackState qyParm_playState);

@property (nonatomic, copy, nullable) void(^qyParm_playerLoadStateChanged)(id<ZFPlayerMediaPlayback> asset, ZFPlayerLoadState qyParm_loadState);

@property (nonatomic, copy, nullable) void(^qyParm_playerPlayFailed)(id<ZFPlayerMediaPlayback> asset, id error);

@property (nonatomic, copy, nullable) void(^qyParm_playerDidToEnd)(id<ZFPlayerMediaPlayback> asset);

@property (nonatomic, copy, nullable) void(^qyParm_presentationSizeChanged)(id<ZFPlayerMediaPlayback> asset, CGSize size);


- (void)prepareToPlay;

- (void)reloadPlayer;

- (void)play;

- (void)pause;

- (void)replay;

- (void)stop;

- (UIImage *)thumbnailImageAtCurrentTime;

- (void)seekToTime:(NSTimeInterval)time completionHandler:(void (^ __nullable)(BOOL finished))completionHandler;

@end

NS_ASSUME_NONNULL_END
