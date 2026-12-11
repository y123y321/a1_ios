// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFPortraitControlView.h"
#import "UIView+NewTT_ZFFrame.h"
#import "QYCLA_ZFUtilities.h"
#import "ZFPlayer.h"

@interface QYCLA_ZFPortraitControlView () <ZFSliderViewDelegate>
@property (nonatomic, strong) UIView *bottomToolView;
@property (nonatomic, strong) UIView *qyParm_topToolView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *qyParm_playOrPauseBtn;
@property (nonatomic, strong) UILabel *qyParm_currentTimeLabel;
@property (nonatomic, strong) QYCLA_ZFSliderView *qyParm_slider;
@property (nonatomic, strong) UILabel *qyParm_totalTimeLabel;
@property (nonatomic, strong) UIButton *qyParm_fullScreenBtn;

@property (nonatomic, assign) BOOL qyParm_isShow;

@end

@implementation QYCLA_ZFPortraitControlView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self addSubview:self.qyParm_topToolView];
        [self addSubview:self.bottomToolView];
        [self addSubview:self.qyParm_playOrPauseBtn];
        [self.qyParm_topToolView addSubview:self.titleLabel];
        [self.bottomToolView addSubview:self.qyParm_currentTimeLabel];
        [self.bottomToolView addSubview:self.qyParm_slider];
        [self.bottomToolView addSubview:self.qyParm_totalTimeLabel];
        [self.bottomToolView addSubview:self.qyParm_fullScreenBtn];
        
        [self makeSubViewsAction];
        
        [self resetControlView];
        self.clipsToBounds = YES;
    }
    return self;
}

- (void)makeSubViewsAction {
    [self.qyParm_playOrPauseBtn addTarget:self action:@selector(playPauseButtonClickAction:) forControlEvents:UIControlEventTouchUpInside];
    [self.qyParm_fullScreenBtn addTarget:self action:@selector(fullScreenButtonClickAction:) forControlEvents:UIControlEventTouchUpInside];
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


- (void)playPauseButtonClickAction:(UIButton *)sender {
    [self playOrPause];
}

- (void)fullScreenButtonClickAction:(UIButton *)sender {
    [self.player enterFullScreen:YES animated:YES];
}

- (void)playOrPause {
    self.qyParm_playOrPauseBtn.selected = !self.qyParm_playOrPauseBtn.isSelected;
    self.qyParm_playOrPauseBtn.isSelected? [self.player.qyParm_currentPlayerManager play]: [self.player.qyParm_currentPlayerManager pause];
}

- (void)playBtnSelectedState:(BOOL)selected {
    self.qyParm_playOrPauseBtn.selected = selected;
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
    min_h = 40;
    self.qyParm_topToolView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 15;
    min_y = 5;
    min_w = min_view_w - min_x - 15;
    min_h = 30;
    self.titleLabel.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_h = 40;
    min_x = 0;
    min_y = min_view_h - min_h;
    min_w = min_view_w;
    self.bottomToolView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 0;
    min_y = 0;
    min_w = 44;
    min_h = min_w;
    self.qyParm_playOrPauseBtn.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_playOrPauseBtn.center = self.center;
    
    min_x = min_margin;
    min_w = 62;
    min_h = 28;
    min_y = (self.bottomToolView.qyParm_zf_height - min_h)/2;
    self.qyParm_currentTimeLabel.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_w = 28;
    min_h = min_w;
    min_x = self.bottomToolView.qyParm_zf_width - min_w - min_margin;
    min_y = 0;
    self.qyParm_fullScreenBtn.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_fullScreenBtn.qyParm_zf_centerY = self.qyParm_currentTimeLabel.qyParm_zf_centerY;
    
    min_w = 62;
    min_h = 28;
    min_x = self.qyParm_fullScreenBtn.qyParm_zf_left - min_w - 4;
    min_y = 0;
    self.qyParm_totalTimeLabel.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_totalTimeLabel.qyParm_zf_centerY = self.qyParm_currentTimeLabel.qyParm_zf_centerY;
    
    min_x = self.qyParm_currentTimeLabel.qyParm_zf_right + 4;
    min_y = 0;
    min_w = self.qyParm_totalTimeLabel.qyParm_zf_left - min_x - 4;
    min_h = 30;
    self.qyParm_slider.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_slider.qyParm_zf_centerY = self.qyParm_currentTimeLabel.qyParm_zf_centerY;
    
    if (!self.qyParm_isShow) {
        self.qyParm_topToolView.qyParm_zf_y = -self.qyParm_topToolView.qyParm_zf_height;
        self.bottomToolView.qyParm_zf_y = self.qyParm_zf_height;
        self.qyParm_playOrPauseBtn.alpha = 0;
    } else {
        self.qyParm_topToolView.qyParm_zf_y = 0;
        self.bottomToolView.qyParm_zf_y = self.qyParm_zf_height - self.bottomToolView.qyParm_zf_height;
        self.qyParm_playOrPauseBtn.alpha = 1;
    }
}





- (void)resetControlView {
    self.bottomToolView.alpha        = 1;
    self.qyParm_slider.value                = 0;
    self.qyParm_slider.qyParm_bufferValue          = 0;
    self.qyParm_currentTimeLabel.text       = kHMD("00:00");

    self.qyParm_totalTimeLabel.text         = kHMD("00:00");

    self.backgroundColor             = [UIColor clearColor];
    self.qyParm_playOrPauseBtn.selected     = YES;
    self.titleLabel.text             = @"";

}

- (void)showControlView {
    self.qyParm_topToolView.alpha           = 1;
    self.bottomToolView.alpha        = 1;
    self.qyParm_isShow                      = YES;
    self.qyParm_topToolView.qyParm_zf_y            = 0;
    self.bottomToolView.qyParm_zf_y         = self.qyParm_zf_height - self.bottomToolView.qyParm_zf_height;
    self.qyParm_playOrPauseBtn.alpha        = 1;
    self.player.qyParm_statusBarHidden      = NO;
}

- (void)hideControlView {
    self.qyParm_isShow                      = NO;
    self.qyParm_topToolView.qyParm_zf_y            = -self.qyParm_topToolView.qyParm_zf_height;
    self.bottomToolView.qyParm_zf_y         = self.qyParm_zf_height;
    self.player.qyParm_statusBarHidden      = NO;
    self.qyParm_playOrPauseBtn.alpha        = 0;
    self.qyParm_topToolView.alpha           = 0;
    self.bottomToolView.alpha        = 0;
}

- (BOOL)shouldResponseGestureWithPoint:(CGPoint)point withGestureType:(ZFPlayerGestureType)type touch:(nonnull UITouch *)touch {
    CGRect sliderRect = [self.bottomToolView convertRect:self.qyParm_slider.frame toView:self];
    if (CGRectContainsPoint(sliderRect, point)) {
        return NO;
    }
    return YES;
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


- (UIView *)qyParm_topToolView {
    if (!_qyParm_topToolView) {
        _qyParm_topToolView = [[UIView alloc] init];
        UIImage *image = ZFPlayer_Image(kHMD("ZFPlayer_top_shadow"));

        _qyParm_topToolView.layer.contents = (id)image.CGImage;
    }
    return _qyParm_topToolView;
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
        [_qyParm_playOrPauseBtn setImage:ZFPlayer_Image(kHMD("new_allPlay_44x44_")) forState:UIControlStateNormal];

        [_qyParm_playOrPauseBtn setImage:ZFPlayer_Image(kHMD("new_allPause_44x44_")) forState:UIControlStateSelected];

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

- (UIButton *)qyParm_fullScreenBtn {
    if (!_qyParm_fullScreenBtn) {
        _qyParm_fullScreenBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_qyParm_fullScreenBtn setImage:ZFPlayer_Image(kHMD("ZFPlayer_fullscreen")) forState:UIControlStateNormal];

    }
    return _qyParm_fullScreenBtn;
}

@end
