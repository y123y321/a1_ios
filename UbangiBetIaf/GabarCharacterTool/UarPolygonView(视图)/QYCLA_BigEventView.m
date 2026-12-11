
#import "QYCLA_BigEventView.h"

@interface QYCLA_BigEventView ()
@end

@implementation QYCLA_BigEventView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIView *qyParm_bgView = [UIView new];
    [self addSubview:qyParm_bgView];
    self.qyParm_bgView = qyParm_bgView;
    self.qyParm_bgView.alpha = 0;
    self.qyParm_bgView.clipsToBounds = true;

    
    UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
    qyParm_backgroundImageView.contentMode = UIViewContentModeScaleAspectFit;
    qyParm_backgroundImageView.image = kIMAGEMake(kHMD("room_head_nomal_bg"));
    [qyParm_bgView addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    
    QYCLA_MarqueeView *qyParm_marqueeView = [[QYCLA_MarqueeView alloc] init];
    qyParm_marqueeView.qyParm_textFont = kGlobelRegularFont(14);
    qyParm_marqueeView.textAlignment = NSTextAlignmentCenter;
    
    [qyParm_bgView addSubview:qyParm_marqueeView];
    self.qyParm_marqueeView = qyParm_marqueeView;
    
//    UIImageView *qyParm_avatar = [[UIImageView alloc] init];
//    qyParm_avatar.backgroundColor = UIColor.redColor;
//    self.qyParm_avatar = qyParm_avatar;
//    [qyParm_bgView addSubview:qyParm_avatar];
//    kCornerViewBorderRadius(qyParm_avatar, kScaleWidth(20), 0, UIColor.clearColor);

    self.qyParm_bgView.frame = CGRectMake(0, 0,  kScaleWidth(360), kScaleWidth(80));
    CGFloat labH = kScaleWidth(62);
    self.qyParm_marqueeView.frame = CGRectMake(kScaleWidth(50), (kScaleWidth(80) -labH)*0.5, kScaleWidth(250), labH);
    
//    [self.qyParm_avatar mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.right.equalTo(self.qyParm_marqueeView.mas_left).offset(-kScaleWidth(6));
//        make.width.height.offset(kScaleWidth(40));
//        make.centerY.equalTo(self.qyParm_marqueeView);
//    }];
}





- (NSMutableArray *)qyParm_animationArray {
    
    if (!_qyParm_animationArray) {
        _qyParm_animationArray = [NSMutableArray array];
    }
    return _qyParm_animationArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_backgroundImageView.frame = self.qyParm_bgView.bounds;
    
}

@end

