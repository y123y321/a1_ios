
#import "QYCLA_HWDimmedView.h"
#import "QYCLA_HWVisualEffectView.h"

@interface QYCLA_HWDimmedView ()

@property (nonatomic, strong) UIView *backgroundView;
@property (nonatomic, strong) QYCLA_HWVisualEffectView *qyParm_blurView;

@property (nonatomic, assign) CGFloat maxDimAlpha;
@property (nonatomic, assign) CGFloat maxBlurRadius;
@property (nonatomic, assign) CGFloat maxBlurTintAlpha;
@property (nonatomic, strong) UITapGestureRecognizer *qyParm_tapGestureRecognizer;
@property (nonatomic, assign) BOOL qyParm_isBlurMode;

@end

@implementation QYCLA_HWDimmedView

- (instancetype)initWithDimAlpha:(CGFloat)dimAlpha qyParm_blurRadius:(CGFloat)qyParm_blurRadius {
	self = [super initWithFrame:CGRectZero];
	if (self) {
		_maxBlurRadius = qyParm_blurRadius;
		_maxDimAlpha = dimAlpha;
        [self commonInit];
    }

	return self;
}

- (instancetype)initWithFrame:(CGRect)frame {
	self = [super initWithFrame:frame];
	if (self) {
		_maxDimAlpha = 0.5;
        [self commonInit];
    }

	return self;
}

- (void)commonInit {
    _qyParm_dimState = DimStateOff;
    _maxBlurTintAlpha = 0.5;
    _qyParm_percent = 1;
    _qyParm_tapGestureRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(didTapView)];
    [self addGestureRecognizer:_qyParm_tapGestureRecognizer];

    [self setupView];
}

- (void)setupView {
	self.qyParm_isBlurMode = self.maxBlurRadius > 0;
	if (self.qyParm_isBlurMode) {
		[self addSubview:self.qyParm_blurView];
	} else {
		[self addSubview:self.backgroundView];
	}
}


- (void)layoutSubviews {
	[super layoutSubviews];

	_qyParm_blurView.frame = self.bounds;
	_backgroundView.frame = self.bounds;
}


- (void)didTapView {
	self.qyParm_tapBlock ? self.qyParm_tapBlock(self.qyParm_tapGestureRecognizer) : nil;
    
    [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("xz_/canclePop") object:nil];

}


- (void)updateAlpha {
	CGFloat alpha = 0;
	CGFloat qyParm_blurRadius = 0;
	CGFloat blurTintAlpha = 0;

	switch (self.qyParm_dimState) {
		case DimStateMax:{
			alpha = self.maxDimAlpha;
			qyParm_blurRadius = self.maxBlurRadius;
            blurTintAlpha = self.maxBlurTintAlpha;
		}
			break;
		case DimStatePercent: {
			CGFloat qyParm_percent = MAX(0, MIN(1.0f, self.qyParm_percent));
			alpha = self.maxDimAlpha * qyParm_percent;
			qyParm_blurRadius = self.maxBlurRadius * qyParm_percent;
            blurTintAlpha = self.maxBlurTintAlpha * qyParm_percent;
		}
		default:
			break;
	}

	if (self.qyParm_isBlurMode) {
		self.qyParm_blurView.qyParm_blurRadius = qyParm_blurRadius;
		self.qyParm_blurView.qyParm_colorTintAlpha = blurTintAlpha;
	} else {
		self.backgroundView.alpha = alpha;
	}
}


- (void)setQyParm_dimState:(DimState)qyParm_dimState {
	_qyParm_dimState = qyParm_dimState;
	[self updateAlpha];
}

- (void)setQyParm_percent:(CGFloat)qyParm_percent {
	_qyParm_percent = qyParm_percent;
	[self updateAlpha];
}


- (UIView *)backgroundView {
	if (!_backgroundView) {
		_backgroundView = [UIView new];
		_backgroundView.userInteractionEnabled = NO;
		_backgroundView.alpha = 0;
		_backgroundView.backgroundColor = [UIColor blackColor];
	}
	return _backgroundView;
}

- (QYCLA_HWVisualEffectView *)qyParm_blurView {
	if (!_qyParm_blurView) {
		_qyParm_blurView = [QYCLA_HWVisualEffectView new];
        _qyParm_blurView.qyParm_colorTint = [UIColor whiteColor];
        _qyParm_blurView.qyParm_colorTintAlpha = self.maxBlurTintAlpha;
		_qyParm_blurView.userInteractionEnabled = NO;
	}
	return _qyParm_blurView;
}


- (void)setBlurTintColor:(UIColor *)blurTintColor {
    _blurTintColor = blurTintColor;
    _qyParm_blurView.qyParm_colorTint = _blurTintColor;
}


@end
