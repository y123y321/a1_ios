// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>

@protocol ZFSliderViewDelegate <NSObject>

@optional
- (void)sliderTouchBegan:(float)value;
- (void)qyParm_sliderValueChanged:(float)value;
- (void)sliderTouchEnded:(float)value;
- (void)sliderTapped:(float)value;

@end

@interface ZFSliderButton : UIButton

@end

@interface QYCLA_ZFSliderView : UIView

@property (nonatomic, weak) id<ZFSliderViewDelegate> delegate;




@property (nonatomic, strong, readonly) ZFSliderButton *qyParm_sliderBtn;




@property (nonatomic, strong) UIColor *maximumTrackTintColor;




@property (nonatomic, strong) UIColor *minimumTrackTintColor;




@property (nonatomic, strong) UIColor *bufferTrackTintColor;




@property (nonatomic, strong) UIColor *loadingTintColor;




@property (nonatomic, strong) UIImage *maximumTrackImage;




@property (nonatomic, strong) UIImage *minimumTrackImage;




@property (nonatomic, strong) UIImage *qyParm_bufferTrackImage;




@property (nonatomic, assign) float value;




@property (nonatomic, assign) float qyParm_bufferValue;




@property (nonatomic, assign) BOOL allowTapped;




@property (nonatomic, assign) BOOL qyParm_animate;




@property (nonatomic, assign) CGFloat qyParm_sliderHeight;




@property (nonatomic, assign) BOOL qyParm_isHideSliderBlock;

@property (nonatomic, assign) BOOL qyParm_isdragging;

@property (nonatomic, assign) BOOL qyParm_isForward;

@property (nonatomic, assign) CGSize qyParm_thumbSize;




- (void)startAnimating;




- (void)stopAnimating;

- (void)setBackgroundImage:(UIImage *)image forState:(UIControlState)state;

- (void)setThumbImage:(UIImage *)image forState:(UIControlState)state;

@end
