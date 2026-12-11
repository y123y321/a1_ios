// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFSliderView.h"
#import "UIView+NewTT_ZFFrame.h"




static const CGFloat kSliderBtnWH = 19.0;



static const CGFloat kProgressMargin = 2.0;



static const CGFloat kProgressH = 1.0;



static const CGFloat kAnimate = 0.3;

@implementation ZFSliderButton

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    CGRect bounds = self.bounds;
    bounds = CGRectInset(bounds, -20, -20);
    return CGRectContainsPoint(bounds, point);
}

@end

@interface QYCLA_ZFSliderView ()




@property (nonatomic, strong) UIImageView *qyParm_bgProgressView;



@property (nonatomic, strong) UIImageView *qyParm_bufferProgressView;



@property (nonatomic, strong) UIImageView *qyParm_sliderProgressView;



@property (nonatomic, strong) ZFSliderButton *qyParm_sliderBtn;

@property (nonatomic, strong) UIView *qyParm_loadingBarView;

@property (nonatomic, assign) BOOL isLoading;

@property (nonatomic, strong) UITapGestureRecognizer *tapGesture;

@end

@implementation QYCLA_ZFSliderView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.allowTapped = YES;
        self.qyParm_animate = YES;
        [self addSubViews];
    }
    return self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    self.allowTapped = YES;
    self.qyParm_animate = YES;
    [self addSubViews];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat min_x = 0;
    CGFloat min_y = 0;
    CGFloat min_w = 0;
    CGFloat min_h = 0;
    CGFloat min_view_w = self.bounds.size.width;
    CGFloat min_view_h = self.bounds.size.height;
    
    min_x = 0;
    min_w = min_view_w;
    min_y = 0;
    min_h = self.qyParm_sliderHeight;
    self.qyParm_bgProgressView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 0;
    min_y = 0;
    min_w = self.qyParm_thumbSize.width;
    min_h = self.qyParm_thumbSize.height;
    self.qyParm_sliderBtn.frame = CGRectMake(min_x, min_y, min_w, min_h);
    self.qyParm_sliderBtn.qyParm_zf_centerX = self.qyParm_bgProgressView.qyParm_zf_width * self.value;
    
    min_x = 0;
    min_y = 0;
    if (self.qyParm_sliderBtn.hidden) {
        min_w = self.qyParm_bgProgressView.qyParm_zf_width * self.value;
    } else {
        min_w = self.qyParm_sliderBtn.qyParm_zf_centerX;
    }
    min_h = self.qyParm_sliderHeight;
    self.qyParm_sliderProgressView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_x = 0;
    min_y = 0;
    min_w = self.qyParm_bgProgressView.qyParm_zf_width * self.qyParm_bufferValue;
    min_h = self.qyParm_sliderHeight;
    self.qyParm_bufferProgressView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    min_w = 0.1;
    min_h = self.qyParm_sliderHeight;
    min_x = (min_view_w - min_w)/2;
    min_y = (min_view_h - min_h)/2;
    self.qyParm_loadingBarView.frame = CGRectMake(min_x, min_y, min_w, min_h);
    
    self.qyParm_bgProgressView.qyParm_zf_centerY     = min_view_h * 0.5;
    self.qyParm_bufferProgressView.qyParm_zf_centerY = min_view_h * 0.5;
    self.qyParm_sliderProgressView.qyParm_zf_centerY = min_view_h * 0.5;
    self.qyParm_sliderBtn.qyParm_zf_centerY          = min_view_h * 0.5;
}




- (void)addSubViews {
    self.qyParm_thumbSize = CGSizeMake(kSliderBtnWH, kSliderBtnWH);
    self.qyParm_sliderHeight = kProgressH;
    self.backgroundColor = [UIColor clearColor];
    [self addSubview:self.qyParm_bgProgressView];
    [self addSubview:self.qyParm_bufferProgressView];
    [self addSubview:self.qyParm_sliderProgressView];
    [self addSubview:self.qyParm_sliderBtn];
    [self addSubview:self.qyParm_loadingBarView];
    
    self.tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapped:)];
    [self addGestureRecognizer:self.tapGesture];
    
    UIPanGestureRecognizer *sliderGesture = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(sliderGesture:)];
    [self addGestureRecognizer:sliderGesture];
}


- (void)setMaximumTrackTintColor:(UIColor *)maximumTrackTintColor {
    _maximumTrackTintColor = maximumTrackTintColor;
    self.qyParm_bgProgressView.backgroundColor = maximumTrackTintColor;
}

- (void)setMinimumTrackTintColor:(UIColor *)minimumTrackTintColor {
    _minimumTrackTintColor = minimumTrackTintColor;
    self.qyParm_sliderProgressView.backgroundColor = minimumTrackTintColor;
}

- (void)setBufferTrackTintColor:(UIColor *)bufferTrackTintColor {
    _bufferTrackTintColor = bufferTrackTintColor;
    self.qyParm_bufferProgressView.backgroundColor = bufferTrackTintColor;
}

- (void)setLoadingTintColor:(UIColor *)loadingTintColor {
    _loadingTintColor = loadingTintColor;
    self.qyParm_loadingBarView.backgroundColor = loadingTintColor;
}

- (void)setMaximumTrackImage:(UIImage *)maximumTrackImage {
    _maximumTrackImage = maximumTrackImage;
    self.qyParm_bgProgressView.image = maximumTrackImage;
    self.maximumTrackTintColor = [UIColor clearColor];
}

- (void)setMinimumTrackImage:(UIImage *)minimumTrackImage {
    _minimumTrackImage = minimumTrackImage;
    self.qyParm_sliderProgressView.image = minimumTrackImage;
    self.minimumTrackTintColor = [UIColor clearColor];
}

- (void)setQyParm_bufferTrackImage:(UIImage *)qyParm_bufferTrackImage {
    _qyParm_bufferTrackImage = qyParm_bufferTrackImage;
    self.qyParm_bufferProgressView.image = qyParm_bufferTrackImage;
    self.bufferTrackTintColor = [UIColor clearColor];
}

- (void)setBackgroundImage:(UIImage *)image forState:(UIControlState)state {
    [self.qyParm_sliderBtn setBackgroundImage:image forState:state];
}

- (void)setThumbImage:(UIImage *)image forState:(UIControlState)state {
    [self.qyParm_sliderBtn setImage:image forState:state];
}

- (void)setValue:(float)value {
    if (isnan(value)) return;
    value = MIN(1.0, value);
    _value = value;
    if (self.qyParm_sliderBtn.hidden) {
        self.qyParm_sliderProgressView.qyParm_zf_width = self.qyParm_bgProgressView.qyParm_zf_width * value;
    } else {
        self.qyParm_sliderBtn.qyParm_zf_centerX = self.qyParm_bgProgressView.qyParm_zf_width * value;
        self.qyParm_sliderProgressView.qyParm_zf_width = self.qyParm_sliderBtn.qyParm_zf_centerX;
    }
}

- (void)setQyParm_bufferValue:(float)qyParm_bufferValue {
    if (isnan(qyParm_bufferValue)) return;
    qyParm_bufferValue = MIN(1.0, qyParm_bufferValue);
    _qyParm_bufferValue = qyParm_bufferValue;
    self.qyParm_bufferProgressView.qyParm_zf_width = self.qyParm_bgProgressView.qyParm_zf_width * qyParm_bufferValue;
}

- (void)setAllowTapped:(BOOL)allowTapped {
    _allowTapped = allowTapped;
    if (!allowTapped) {
        [self removeGestureRecognizer:self.tapGesture];
    }
}

- (void)setQyParm_sliderHeight:(CGFloat)qyParm_sliderHeight {
    if (isnan(qyParm_sliderHeight)) return;
    _qyParm_sliderHeight = qyParm_sliderHeight;
    self.qyParm_bgProgressView.qyParm_zf_height     = qyParm_sliderHeight;
    self.qyParm_bufferProgressView.qyParm_zf_height = qyParm_sliderHeight;
    self.qyParm_sliderProgressView.qyParm_zf_height = qyParm_sliderHeight;
}

- (void)setQyParm_isHideSliderBlock:(BOOL)qyParm_isHideSliderBlock {
    _qyParm_isHideSliderBlock = qyParm_isHideSliderBlock;
    if (qyParm_isHideSliderBlock) {
        self.qyParm_sliderBtn.hidden = YES;
        self.qyParm_bgProgressView.qyParm_zf_left     = 0;
        self.qyParm_bufferProgressView.qyParm_zf_left = 0;
        self.qyParm_sliderProgressView.qyParm_zf_left = 0;
        self.allowTapped = NO;
    }
}




- (void)startAnimating {
    if (self.isLoading) return;
    self.isLoading = YES;
    self.qyParm_bufferProgressView.hidden = YES;
    self.qyParm_sliderProgressView.hidden = YES;
    self.qyParm_sliderBtn.hidden = YES;
    self.qyParm_loadingBarView.hidden = NO;
    
    [self.qyParm_loadingBarView.layer removeAllAnimations];
    CAAnimationGroup *animationGroup = [[CAAnimationGroup alloc] init];
    animationGroup.duration = 0.4;
    animationGroup.beginTime = CACurrentMediaTime() + 0.4;
    animationGroup.repeatCount = MAXFLOAT;
    animationGroup.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear];
    
    CABasicAnimation *scaleAnimation = [CABasicAnimation animation];
    scaleAnimation.keyPath = kHMD("transform.scale.x");

    scaleAnimation.fromValue = @(1000.0f);
    scaleAnimation.toValue = @(self.qyParm_zf_width * 10);
    
    CABasicAnimation *alphaAnimation = [CABasicAnimation animation];
    alphaAnimation.keyPath = @"opacity";

    alphaAnimation.fromValue = @(1.0f);
    alphaAnimation.toValue = @(0.0f);
    
    [animationGroup setAnimations:@[scaleAnimation, alphaAnimation]];
    [self.qyParm_loadingBarView.layer addAnimation:animationGroup forKey:kHMD("loading")];

}




- (void)stopAnimating {
    self.isLoading = NO;
    self.qyParm_bufferProgressView.hidden = NO;
    self.qyParm_sliderProgressView.hidden = NO;
    self.qyParm_sliderBtn.hidden = self.qyParm_isHideSliderBlock;
    self.qyParm_loadingBarView.hidden = YES;
    [self.qyParm_loadingBarView.layer removeAllAnimations];
}


- (void)sliderGesture:(UIGestureRecognizer *)gesture {
    switch (gesture.state) {
        case UIGestureRecognizerStateBegan: {
            [self sliderBtnTouchBegin:self.qyParm_sliderBtn];
        }
            break;
        case UIGestureRecognizerStateChanged: {
            [self sliderBtnDragMoving:self.qyParm_sliderBtn point:[gesture locationInView:self.qyParm_bgProgressView]];
        }
            break;
        case UIGestureRecognizerStateEnded: {
            [self sliderBtnTouchEnded:self.qyParm_sliderBtn];
        }
            break;
        default:
            break;
    }
}

- (void)sliderBtnTouchBegin:(UIButton *)btn {
    if ([self.delegate respondsToSelector:@selector(sliderTouchBegan:)]) {
        [self.delegate sliderTouchBegan:self.value];
    }
    if (self.qyParm_animate) {
        [UIView animateWithDuration:kAnimate animations:^{
            btn.transform = CGAffineTransformMakeScale(1.2, 1.2);
        }];
    }
}

- (void)sliderBtnTouchEnded:(UIButton *)btn {
    if ([self.delegate respondsToSelector:@selector(sliderTouchEnded:)]) {
        [self.delegate sliderTouchEnded:self.value];
    }
    if (self.qyParm_animate) {
        [UIView animateWithDuration:kAnimate animations:^{
            btn.transform = CGAffineTransformIdentity;
        }];
    }
}

- (void)sliderBtnDragMoving:(UIButton *)btn point:(CGPoint)qyParm_touchPoint {
    CGPoint point = qyParm_touchPoint;
    CGFloat value = (point.x - btn.qyParm_zf_width * 0.5) / self.qyParm_bgProgressView.qyParm_zf_width;
    value = value >= 1.0 ? 1.0 : value <= 0.0 ? 0.0 : value;
    if (self.value == value) return;
    self.qyParm_isForward = self.value < value;
    self.value = value;
    if ([self.delegate respondsToSelector:@selector(qyParm_sliderValueChanged:)]) {
        [self.delegate qyParm_sliderValueChanged:value];
    }
}

- (void)tapped:(UITapGestureRecognizer *)tap {
    CGPoint point = [tap locationInView:self.qyParm_bgProgressView];
    CGFloat value = (point.x - self.qyParm_sliderBtn.qyParm_zf_width * 0.5) * 1.0 / self.qyParm_bgProgressView.qyParm_zf_width;
    value = value >= 1.0 ? 1.0 : value <= 0 ? 0 : value;
    self.value = value;
    if ([self.delegate respondsToSelector:@selector(sliderTapped:)]) {
        [self.delegate sliderTapped:value];
    }
}


- (UIView *)qyParm_bgProgressView {
    if (!_qyParm_bgProgressView) {
        _qyParm_bgProgressView = [UIImageView new];
        _qyParm_bgProgressView.backgroundColor = [UIColor grayColor];
        _qyParm_bgProgressView.contentMode = UIViewContentModeScaleAspectFill;
        _qyParm_bgProgressView.clipsToBounds = YES;
    }
    return _qyParm_bgProgressView;
}

- (UIView *)qyParm_bufferProgressView {
    if (!_qyParm_bufferProgressView) {
        _qyParm_bufferProgressView = [UIImageView new];
        _qyParm_bufferProgressView.backgroundColor = [UIColor whiteColor];
        _qyParm_bufferProgressView.contentMode = UIViewContentModeScaleAspectFill;
        _qyParm_bufferProgressView.clipsToBounds = YES;
    }
    return _qyParm_bufferProgressView;
}

- (UIView *)qyParm_sliderProgressView {
    if (!_qyParm_sliderProgressView) {
        _qyParm_sliderProgressView = [UIImageView new];
        _qyParm_sliderProgressView.backgroundColor = [UIColor redColor];
        _qyParm_sliderProgressView.contentMode = UIViewContentModeScaleAspectFill;
        _qyParm_sliderProgressView.clipsToBounds = YES;
    }
    return _qyParm_sliderProgressView;
}

- (ZFSliderButton *)qyParm_sliderBtn {
    if (!_qyParm_sliderBtn) {
        _qyParm_sliderBtn = [ZFSliderButton buttonWithType:UIButtonTypeCustom];
        [_qyParm_sliderBtn setAdjustsImageWhenHighlighted:NO];
    }
    return _qyParm_sliderBtn;
}

- (UIView *)qyParm_loadingBarView {
    if (!_qyParm_loadingBarView) {
        _qyParm_loadingBarView = [[UIView alloc] init];
        _qyParm_loadingBarView.backgroundColor = [UIColor whiteColor];
        _qyParm_loadingBarView.hidden = YES;
    }
    return _qyParm_loadingBarView;
}

@end
