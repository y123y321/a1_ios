// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFSmallFloatControlView.h"
#import "QYCLA_ZFUtilities.h"

@interface QYCLA_ZFSmallFloatControlView ()

@property (nonatomic, strong) UIButton *qyParm_closeBtn;

@end

@implementation QYCLA_ZFSmallFloatControlView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self addSubview:self.qyParm_closeBtn];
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
    
    min_x = min_view_w-20;
    min_y = -10;
    min_w = 30;
    min_h = min_w;
    self.qyParm_closeBtn.frame = CGRectMake(min_x, min_y, min_w, min_h);
}

- (void)closeBtnClick:(UIButton *)sender {
    if (self.qyParm_closeClickCallback) self.qyParm_closeClickCallback();
}

- (UIButton *)qyParm_closeBtn {
    if (!_qyParm_closeBtn) {
        _qyParm_closeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_qyParm_closeBtn setImage:ZFPlayer_Image(kHMD("ZFPlayer_close")) forState:UIControlStateNormal];

        [_qyParm_closeBtn addTarget:self action:@selector(closeBtnClick:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _qyParm_closeBtn;
}

@end
