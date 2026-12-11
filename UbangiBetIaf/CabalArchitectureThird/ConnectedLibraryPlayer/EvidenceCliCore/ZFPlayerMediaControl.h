// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>
#import "ZFPlayerMediaPlayback.h"
#import "QYCLA_ZFOrientationObserver.h"
#import "QYCLA_ZFPlayerGestureControl.h"
#import "QYCLA_ZFReachabilityManager.h"
@class QYCLA_ZFPlayerController;

NS_ASSUME_NONNULL_BEGIN

@protocol ZFPlayerMediaControl <NSObject>

@required
@property (nonatomic, weak) QYCLA_ZFPlayerController *player;

@optional


- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer prepareToPlay:(NSURL *)qyParm_assetURL;

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer playStateChanged:(ZFPlayerPlaybackState)state;

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer loadStateChanged:(ZFPlayerLoadState)state;





- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer
        currentTime:(NSTimeInterval)currentTime
          qyParm_totalTime:(NSTimeInterval)qyParm_totalTime;




- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer
         qyParm_bufferTime:(NSTimeInterval)qyParm_bufferTime;




- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer
       draggingTime:(NSTimeInterval)qyParm_seekTime
          qyParm_totalTime:(NSTimeInterval)qyParm_totalTime;




- (void)videoPlayerPlayEnd:(QYCLA_ZFPlayerController *)qyParm_videoPlayer;




- (void)videoPlayerPlayFailed:(QYCLA_ZFPlayerController *)qyParm_videoPlayer error:(id)error;





- (void)lockedVideoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_lockedScreen:(BOOL)locked;





- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_orientationWillChange:(QYCLA_ZFOrientationObserver *)qyParm_observer;




- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_orientationDidChanged:(QYCLA_ZFOrientationObserver *)qyParm_observer;





- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer reachabilityChanged:(ZFReachabilityStatus)status;





- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_presentationSizeChanged:(CGSize)size;





- (BOOL)gestureTriggerCondition:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl
                    gestureType:(ZFPlayerGestureType)gestureType
              gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer
                          touch:(UITouch *)touch;




- (void)gestureSingleTapped:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl;




- (void)gestureDoubleTapped:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl;




- (void)gestureBeganPan:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl
           qyParm_panDirection:(ZFPanDirection)direction
            qyParm_panLocation:(ZFPanLocation)location;




- (void)gestureChangedPan:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl
             qyParm_panDirection:(ZFPanDirection)direction
              qyParm_panLocation:(ZFPanLocation)location
             withVelocity:(CGPoint)velocity;




- (void)gestureEndedPan:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl
           qyParm_panDirection:(ZFPanDirection)direction
            qyParm_panLocation:(ZFPanLocation)location;




- (void)gesturePinched:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl
                 scale:(float)scale;





- (void)playerWillAppearInScrollView:(QYCLA_ZFPlayerController *)qyParm_videoPlayer;




- (void)playerDidAppearInScrollView:(QYCLA_ZFPlayerController *)qyParm_videoPlayer;




- (void)playerWillDisappearInScrollView:(QYCLA_ZFPlayerController *)qyParm_videoPlayer;




- (void)playerDidDisappearInScrollView:(QYCLA_ZFPlayerController *)qyParm_videoPlayer;




- (void)playerAppearingInScrollView:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_playerApperaPercent:(CGFloat)qyParm_playerApperaPercent;




- (void)playerDisappearingInScrollView:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_playerDisapperaPercent:(CGFloat)qyParm_playerDisapperaPercent;




- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer floatViewShow:(BOOL)show;

@end

NS_ASSUME_NONNULL_END

