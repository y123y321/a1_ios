
#import "QYCLA_OnlineStatusView.h"
#import "QYCLA_DoubleCircleView.h"

@interface QYCLA_OnlineStatusView ()
@property (nonatomic, weak) QYCLA_DoubleCircleView *qyParm_statusView;
@property (nonatomic, weak) UILabel *qyParm_onlineLabel;
@end

@implementation QYCLA_OnlineStatusView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_DoubleCircleView *qyParm_statusView = [[QYCLA_DoubleCircleView alloc] init];
    qyParm_statusView.layer.cornerRadius = kScaleWidth(4);
    qyParm_statusView.layer.masksToBounds = YES;
    qyParm_statusView.lineWidth = kScaleWidth(3);
    [self addSubview:qyParm_statusView];
    self.qyParm_statusView = qyParm_statusView;

    UILabel *qyParm_onlineLabel = [[UILabel alloc] init];
    qyParm_onlineLabel.text = @"在线";
    qyParm_onlineLabel.textColor = kTitleColor666;
    qyParm_onlineLabel.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_onlineLabel];
    self.qyParm_onlineLabel = qyParm_onlineLabel;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat statusViewW = kScaleWidth(8);
    CGFloat statusViewH = kScaleWidth(8);
    CGFloat statusViewX = 0;
    CGFloat statusViewY = (self.height - statusViewH) * 0.5;
    self.qyParm_statusView.frame = CGRectMake(statusViewX, statusViewY, statusViewW, statusViewH);
    
    CGFloat onlineLabelX = self.qyParm_statusView.right + kScaleWidth(3);
    CGFloat onlineLabelY = 0;
    CGFloat onlineLabelW = self.width - onlineLabelX;
    CGFloat onlineLabelH = self.height - onlineLabelY * 2;
    self.qyParm_onlineLabel.frame = CGRectMake(onlineLabelX, onlineLabelY, onlineLabelW, onlineLabelH);
}

@end
