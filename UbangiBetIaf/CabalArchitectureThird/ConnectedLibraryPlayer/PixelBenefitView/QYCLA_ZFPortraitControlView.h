// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>
#import "QYCLA_ZFPlayerController.h"
#import "QYCLA_ZFSliderView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ZFPortraitControlView : UIView

@property (nonatomic, strong, readonly) UIView *bottomToolView;

@property (nonatomic, strong, readonly) UIView *qyParm_topToolView;

@property (nonatomic, strong, readonly) UILabel *titleLabel;

@property (nonatomic, strong, readonly) UIButton *qyParm_playOrPauseBtn;

@property (nonatomic, strong, readonly) UILabel *qyParm_currentTimeLabel;

@property (nonatomic, strong, readonly) QYCLA_ZFSliderView *qyParm_slider;

@property (nonatomic, strong, readonly) UILabel *qyParm_totalTimeLabel;

@property (nonatomic, strong, readonly) UIButton *qyParm_fullScreenBtn;

@property (nonatomic, weak) QYCLA_ZFPlayerController *player;

@property (nonatomic, copy, nullable) void(^qyParm_sliderValueChanging)(CGFloat value,BOOL forward);

@property (nonatomic, copy, nullable) void(^qyParm_sliderValueChanged)(CGFloat value);

@property (nonatomic, assign) BOOL qyParm_seekToPlay;

- (void)resetControlView;

- (void)showControlView;

- (void)hideControlView;

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer currentTime:(NSTimeInterval)currentTime qyParm_totalTime:(NSTimeInterval)qyParm_totalTime;

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_bufferTime:(NSTimeInterval)qyParm_bufferTime;

- (BOOL)shouldResponseGestureWithPoint:(CGPoint)point withGestureType:(ZFPlayerGestureType)type touch:(nonnull UITouch *)touch;

- (void)showTitle:(NSString *_Nullable)title qyParm_fullScreenMode:(ZFFullScreenMode)qyParm_fullScreenMode;

- (void)playOrPause;

- (void)playBtnSelectedState:(BOOL)selected;

- (void)qyParm_sliderValueChanged:(CGFloat)value currentTimeString:(NSString *)qyParm_timeString;

- (void)sliderChangeEnded;

@end

NS_ASSUME_NONNULL_END
