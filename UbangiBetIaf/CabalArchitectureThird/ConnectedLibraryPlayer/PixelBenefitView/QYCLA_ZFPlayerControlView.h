// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>
#import "QYCLA_ZFPortraitControlView.h"
#import "QYCLA_ZFLandScapeControlView.h"
#import "ZFPlayerMediaControl.h"
#import "QYCLA_ZFSpeedLoadingView.h"

@interface QYCLA_ZFPlayerControlView : UIView <ZFPlayerMediaControl>

@property (nonatomic, strong, readonly) QYCLA_ZFPortraitControlView *qyParm_portraitControlView;

@property (nonatomic, strong, readonly) QYCLA_ZFLandScapeControlView *qyParm_landScapeControlView;

@property (nonatomic, strong, readonly) QYCLA_ZFSpeedLoadingView *qyParm_activity;

@property (nonatomic, strong, readonly) UIView *qyParm_fastView;

@property (nonatomic, strong, readonly) QYCLA_ZFSliderView *qyParm_fastProgressView;

@property (nonatomic, strong, readonly) UILabel *qyParm_fastTimeLabel;

@property (nonatomic, strong, readonly) UIImageView *qyParm_fastImageView;

@property (nonatomic, strong, readonly) UIButton *qyParm_failBtn;

@property (nonatomic, strong, readonly) QYCLA_ZFSliderView *bottomPgrogress;

@property (nonatomic, strong, readonly) UIImageView *qyParm_coverImageView;

@property (nonatomic, strong, readonly) UIImageView *qyParm_bgImgView;

@property (nonatomic, strong, readonly) UIView *qyParm_effectView;

@property (nonatomic, assign) BOOL qyParm_fastViewAnimated;

@property (nonatomic, assign) BOOL qyParm_effectViewShow;

@property (nonatomic, assign) BOOL qyParm_fullScreenOnly;

@property (nonatomic, assign) BOOL qyParm_seekToPlay;

@property (nonatomic, copy) void(^qyParm_backBtnClickCallback)(void);

@property (nonatomic, readonly) BOOL qyParm_controlViewAppeared;

@property (nonatomic, copy) void(^qyParm_controlViewAppearedCallback)(BOOL appeared);

@property (nonatomic, assign) NSTimeInterval qyParm_autoHiddenTimeInterval;

@property (nonatomic, assign) NSTimeInterval qyParm_autoFadeTimeInterval;

@property (nonatomic, assign) BOOL qyParm_horizontalPanShowControlView;

@property (nonatomic, assign) BOOL qyParm_prepareShowControlView;

@property (nonatomic, assign) BOOL qyParm_prepareShowLoading;

@property (nonatomic, assign) BOOL qyParm_customDisablePanMovingDirection;




- (void)showTitle:(NSString *)title coverURLString:(NSString *)coverUrl qyParm_fullScreenMode:(ZFFullScreenMode)qyParm_fullScreenMode;




- (void)showTitle:(NSString *)title coverURLString:(NSString *)coverUrl placeholderImage:(UIImage *)placeholder qyParm_fullScreenMode:(ZFFullScreenMode)qyParm_fullScreenMode;




- (void)showTitle:(NSString *)title qyParm_coverImage:(UIImage *)image qyParm_fullScreenMode:(ZFFullScreenMode)qyParm_fullScreenMode;




- (void)resetControlView;

@end
