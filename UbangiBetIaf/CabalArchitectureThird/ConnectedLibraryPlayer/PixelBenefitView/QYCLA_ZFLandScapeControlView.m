// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFLandScapeControlView.h"
#import "UIView+NewTT_ZFFrame.h"
#import "QYCLA_ZFUtilities.h"
#import "ZFPlayer.h"

@interface QYCLA_ZFLandScapeControlView () <ZFSliderViewDelegate>
@property (nonatomic, strong) UIView *qyParm_topToolView;
@property (nonatomic, strong) UIButton *qyParm_backBtn;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIView *bottomToolView;
@property (nonatomic, strong) UIButton *qyParm_playOrPauseBtn;
@property (nonatomic, strong) UILabel *qyParm_currentTimeLabel;
@property (nonatomic, strong) QYCLA_ZFSliderView *qyParm_slider;
@property (nonatomic, strong) UILabel *qyParm_totalTimeLabel;
@property (nonatomic, strong) UIButton *qyParm_lockBtn;

@property (nonatomic, assign) BOOL qyParm_isShow;

@end

@implementation QYCLA_ZFLandScapeControlView

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self name:UIApplicationDidChangeStatusBarFrameNotification object:nil];
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self addSubview:self.qyParm_topToolView];
        [self.qyParm_topToolView addSubview:self.qyParm_backBtn];
        [self.qyParm_topToolView addSubview:self.titleLabel];
        [self addSubview:self.bottomToolView];
        [self.bottomToolView addSubview:self.qyParm_playOrPauseBtn];
        [self.bottomToolView addSubview:self.qyParm_currentTimeLabel];
        
        [self.bottomToolView addSubview:self.qyParm_slider];
        [self.bottomToolView addSubview:self.qyParm_totalTimeLabel];
        [self addSubview:self.qyParm_lockBtn];
        
        [self makeSubViewsAction];
        [self resetControlView];
        
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(layOutControllerViews) name:UIApplicationDidChangeStatusBarFrameNotification object:nil];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat min_x = 0;
    CGFloat min_y = 0;
    CGFloat min_w = 0;
    CGFloat min_h = 0;
    CGFloat min_view_w = self.bounds.size.width;
    CGFloat min_view_h = self.bounds.size.height;
    
    CGFloat min_margin = 9; 
    
    min_x = 0;
    min_y = 0;
    min_w = min_view_w;
    min_h = iPhoneX ? 110 : 80;
    self.qyParm_topToolView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = (iPhoneX && self.player.qyParm_orientationObserver.qyParm_fullScreenMode == ZFFullScreenModeLandscape) ? 44: 15;
    min_y = (iPhoneX && self.player.qyParm_orientationObserver.qyParm_fullScreenMode == ZFFullScreenModeLandscape) ? 15: (iPhoneX ? 40 : 20);
    min_w = 40;
    min_h = 40;
    self.qyParm_backBtn.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = self.qyParm_backBtn.qyParm_zf_right + 5;
    min_y = 0;
    min_w = min_view_w - min_x - 15 ;
    min_h = 30;
    self.titleLabel.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.titleLabel.qyParm_zf_centerY = self.qyParm_backBtn.qyParm_zf_centerY;
    
    min_h = 73;
    min_h = iPhoneX ? 100 : 73;
    min_x = 0;
    min_y = min_view_h - min_h;
    min_w = min_view_w;
    self.bottomToolView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = (iPhoneX && self.player.qyParm_orientationObserver.qyParm_fullScreenMode == ZFFullScreenModeLandscape) ? 44: 15;
    min_y = 32;
    min_w = 30;
    min_h = 30;
    self.qyParm_playOrPauseBtn.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = self.qyParm_playOrPauseBtn.qyParm_zf_right + 4;
    min_y = 0;
    min_w = 62;
    min_h = 30;
    self.qyParm_currentTimeLabel.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_currentTimeLabel.qyParm_zf_centerY = self.qyParm_playOrPauseBtn.qyParm_zf_centerY;
    
    min_w = 62;
    min_x = self.bottomToolView.qyParm_zf_width - min_w - ((iPhoneX && self.player.qyParm_orientationObserver.qyParm_fullScreenMode == ZFFullScreenModeLandscape) ? 44: min_margin);
    min_y = 0;
    min_h = 30;
    self.qyParm_totalTimeLabel.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_totalTimeLabel.qyParm_zf_centerY = self.qyParm_playOrPauseBtn.qyParm_zf_centerY;
    
    min_x = self.qyParm_currentTimeLabel.qyParm_zf_right + 4;
    min_y = 0;
    min_w = self.qyParm_totalTimeLabel.qyParm_zf_left - min_x - 4;
    min_h = 30;
    self.qyParm_slider.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_slider.qyParm_zf_centerY = self.qyParm_playOrPauseBtn.qyParm_zf_centerY;
    
    min_x = (iPhoneX && self.player.qyParm_orientationObserver.qyParm_fullScreenMode == ZFFullScreenModeLandscape) ? 50: 18;
    min_y = 0;
    min_w = 40;
    min_h = 40;
    self.qyParm_lockBtn.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_lockBtn.qyParm_zf_centerY = self.qyParm_zf_centerY;
    
    if (!self.qyParm_isShow) {
        self.qyParm_topToolView.qyParm_zf_y = -self.qyParm_topToolView.qyParm_zf_height;
        self.bottomToolView.qyParm_zf_y = self.qyParm_zf_height;
    } else {
        if (self.player.isLockedScreen) {
            self.qyParm_topToolView.qyParm_zf_y = -self.qyParm_topToolView.qyParm_zf_height;
            self.bottomToolView.qyParm_zf_y = self.qyParm_zf_height;
        } else {
            self.qyParm_topToolView.qyParm_zf_y = 0;
            self.bottomToolView.qyParm_zf_y = self.qyParm_zf_height - self.bottomToolView.qyParm_zf_height;
        }
    }
}

- (void)makeSubViewsAction {
    [self.qyParm_backBtn addTarget:self action:@selector(backBtnClickAction:) forControlEvents:UIControlEventTouchUpInside];
    [self.qyParm_playOrPauseBtn addTarget:self action:@selector(playPauseButtonClickAction:) forControlEvents:UIControlEventTouchUpInside];
    [self.qyParm_lockBtn addTarget:self action:@selector(lockButtonClickAction:) forControlEvents:UIControlEventTouchUpInside];
}

- (void)layOutControllerViews {
    [self layoutIfNeeded];
    [self setNeedsLayout];
}


- (void)sliderTouchBegan:(float)value {
    self.qyParm_slider.qyParm_isdragging = YES;
}

- (void)sliderTouchEnded:(float)value {
    if (self.player.qyParm_totalTime > 0) {
        @weakify(self)
        [self.player seekToTime:self.player.qyParm_totalTime*value completionHandler:^(BOOL finished) {
            @strongify(self)
            if (finished) {
                self.qyParm_slider.qyParm_isdragging = NO;
            }
        }];
        if (self.qyParm_seekToPlay) {
            [self.player.qyParm_currentPlayerManager play];
        }
    } else {
        self.qyParm_slider.qyParm_isdragging = NO;
    }
    if (self.qyParm_sliderValueChanged) self.qyParm_sliderValueChanged(value);
}

- (void)qyParm_sliderValueChanged:(float)value {
    if (self.player.qyParm_totalTime == 0) {
        self.qyParm_slider.value = 0;
        return;
    }
    self.qyParm_slider.qyParm_isdragging = YES;
    NSString *currentTimeString = [QYCLA_ZFUtilities convertTimeSecond:self.player.qyParm_totalTime*value];
    self.qyParm_currentTimeLabel.text = currentTimeString;
    if (self.qyParm_sliderValueChanging) self.qyParm_sliderValueChanging(value,self.qyParm_slider.qyParm_isForward);
}

- (void)sliderTapped:(float)value {
    if (self.player.qyParm_totalTime > 0) {
        self.qyParm_slider.qyParm_isdragging = YES;
        @weakify(self)
        [self.player seekToTime:self.player.qyParm_totalTime*value completionHandler:^(BOOL finished) {
            @strongify(self)
            if (finished) {
                self.qyParm_slider.qyParm_isdragging = NO;
                [self.player.qyParm_currentPlayerManager play];
            }
        }];
    } else {
        self.qyParm_slider.qyParm_isdragging = NO;
        self.qyParm_slider.value = 0;
    }
}


- (void)resetControlView {
    self.qyParm_slider.value                = 0;
    self.qyParm_slider.qyParm_bufferValue          = 0;
    self.qyParm_currentTimeLabel.text       = kHMD("00:00");

    self.qyParm_totalTimeLabel.text         = kHMD("00:00");

    self.backgroundColor             = [UIColor clearColor];
    self.qyParm_playOrPauseBtn.selected     = YES;
    self.titleLabel.text             = @"";

    self.qyParm_topToolView.alpha           = 1;
    self.bottomToolView.alpha        = 1;
    self.qyParm_isShow                      = NO;
}

- (void)showControlView {
    self.qyParm_lockBtn.alpha               = 1;
    self.qyParm_isShow                      = YES;
    if (self.player.isLockedScreen) {
        self.qyParm_topToolView.qyParm_zf_y        = -self.qyParm_topToolView.qyParm_zf_height;
        self.bottomToolView.qyParm_zf_y     = self.qyParm_zf_height;
    } else {
        self.qyParm_topToolView.qyParm_zf_y        = 0;
        self.bottomToolView.qyParm_zf_y     = self.qyParm_zf_height - self.bottomToolView.qyParm_zf_height;
    }
    self.qyParm_lockBtn.qyParm_zf_left             = iPhoneX ? 50: 18;
    self.player.qyParm_statusBarHidden      = NO;
    if (self.player.isLockedScreen) {
        self.qyParm_topToolView.alpha       = 0;
        self.bottomToolView.alpha    = 0;
    } else {
        self.qyParm_topToolView.alpha       = 1;
        self.bottomToolView.alpha    = 1;
    }
}

- (void)hideControlView {
    self.qyParm_isShow                      = NO;
    self.qyParm_topToolView.qyParm_zf_y            = -self.qyParm_topToolView.qyParm_zf_height;
    self.bottomToolView.qyParm_zf_y         = self.qyParm_zf_height;
    self.qyParm_lockBtn.qyParm_zf_left             = iPhoneX ? -82: -47;
    self.player.qyParm_statusBarHidden      = YES;
    self.qyParm_topToolView.alpha           = 0;
    self.bottomToolView.alpha        = 0;
    self.qyParm_lockBtn.alpha               = 0;
}

- (BOOL)shouldResponseGestureWithPoint:(CGPoint)point withGestureType:(ZFPlayerGestureType)type touch:(nonnull UITouch *)touch {
    CGRect sliderRect = [self.bottomToolView convertRect:self.qyParm_slider.frame toView:self];
    if (CGRectContainsPoint(sliderRect, point)) {
        return NO;
    }
    if (self.player.isLockedScreen && type != ZFPlayerGestureTypeSingleTap) { 
        return NO;
    }
    return YES;
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_presentationSizeChanged:(CGSize)size {
    self.qyParm_lockBtn.hidden = self.player.qyParm_orientationObserver.qyParm_fullScreenMode == ZFFullScreenModePortrait;
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer currentTime:(NSTimeInterval)currentTime qyParm_totalTime:(NSTimeInterval)qyParm_totalTime {
    if (!self.qyParm_slider.qyParm_isdragging) {
        NSString *currentTimeString = [QYCLA_ZFUtilities convertTimeSecond:currentTime];
        self.qyParm_currentTimeLabel.text = currentTimeString;
        NSString *totalTimeString = [QYCLA_ZFUtilities convertTimeSecond:qyParm_totalTime];
        self.qyParm_totalTimeLabel.text = totalTimeString;
        self.qyParm_slider.value = qyParm_videoPlayer.progress;
    }
}

- (void)qyParm_videoPlayer:(QYCLA_ZFPlayerController *)qyParm_videoPlayer qyParm_bufferTime:(NSTimeInterval)qyParm_bufferTime {
    self.qyParm_slider.qyParm_bufferValue = qyParm_videoPlayer.qyParm_bufferProgress;
}

- (void)showTitle:(NSString *)title qyParm_fullScreenMode:(ZFFullScreenMode)qyParm_fullScreenMode {
    self.titleLabel.text = title;
    self.player.qyParm_orientationObserver.qyParm_fullScreenMode = qyParm_fullScreenMode;
    self.qyParm_lockBtn.hidden = qyParm_fullScreenMode == ZFFullScreenModePortrait;
}

- (void)qyParm_sliderValueChanged:(CGFloat)value currentTimeString:(NSString *)qyParm_timeString {
    self.qyParm_slider.value = value;
    self.qyParm_currentTimeLabel.text = qyParm_timeString;
    self.qyParm_slider.qyParm_isdragging = YES;
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_slider.qyParm_sliderBtn.transform = CGAffineTransformMakeScale(1.2, 1.2);
    }];
}

- (void)sliderChangeEnded {
    self.qyParm_slider.qyParm_isdragging = NO;
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_slider.qyParm_sliderBtn.transform = CGAffineTransformIdentity;
    }];
}


- (void)backBtnClickAction:(UIButton *)sender {
    self.qyParm_lockBtn.selected = NO;
    self.player.qyParm_lockedScreen = NO;
    self.qyParm_lockBtn.selected = NO;
    if (self.player.qyParm_orientationObserver.qyParm_supportInterfaceOrientation & ZFInterfaceOrientationMaskPortrait) {
        [self.player enterFullScreen:NO animated:YES];
    }
    if (self.qyParm_backBtnClickCallback) {
        self.qyParm_backBtnClickCallback();
    }
}

- (void)playPauseButtonClickAction:(UIButton *)sender {
    [self playOrPause];
}

- (void)playOrPause {
    self.qyParm_playOrPauseBtn.selected = !self.qyParm_playOrPauseBtn.isSelected;
    self.qyParm_playOrPauseBtn.isSelected? [self.player.qyParm_currentPlayerManager play]: [self.player.qyParm_currentPlayerManager pause];
}

- (void)playBtnSelectedState:(BOOL)selected {
    self.qyParm_playOrPauseBtn.selected = selected;
}

- (void)lockButtonClickAction:(UIButton *)sender {
    sender.selected = !sender.selected;
    self.player.qyParm_lockedScreen = sender.selected;
}


- (UIView *)qyParm_topToolView {
    if (!_qyParm_topToolView) {
        _qyParm_topToolView = [[UIView alloc] init];
        UIImage *image = ZFPlayer_Image(kHMD("ZFPlayer_top_shadow"));

        _qyParm_topToolView.layer.contents = (id)image.CGImage;
    }
    return _qyParm_topToolView;
}

- (UIButton *)qyParm_backBtn {
    if (!_qyParm_backBtn) {
        _qyParm_backBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_qyParm_backBtn setImage:ZFPlayer_Image(kHMD("ZFPlayer_back_full")) forState:UIControlStateNormal];

    }
    return _qyParm_backBtn;
}

- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc] init];
        _titleLabel.textColor = [UIColor whiteColor];
        _titleLabel.font = [UIFont systemFontOfSize:15.0];
    }
    return _titleLabel;
}

- (UIView *)bottomToolView {
    if (!_bottomToolView) {
        _bottomToolView = [[UIView alloc] init];
        UIImage *image = ZFPlayer_Image(kHMD("ZFPlayer_bottom_shadow"));

        _bottomToolView.layer.contents = (id)image.CGImage;
    }
    return _bottomToolView;
}

- (UIButton *)qyParm_playOrPauseBtn {
    if (!_qyParm_playOrPauseBtn) {
        _qyParm_playOrPauseBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_qyParm_playOrPauseBtn setImage:ZFPlayer_Image(kHMD("ZFPlayer_play")) forState:UIControlStateNormal];

        [_qyParm_playOrPauseBtn setImage:ZFPlayer_Image(kHMD("ZFPlayer_pause")) forState:UIControlStateSelected];

    }
    return _qyParm_playOrPauseBtn;
}

- (UILabel *)qyParm_currentTimeLabel {
    if (!_qyParm_currentTimeLabel) {
        _qyParm_currentTimeLabel = [[UILabel alloc] init];
        _qyParm_currentTimeLabel.textColor = [UIColor whiteColor];
        _qyParm_currentTimeLabel.font = [UIFont systemFontOfSize:14.0f];
        _qyParm_currentTimeLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _qyParm_currentTimeLabel;
}

- (QYCLA_ZFSliderView *)qyParm_slider {
    if (!_qyParm_slider) {
        _qyParm_slider = [[QYCLA_ZFSliderView alloc] init];
        _qyParm_slider.delegate = self;
        _qyParm_slider.maximumTrackTintColor = [UIColor colorWithRed:0.5 green:0.5 blue:0.5 alpha:0.8];
        _qyParm_slider.bufferTrackTintColor  = [UIColor colorWithRed:1 green:1 blue:1 alpha:0.5];
        _qyParm_slider.minimumTrackTintColor = [UIColor whiteColor];
        [_qyParm_slider setThumbImage:ZFPlayer_Image(kHMD("ZFPlayer_slider")) forState:UIControlStateNormal];

        _qyParm_slider.qyParm_sliderHeight = 2;
    }
    return _qyParm_slider;
}

- (UILabel *)qyParm_totalTimeLabel {
    if (!_qyParm_totalTimeLabel) {
        _qyParm_totalTimeLabel = [[UILabel alloc] init];
        _qyParm_totalTimeLabel.textColor = [UIColor whiteColor];
        _qyParm_totalTimeLabel.font = [UIFont systemFontOfSize:14.0f];
        _qyParm_totalTimeLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _qyParm_totalTimeLabel;
}

- (UIButton *)qyParm_lockBtn {
    if (!_qyParm_lockBtn) {
        _qyParm_lockBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_qyParm_lockBtn setImage:ZFPlayer_Image(kHMD("ZFPlayer_unlock-nor")) forState:UIControlStateNormal];

        [_qyParm_lockBtn setImage:ZFPlayer_Image(kHMD("ZFPlayer_lock-nor")) forState:UIControlStateSelected];

    }
    return _qyParm_lockBtn;
}

@end
