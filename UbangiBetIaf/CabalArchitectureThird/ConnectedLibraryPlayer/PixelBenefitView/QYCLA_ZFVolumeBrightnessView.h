// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, ZFVolumeBrightnessType) {
    ZFVolumeBrightnessTypeVolume,       
    ZFVolumeBrightnessTypeumeBrightness 
};

@interface QYCLA_ZFVolumeBrightnessView : UIView

@property (nonatomic, assign, readonly) ZFVolumeBrightnessType qyParm_volumeBrightnessType;
@property (nonatomic, strong, readonly) UIProgressView *progressView;
@property (nonatomic, strong, readonly) UIImageView *iconImageView;

- (void)updateProgress:(CGFloat)progress withVolumeBrightnessType:(ZFVolumeBrightnessType)qyParm_volumeBrightnessType;

- (void)addSystemVolumeView;

- (void)removeSystemVolumeView;

@end
