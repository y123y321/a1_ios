// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFPlayerControlView.h"
#import <AVKit/AVKit.h>
#import <AVFoundation/AVFoundation.h>
#import "UIView+NewTT_ZFFrame.h"
#import "QYCLA_ZFSliderView.h"
#import "QYCLA_ZFUtilities.h"
#import "UIImageView+NewTT_ZFCache.h"
#import <MediaPlayer/MediaPlayer.h>
#import "QYCLA_ZFVolumeBrightnessView.h"
#import "QYCLA_ZFSmallFloatControlView.h"
#import "ZFPlayer.h"

@interface QYCLA_ZFPlayerControlView () <ZFSliderViewDelegate>
@property (nonatomic, strong) QYCLA_ZFPortraitControlView *qyParm_portraitControlView;
@property (nonatomic, strong) QYCLA_ZFLandScapeControlView *qyParm_landScapeControlView;
@property (nonatomic, strong) QYCLA_ZFSpeedLoadingView *qyParm_activity;
@property (nonatomic, strong) UIView *qyParm_fastView;
@property (nonatomic, strong) QYCLA_ZFSliderView *qyParm_fastProgressView;
@property (nonatomic, strong) UILabel *qyParm_fastTimeLabel;
@property (nonatomic, strong) UIImageView *qyParm_fastImageView;
@property (nonatomic, strong) UIButton *qyParm_failBtn;
@property (nonatomic, strong) QYCLA_ZFSliderView *bottomPgrogress;
@property (nonatomic, strong) UIImageView *qyParm_coverImageView;
@property (nonatomic, assign, getter=qyParm_isShowing) BOOL showing;
@property (nonatomic, assign, getter=isPlayEnd) BOOL qyParm_playeEnd;

@property (nonatomic, assign) BOOL qyParm_controlViewAppeared;

@property (nonatomic, assign) NSTimeInterval qyParm_sumTime;

@property (nonatomic, strong) dispatch_block_t qyParm_afterBlock;

@property (nonatomic, strong) QYCLA_ZFSmallFloatControlView *qyParm_floatControlView;

@property (nonatomic, strong) QYCLA_ZFVolumeBrightnessView *qyParm_volumeBrightnessView;

@property (nonatomic, strong) UIImageView *qyParm_bgImgView;

@property (nonatomic, strong) UIView *qyParm_effectView;

@end

@implementation QYCLA_ZFPlayerControlView
@synthesize player = _player;

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self addAllSubViews];
        self.qyParm_landScapeControlView.hidden = YES;
        self.qyParm_floatControlView.hidden = YES;
        self.qyParm_seekToPlay = YES;
        self.qyParm_effectViewShow = YES;
        self.qyParm_horizontalPanShowControlView = YES;
        self.qyParm_autoFadeTimeInterval = 0.25;
        self.qyParm_autoHiddenTimeInterval = 2.5;
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(qyParm_volumeChanged:)
                                                     name:@"AVSystemController_SystemVolumeDidChangeNotification"
                                                   object:nil];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat min_x = 0;
    CGFloat min_y = 0;
    CGFloat min_w = 0;
    CGFloat min_h = 0;
    CGFloat min_view_w = self.qyParm_zf_width;
    CGFloat min_view_h = self.qyParm_zf_height;
    
    min_w = min_view_w;
    min_h = min_view_h;
    self.qyParm_portraitControlView.frame = self.bounds;
    self.qyParm_landScapeControlView.frame = self.bounds;
    self.qyParm_floatControlView.frame = self.bounds;
    self.qyParm_coverImageView.frame = self.bounds;
    self.qyParm_bgImgView.frame = self.bounds;
    self.qyParm_effectView.frame = self.bounds;
    
    min_w = 80;
    min_h = 80;
    self.qyParm_activity.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_activity.qyParm_zf_centerX = self.qyParm_zf_centerX;
    self.qyParm_activity.qyParm_zf_centerY = self.qyParm_zf_centerY + 10;
    
    min_w = 150;
    min_h = 30;
    self.qyParm_failBtn.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_failBtn.center = self.center;
    
    min_w = 140;
    min_h = 80;
    self.qyParm_fastView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_fastView.center = self.center;
    
    min_w = 32;
    min_x = (self.qyParm_fastView.qyParm_zf_width - min_w) / 2;
    min_y = 5;
    min_h = 32;
    self.qyParm_fastImageView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 0;
    min_y = self.qyParm_fastImageView.qyParm_zf_bottom + 2;
    min_w = self.qyParm_fastView.qyParm_zf_width;
    min_h = 20;
    self.qyParm_fastTimeLabel.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 12;
    min_y = self.qyParm_fastTimeLabel.qyParm_zf_bottom + 5;
    min_w = self.qyParm_fastView.qyParm_zf_width - 2 * min_x;
    min_h = 10;
    self.qyParm_fastProgressView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 0;
    min_y = min_view_h - 1;
    min_w = min_view_w;
    min_h = 1;
    self.bottomPgrogress.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 0;
    min_y = iPhoneX ? 54 : 30;
    min_w = 170;
    min_h = 35;
    self.qyParm_volumeBrightnessView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_volumeBrightnessView.qyParm_zf_centerX = self.qyParm_zf_centerX;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self name:kHMD("AVSystemController_SystemVolumeDidChangeNotification") object:nil];

    [self cancelAutoFadeOutControlView];
}

- (void)addAllSubViews {
    [self addSubview:self.qyParm_portraitControlView];
    [self addSubview:self.qyParm_landScapeControlView];
    [self addSubview:self.qyParm_floatControlView];
    [self addSubview:self.qyParm_activity];
    [self addSubview:self.qyParm_failBtn];
    [self addSubview:self.qyParm_fastView];
    [self.qyParm_fastView addSubview:self.qyParm_fastImageView];
    [self.qyParm_fastView addSubview:self.qyParm_fastTimeLabel];
    [self.qyParm_fastView addSubview:self.qyParm_fastProgressView];
    [self addSubview:self.bottomPgrogress];
    [self addSubview:self.qyParm_volumeBrightnessView];
}

- (void)autoFadeOutControlView {
    self.qyParm_controlViewAppeared = YES;
    [self cancelAutoFadeOutControlView];
    @weakify(self)
    self.qyParm_afterBlock = dispatch_block_create(0, ^{
        @strongify(self)
        [self hideControlViewWithAnimated:YES];
    });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(self.qyParm_autoHiddenTimeInterval * NSEC_PER_SEC)), dispatch_get_main_queue(),self.qyParm_afterBlock);
}

- (void)cancelAutoFadeOutControlView {
    if (self.qyParm_afterBlock) {
        dispatch_block_cancel(self.qyParm_afterBlock);
        self.qyParm_afterBlock = nil;
    }
}

- (void)hideControlViewWithAnimated:(BOOL)animated {
    self.qyParm_controlViewAppeared = NO;
    if (self.qyParm_controlViewAppearedCallback) {
        self.qyParm_controlViewAppearedCallback(NO);
    }
    [UIView animateWithDuration:animated ? self.qyParm_autoFadeTimeInterval : 0 animations:^{
        if (self.player.qyParm_isFullScreen) {
            [self.qyParm_landScapeControlView hideControlView];
        } else {
            if (!self.player.qyParm_isSmallFloatViewShow) {
                [self.qyParm_portraitControlView hideControlView];
            }
        }
    } completion:^(BOOL finished) {
        self.bottomPgrogress.hidden = NO;
    }];
}

- (void)showControlViewWithAnimated:(BOOL)animated {
    self.qyParm_controlViewAppeared = YES;
    if (self.qyParm_controlViewAppearedCallback) {
        self.qyParm_controlViewAppearedCallback(YES);
    }
    [self autoFadeOutControlView];
    [UIView animateWithDuration:animated ? self.qyParm_autoFadeTimeInterval : 0 animations:^{
        if (self.player.qyParm_isFullScreen) {
            [self.qyParm_landScapeControlView showControlView];
        } else {
            if (!self.player.qyParm_isSmallFloatViewShow) {
                [self.qyParm_portraitControlView showControlView];
            }
        }
    } completion:^(BOOL finished) {
        self.bottomPgrogress.hidden = YES;
    }];
}

- (void)qyParm_volumeChanged:(NSNotification *)notification {
    float volume = [[[notification userInfo] objectForKey:kHMD("AVSystemController_AudioVolumeNotificationParameter")] floatValue];

    if (self.player.qyParm_isFullScreen) {
        [self.qyParm_volumeBrightnessView updateProgress:volume withVolumeBrightnessType:ZFVolumeBrightnessTypeVolume];
    } else {
        [self.qyParm_volumeBrightnessView addSystemVolumeView];
    }
}


- (void)resetControlView {
    [self.qyParm_portraitControlView resetControlView];
    [self.qyParm_landScapeControlView resetControlView];
    [self cancelAutoFadeOutControlView];
    self.bottomPgrogress.value = 0;
    self.bottomPgrogress.qyParm_bufferValue = 0;
    self.qyParm_floatControlView.hidden = YES;
    self.qyParm_failBtn.hidden = YES;
    self.qyParm_volumeBrightnessView.hidden = YES;
    self.qyParm_portraitControlView.hidden = self.player.qyParm_isFullScreen;
    self.qyParm_landScapeControlView.hidden = !self.player.qyParm_isFullScreen;
    if (self.qyParm_controlViewAppeared) {
        [self showControlViewWithAnimated:NO];
    } else {
        [self hideControlViewWithAnimated:NO];
    }
}

- (void)showTitle:(NSString *)title coverURLString:(NSString *)coverUrl qyParm_fullScreenMode:(ZFFullScreenMode)qyParm_fullScreenMode {
    UIImage *placeholder = [QYCLA_ZFUtilities imageWithColor:[UIColor colorWithRed:220/255.0 green:220/255.0 blue:220/255.0 alpha:1] size:self.qyParm_bgImgView.bounds.size];
    [self showTitle:title coverURLString:coverUrl placeholderImage:placeholder qyParm_fullScreenMode:qyParm_fullScreenMode];
}

- (void)showTitle:(NSString *)title coverURLString:(NSString *)coverUrl placeholderImage:(UIImage *)placeholder qyParm_fullScreenMode:(ZFFullScreenMode)qyParm_fullScreenMode {
    [self resetControlView];
    [self layoutIfNeeded];
    [self setNeedsDisplay];
    [self.qyParm_portraitControlView showTitle:title qyParm_fullScreenMode:qyParm_fullScreenMode];
    [self.qyParm_landScapeControlView showTitle:title qyParm_fullScreenMode:qyParm_fullScreenMode];
    [self.qyParm_coverImageView setImageWithURLString:coverUrl placeholder:placeholder];
    [self.qyParm_bgImgView setImageWithURLString:coverUrl placeholder:placeholder];
    if (self.qyParm_prepareShowControlView) {
        [self showControlViewWithAnimated:NO];
    } else {
        [self hideControlViewWithAnimated:NO];
    }
}

- (void)showTitle:(NSString *)title qyParm_coverImage:(UIImage *)image qyParm_fullScreenMode:(ZFFullScreenMode)qyParm_fullScreenMode {
    [self resetControlView];
    [self layoutIfNeeded];
    [self setNeedsDisplay];
    [self.qyParm_portraitControlView showTitle:title qyParm_fullScreenMode:qyParm_fullScreenMode];
    [self.qyParm_landScapeControlView showTitle:title qyParm_fullScreenMode:qyParm_fullScreenMode];
    self.qyParm_coverImageView.image = image;
    self.qyParm_bgImgView.image = image;
    if (self.qyParm_prepareShowControlView) {
        [self showControlViewWithAnimated:NO];
    } else {
        [self hideControlViewWithAnimated:NO];
    }
}


- (BOOL)gestureTriggerCondition:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl gestureType:(ZFPlayerGestureType)gestureType gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer touch:(nonnull UITouch *)touch {
    CGPoint point = [touch locationInView:self];
    if (self.player.qyParm_isSmallFloatViewShow && !self.player.qyParm_isFullScreen && gestureType != ZFPlayerGestureTypeSingleTap) {
        return NO;
    }
    if (self.player.qyParm_isFullScreen) {
        if (!self.qyParm_customDisablePanMovingDirection) {
            self.player.qyParm_disablePanMovingDirection = ZFPlayerDisablePanMovingDirectionNone;
        }
        return [self.qyParm_landScapeControlView shouldResponseGestureWithPoint:point withGestureType:gestureType touch:touch];
    } else {
        if (!self.qyParm_customDisablePanMovingDirection) {
            if (self.player.scrollView) {  
                self.player.qyParm_disablePanMovingDirection = ZFPlayerDisablePanMovingDirectionVertical;
            } else { 
                self.player.qyParm_disablePanMovingDirection = ZFPlayerDisablePanMovingDirectionNone;
            }
        }
        return [self.qyParm_portraitControlView shouldResponseGestureWithPoint:point withGestureType:gestureType touch:touch];
    }
}

- (void)gestureSingleTapped:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl {
    if (!self.player) return;
    if (self.player.qyParm_isSmallFloatViewShow && !self.player.qyParm_isFullScreen) {
        [self.player enterFullScreen:YES animated:YES];
    } else {
        if (self.qyParm_controlViewAppeared) {
            [self hideControlViewWithAnimated:YES];
        } else {
            [self hideControlViewWithAnimated:NO];
            [self showControlViewWithAnimated:YES];
        }
    }
}

- (void)gestureDoubleTapped:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl {
    if (self.player.qyParm_isFullScreen) {
        [self.qyParm_landScapeControlView playOrPause];
    } else {
        [self.qyParm_portraitControlView playOrPause];
    }
}

- (void)gestureBeganPan:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl qyParm_panDirection:(ZFPanDirection)direction qyParm_panLocation:(ZFPanLocation)location {
    if (direction == ZFPanDirectionH) {
        self.qyParm_sumTime = self.player.currentTime;
    }
}

- (void)gestureChangedPan:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl qyParm_panDirection:(ZFPanDirection)direction qyParm_panLocation:(ZFPanLocation)location withVelocity:(CGPoint)velocity {
    if (direction == ZFPanDirectionH) {
        self.qyParm_sumTime += velocity.x / 200;
        NSTimeInterval totalMovieDuration = self.player.qyParm_totalTime;
        if (totalMovieDuration == 0) return;
        if (self.qyParm_sumTime > totalMovieDuration) self.qyParm_sumTime = totalMovieDuration;
        if (self.qyParm_sumTime < 0) self.qyParm_sumTime = 0;
        BOOL style = NO;
        if (velocity.x > 0) style = YES;
        if (velocity.x < 0) style = NO;
        if (velocity.x == 0) return;
        [self sliderValueChangingValue:self.qyParm_sumTime/totalMovieDuration qyParm_isForward:style];
    } else if (direction == ZFPanDirectionV) {
        if (location == ZFPanLocationLeft) { 
            self.player.qyParm_brightness -= (velocity.y) / 10000;
            [self.qyParm_volumeBrightnessView updateProgress:self.player.qyParm_brightness withVolumeBrightnessType:ZFVolumeBrightnessTypeumeBrightness];
        } else if (location == ZFPanLocationRight) { 
            self.player.volume -= (velocity.y) / 10000;
            if (self.player.qyParm_isFullScreen) {
                [self.qyParm_volumeBrightnessView updateProgress:self.player.volume withVolumeBrightnessType:ZFVolumeBrightnessTypeVolume];
            }
        }
    }
}

- (void)gestureEndedPan:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl qyParm_panDirection:(ZFPanDirection)direction qyParm_panLocation:(ZFPanLocation)location {
    @weakify(self)
    if (direction == ZFPanDirectionH && self.qyParm_sumTime >= 0 && self.player.qyParm_totalTime > 0) {
        [self.player seekToTime:self.qyParm_sumTime completionHandler:^(BOOL finished) {
            @strongify(self)
            [self.qyParm_portraitControlView sliderChangeEnded];
            [self.qyParm_landScapeControlView sliderChangeEnded];
            if (self.qyParm_controlViewAppeared) {
                [self autoFadeOutControlView];
            }
        }];
        if (self.qyParm_seekToPlay) {
            [self.player.qyParm_currentPlayerManager play];
        }
        self.qyParm_sumTime = 0;
    }
}

- (void)gesturePinched:(QYCLA_ZFPlayerGestureControl *)qyParm_gestureControl scale:(float)scale {
    if (scale > 1) {
        self.player.qyParm_currentPlayerManager.qyParm_scalingMode = ZFPlayerScalingModeAspectFill;
    } else {
        self.player.qyParm_currentPlayerManager.qyParm_scalingMode = ZFPlayerScalingModeAspectFit;
    }
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer prepareToPlay:(NSURL *)qyParm_assetURL {
    [self hideControlViewWithAnimated:NO];
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer playStateChanged:(ZFPlayerPlaybackState)state {
    if (state == ZFPlayerPlayStatePlaying) {
        [self.qyParm_portraitControlView playBtnSelectedState:YES];
        [self.qyParm_landScapeControlView playBtnSelectedState:YES];
        self.qyParm_failBtn.hidden = YES;
        if (qyParm_videoPlayer.qyParm_currentPlayerManager.qyParm_loadState == ZFPlayerLoadStateStalled && !self.qyParm_prepareShowLoading) {
            [self.qyParm_activity startAnimating];
        } else if ((qyParm_videoPlayer.qyParm_currentPlayerManager.qyParm_loadState == ZFPlayerLoadStateStalled || qyParm_videoPlayer.qyParm_currentPlayerManager.qyParm_loadState == ZFPlayerLoadStatePrepare) && self.qyParm_prepareShowLoading) {
            [self.qyParm_activity startAnimating];
        }
    } else if (state == ZFPlayerPlayStatePaused) {
        [self.qyParm_portraitControlView playBtnSelectedState:NO];
        [self.qyParm_landScapeControlView playBtnSelectedState:NO];
        [self.qyParm_activity stopAnimating];
        self.qyParm_failBtn.hidden = YES;
    } else if (state == ZFPlayerPlayStatePlayFailed) {
        self.qyParm_failBtn.hidden = NO;
        [self.qyParm_activity stopAnimating];
    }
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer loadStateChanged:(ZFPlayerLoadState)state {
    if (state == ZFPlayerLoadStatePrepare) {
        self.qyParm_coverImageView.hidden = NO;
        [self.qyParm_portraitControlView playBtnSelectedState:qyParm_videoPlayer.qyParm_currentPlayerManager.qyParm_shouldAutoPlay];
        [self.qyParm_landScapeControlView playBtnSelectedState:qyParm_videoPlayer.qyParm_currentPlayerManager.qyParm_shouldAutoPlay];
    } else if (state == ZFPlayerLoadStatePlaythroughOK || state == ZFPlayerLoadStatePlayable) {
        self.qyParm_coverImageView.hidden = YES;
        if (self.qyParm_effectViewShow) {
            self.qyParm_effectView.hidden = NO;
        } else {
            self.qyParm_effectView.hidden = YES;
            self.player.qyParm_currentPlayerManager.view.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.9];
        }
    }
    if (state == ZFPlayerLoadStateStalled && qyParm_videoPlayer.qyParm_currentPlayerManager.isPlaying && !self.qyParm_prepareShowLoading) {
        [self.qyParm_activity startAnimating];
    } else if ((state == ZFPlayerLoadStateStalled || state == ZFPlayerLoadStatePrepare) && qyParm_videoPlayer.qyParm_currentPlayerManager.isPlaying && self.qyParm_prepareShowLoading) {
        [self.qyParm_activity startAnimating];
    } else {
        [self.qyParm_activity stopAnimating];
    }
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer currentTime:(NSTimeInterval)currentTime qyParm_totalTime:(NSTimeInterval)qyParm_totalTime {
    [self.qyParm_portraitControlView qyParm_videoPlayer:qyParm_videoPlayer currentTime:currentTime qyParm_totalTime:qyParm_totalTime];
    [self.qyParm_landScapeControlView qyParm_videoPlayer:qyParm_videoPlayer currentTime:currentTime qyParm_totalTime:qyParm_totalTime];
    self.bottomPgrogress.value = qyParm_videoPlayer.progress;
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_bufferTime:(NSTimeInterval)qyParm_bufferTime {
    [self.qyParm_portraitControlView qyParm_videoPlayer:qyParm_videoPlayer qyParm_bufferTime:qyParm_bufferTime];
    [self.qyParm_landScapeControlView qyParm_videoPlayer:qyParm_videoPlayer qyParm_bufferTime:qyParm_bufferTime];
    self.bottomPgrogress.qyParm_bufferValue = qyParm_videoPlayer.qyParm_bufferProgress;
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_presentationSizeChanged:(CGSize)size {
    [self.qyParm_landScapeControlView qyParm_videoPlayer:qyParm_videoPlayer qyParm_presentationSizeChanged:size];
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_orientationWillChange:(QYCLA_ZFOrientationObserver *)qyParm_observer {
    self.qyParm_portraitControlView.hidden = qyParm_observer.qyParm_isFullScreen;
    self.qyParm_landScapeControlView.hidden = !qyParm_observer.qyParm_isFullScreen;
    if (qyParm_videoPlayer.qyParm_isSmallFloatViewShow) {
        self.qyParm_floatControlView.hidden = qyParm_observer.qyParm_isFullScreen;
        self.qyParm_portraitControlView.hidden = YES;
        if (qyParm_observer.qyParm_isFullScreen) {
            self.qyParm_controlViewAppeared = NO;
            [self cancelAutoFadeOutControlView];
        }
    }
    if (self.qyParm_controlViewAppeared) {
        [self showControlViewWithAnimated:NO];
    } else {
        [self hideControlViewWithAnimated:NO];
    }
    
    if (qyParm_observer.qyParm_isFullScreen) {
        [self.qyParm_volumeBrightnessView removeSystemVolumeView];
    } else {
        [self.qyParm_volumeBrightnessView addSystemVolumeView];
    }
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_orientationDidChanged:(QYCLA_ZFOrientationObserver *)qyParm_observer {
    if (self.qyParm_controlViewAppeared) {
        [self showControlViewWithAnimated:NO];
    } else {
        [self hideControlViewWithAnimated:NO];
    }
}

- (void)lockedVideoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_lockedScreen:(BOOL)locked {
    [self showControlViewWithAnimated:YES];
}

- (void)playerDidAppearInScrollView:(QYCLA_ZFPlayerController *)qyParm_videoPlayer {
    if (!self.player.qyParm_stopWhileNotVisible && !qyParm_videoPlayer.qyParm_isFullScreen) {
        self.qyParm_floatControlView.hidden = YES;
        self.qyParm_portraitControlView.hidden = NO;
    }
}

- (void)playerDidDisappearInScrollView:(QYCLA_ZFPlayerController *)qyParm_videoPlayer {
    if (!self.player.qyParm_stopWhileNotVisible && !qyParm_videoPlayer.qyParm_isFullScreen) {
        self.qyParm_floatControlView.hidden = NO;
        self.qyParm_portraitControlView.hidden = YES;
    }
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer floatViewShow:(BOOL)show {
    self.qyParm_floatControlView.hidden = !show;
    self.qyParm_portraitControlView.hidden = show;
}


- (void)sliderValueChangingValue:(CGFloat)value qyParm_isForward:(BOOL)forward {
    if (self.qyParm_horizontalPanShowControlView) {
        [self showControlViewWithAnimated:NO];
        [self cancelAutoFadeOutControlView];
    }
    
    self.qyParm_fastProgressView.value = value;
    self.qyParm_fastView.hidden = NO;
    self.qyParm_fastView.alpha = 1;
    if (forward) {
        self.qyParm_fastImageView.image = ZFPlayer_Image(kHMD("ZFPlayer_fast_forward"));

    } else {
        self.qyParm_fastImageView.image = ZFPlayer_Image(kHMD("ZFPlayer_fast_backward"));

    }
    NSString *draggedTime = [QYCLA_ZFUtilities convertTimeSecond:self.player.qyParm_totalTime*value];
    NSString *qyParm_totalTime = [QYCLA_ZFUtilities convertTimeSecond:self.player.qyParm_totalTime];
    self.qyParm_fastTimeLabel.text = [NSString stringWithFormat:@"%@ / %@",draggedTime,qyParm_totalTime];
    [self.qyParm_portraitControlView qyParm_sliderValueChanged:value currentTimeString:draggedTime];
    [self.qyParm_landScapeControlView qyParm_sliderValueChanged:value currentTimeString:draggedTime];

    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(hideFastView) object:nil];
    [self performSelector:@selector(hideFastView) withObject:nil afterDelay:0.1];
    
    if (self.qyParm_fastViewAnimated) {
        [UIView animateWithDuration:0.4 animations:^{
            self.qyParm_fastView.transform = CGAffineTransformMakeTranslation(forward?8:-8, 0);
        }];
    }
}

- (void)hideFastView {
    [UIView animateWithDuration:0.4 animations:^{
        self.qyParm_fastView.transform = CGAffineTransformIdentity;
        self.qyParm_fastView.alpha = 0;
    } completion:^(BOOL finished) {
        self.qyParm_fastView.hidden = YES;
    }];
}

- (void)failBtnClick:(UIButton *)sender {
    [self.player.qyParm_currentPlayerManager reloadPlayer];
}


- (void)setPlayer:(QYCLA_ZFPlayerController *)player {
    _player = player;
    self.qyParm_landScapeControlView.player = player;
    self.qyParm_portraitControlView.player = player;
    [player.qyParm_currentPlayerManager.view insertSubview:self.qyParm_bgImgView atIndex:0];
    [self.qyParm_bgImgView addSubview:self.qyParm_effectView];
    [player.qyParm_currentPlayerManager.view insertSubview:self.qyParm_coverImageView atIndex:1];
    self.qyParm_coverImageView.frame = player.qyParm_currentPlayerManager.view.bounds;
    self.qyParm_coverImageView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.qyParm_bgImgView.frame = player.qyParm_currentPlayerManager.view.bounds;
    self.qyParm_bgImgView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.qyParm_effectView.frame = self.qyParm_bgImgView.bounds;
    self.qyParm_coverImageView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
}

- (void)setQyParm_seekToPlay:(BOOL)qyParm_seekToPlay {
    _qyParm_seekToPlay = qyParm_seekToPlay;
    self.qyParm_portraitControlView.qyParm_seekToPlay = qyParm_seekToPlay;
    self.qyParm_landScapeControlView.qyParm_seekToPlay = qyParm_seekToPlay;
}

- (void)setQyParm_effectViewShow:(BOOL)qyParm_effectViewShow {
    _qyParm_effectViewShow = qyParm_effectViewShow;
    if (qyParm_effectViewShow) {
        self.qyParm_bgImgView.hidden = NO;
    } else {
        self.qyParm_bgImgView.hidden = YES;
    }
}


- (UIImageView *)qyParm_bgImgView {
    if (!_qyParm_bgImgView) {
        _qyParm_bgImgView = [[UIImageView alloc] init];
        _qyParm_bgImgView.userInteractionEnabled = YES;
    }
    return _qyParm_bgImgView;
}

- (UIView *)qyParm_effectView {
    if (!_qyParm_effectView) {
        if (@available(iOS 8.0, *)) {
            UIBlurEffect *qyParm_effect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleDark];
            _qyParm_effectView = [[UIVisualEffectView alloc] initWithEffect:qyParm_effect];
        } else {
            UIToolbar *qyParm_effectView = [[UIToolbar alloc] init];
            qyParm_effectView.barStyle = UIBarStyleBlackTranslucent;
            _qyParm_effectView = qyParm_effectView;
        }
    }
    return _qyParm_effectView;
}

- (QYCLA_ZFPortraitControlView *)qyParm_portraitControlView {
    if (!_qyParm_portraitControlView) {
        @weakify(self)
        _qyParm_portraitControlView = [[QYCLA_ZFPortraitControlView alloc] init];
        _qyParm_portraitControlView.qyParm_sliderValueChanging = ^(CGFloat value, BOOL forward) {
            @strongify(self)
            [self cancelAutoFadeOutControlView];
        };
        _qyParm_portraitControlView.qyParm_sliderValueChanged = ^(CGFloat value) {
            @strongify(self)
            [self autoFadeOutControlView];
        };
    }
    return _qyParm_portraitControlView;
}

- (QYCLA_ZFLandScapeControlView *)qyParm_landScapeControlView {
    if (!_qyParm_landScapeControlView) {
        @weakify(self)
        _qyParm_landScapeControlView = [[QYCLA_ZFLandScapeControlView alloc] init];
        _qyParm_landScapeControlView.qyParm_sliderValueChanging = ^(CGFloat value, BOOL forward) {
            @strongify(self)
            [self cancelAutoFadeOutControlView];
        };
        _qyParm_landScapeControlView.qyParm_sliderValueChanged = ^(CGFloat value) {
            @strongify(self)
            [self autoFadeOutControlView];
        };
    }
    return _qyParm_landScapeControlView;
}

- (QYCLA_ZFSpeedLoadingView *)qyParm_activity {
    if (!_qyParm_activity) {
        _qyParm_activity = [[QYCLA_ZFSpeedLoadingView alloc] init];
    }
    return _qyParm_activity;
}

- (UIView *)qyParm_fastView {
    if (!_qyParm_fastView) {
        _qyParm_fastView = [[UIView alloc] init];
        _qyParm_fastView.backgroundColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:0.7];
        _qyParm_fastView.layer.cornerRadius = 4;
        _qyParm_fastView.layer.masksToBounds = YES;
        _qyParm_fastView.hidden = YES;
    }
    return _qyParm_fastView;
}

- (UIImageView *)qyParm_fastImageView {
    if (!_qyParm_fastImageView) {
        _qyParm_fastImageView = [[UIImageView alloc] init];
    }
    return _qyParm_fastImageView;
}

- (UILabel *)qyParm_fastTimeLabel {
    if (!_qyParm_fastTimeLabel) {
        _qyParm_fastTimeLabel = [[UILabel alloc] init];
        _qyParm_fastTimeLabel.textColor = [UIColor whiteColor];
        _qyParm_fastTimeLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_fastTimeLabel.font = [UIFont systemFontOfSize:14.0];
        _qyParm_fastTimeLabel.adjustsFontSizeToFitWidth = YES;
    }
    return _qyParm_fastTimeLabel;
}

- (QYCLA_ZFSliderView *)qyParm_fastProgressView {
    if (!_qyParm_fastProgressView) {
        _qyParm_fastProgressView = [[QYCLA_ZFSliderView alloc] init];
        _qyParm_fastProgressView.maximumTrackTintColor = [[UIColor lightGrayColor] colorWithAlphaComponent:0.4];
        _qyParm_fastProgressView.minimumTrackTintColor = [UIColor whiteColor];
        _qyParm_fastProgressView.qyParm_sliderHeight = 2;
        _qyParm_fastProgressView.qyParm_isHideSliderBlock = NO;
    }
    return _qyParm_fastProgressView;
}

- (UIButton *)qyParm_failBtn {
    if (!_qyParm_failBtn) {
        _qyParm_failBtn = [UIButton buttonWithType:UIButtonTypeSystem];
        [_qyParm_failBtn setTitle:@"加载失败,点击重试" forState:UIControlStateNormal];
        [_qyParm_failBtn addTarget:self action:@selector(failBtnClick:) forControlEvents:UIControlEventTouchUpInside];
        [_qyParm_failBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _qyParm_failBtn.titleLabel.font = [UIFont systemFontOfSize:14.0];
        _qyParm_failBtn.backgroundColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:0.7];
        _qyParm_failBtn.hidden = YES;
    }
    return _qyParm_failBtn;
}

- (QYCLA_ZFSliderView *)bottomPgrogress {
    if (!_bottomPgrogress) {
        _bottomPgrogress = [[QYCLA_ZFSliderView alloc] init];
        _bottomPgrogress.maximumTrackTintColor = [UIColor clearColor];
        _bottomPgrogress.minimumTrackTintColor = [UIColor whiteColor];
        _bottomPgrogress.bufferTrackTintColor  = [UIColor colorWithRed:1 green:1 blue:1 alpha:0.5];
        _bottomPgrogress.qyParm_sliderHeight = 1;
        _bottomPgrogress.qyParm_isHideSliderBlock = NO;
    }
    return _bottomPgrogress;
}

- (UIImageView *)qyParm_coverImageView {
    if (!_qyParm_coverImageView) {
        _qyParm_coverImageView = [[UIImageView alloc] init];
        _qyParm_coverImageView.userInteractionEnabled = YES;
        _qyParm_coverImageView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _qyParm_coverImageView;
}

- (QYCLA_ZFSmallFloatControlView *)qyParm_floatControlView {
    if (!_qyParm_floatControlView) {
        _qyParm_floatControlView = [[QYCLA_ZFSmallFloatControlView alloc] init];
        @weakify(self)
        _qyParm_floatControlView.qyParm_closeClickCallback = ^{
            @strongify(self)
            if (self.player.qyParm_containerType == ZFPlayerContainerTypeCell) {
                [self.player stopCurrentPlayingCell];
            } else if (self.player.qyParm_containerType == ZFPlayerContainerTypeView) {
                [self.player stopCurrentPlayingView];
            }
            [self resetControlView];
        };
    }
    return _qyParm_floatControlView;
}

- (QYCLA_ZFVolumeBrightnessView *)qyParm_volumeBrightnessView {
    if (!_qyParm_volumeBrightnessView) {
        _qyParm_volumeBrightnessView = [[QYCLA_ZFVolumeBrightnessView alloc] init];
        _qyParm_volumeBrightnessView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.7];
    }
    return _qyParm_volumeBrightnessView;
}

- (void)setQyParm_backBtnClickCallback:(void (^)(void))qyParm_backBtnClickCallback {
    _qyParm_backBtnClickCallback = [qyParm_backBtnClickCallback copy];
    self.qyParm_landScapeControlView.qyParm_backBtnClickCallback = _qyParm_backBtnClickCallback;
}

@end
