
#import "QYCLA_VoiceRoomTotalHeaderDetailView.h"

@interface YZEVoiceRoomTotalHeaderDetailTitleView : UIView
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@end

@implementation YZEVoiceRoomTotalHeaderDetailTitleView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
 
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.textColor = kTitleColor999;
    titleLabel.font = kGlobelRegularFont(12);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textAlignment = NSTextAlignmentCenter;
    detailLabel.textColor = kTitleColor222;
    detailLabel.font = kGlobelRegularFont(14);
    [self addSubview:detailLabel];
    self.detailLabel = detailLabel;
}




- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    CGFloat titleLabelH = kScaleWidth(14);
    CGFloat margin = kScaleWidth(7);
    CGFloat detailLabelH = kScaleWidth(15);
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = (self.height - titleLabelH - margin - detailLabelH) * 0.5;
    CGFloat titleLabelW = self.width - titleLabelX * 0.5;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat detailLabelX = titleLabelX;
    CGFloat detailLabelY = self.titleLabel.bottom + margin;
    CGFloat detailLabelW = titleLabelW;
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    
}

@end

@interface QYCLA_VoiceRoomTotalHeaderDetailView ()
@property (nonatomic, weak) YZEVoiceRoomTotalHeaderDetailTitleView *qyParm_todayView;
@property (nonatomic, weak) YZEVoiceRoomTotalHeaderDetailTitleView *qyParm_yesterdayView;
@property (nonatomic, weak) YZEVoiceRoomTotalHeaderDetailTitleView *qyParm_lastWeakView;
@property (nonatomic, weak) CALayer *qyParm_firstLayer;
@property (nonatomic, weak) CALayer *qyParm_secondLayer;
@end

@implementation QYCLA_VoiceRoomTotalHeaderDetailView

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.backgroundColor = kBackgroundColor;
        self.clipsToBounds = true;
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    YZEVoiceRoomTotalHeaderDetailTitleView *qyParm_todayView = [[YZEVoiceRoomTotalHeaderDetailTitleView alloc] init];
    qyParm_todayView.titleLabel.text = @"今日流水";
    [self addSubview:qyParm_todayView];
    self.qyParm_todayView = qyParm_todayView;
    
    
    YZEVoiceRoomTotalHeaderDetailTitleView *qyParm_yesterdayView = [[YZEVoiceRoomTotalHeaderDetailTitleView alloc] init];
    qyParm_yesterdayView.titleLabel.text = @"昨日流水";
    [self addSubview:qyParm_yesterdayView];
    self.qyParm_yesterdayView = qyParm_yesterdayView;
    
    
    YZEVoiceRoomTotalHeaderDetailTitleView *qyParm_lastWeakView = [[YZEVoiceRoomTotalHeaderDetailTitleView alloc] init];
    qyParm_lastWeakView.titleLabel.text = @"上周流水";
    [self addSubview:qyParm_lastWeakView];
    self.qyParm_lastWeakView = qyParm_lastWeakView;
    
    CALayer *qyParm_firstLayer = [CALayer layer];
    qyParm_firstLayer.backgroundColor = kLineColor.CGColor;
    [self.layer addSublayer:qyParm_firstLayer];
    self.qyParm_firstLayer = qyParm_firstLayer;
    
    CALayer *qyParm_secondLayer = [CALayer layer];
    qyParm_secondLayer.backgroundColor = kLineColor.CGColor;
    [self.layer addSublayer:qyParm_secondLayer];
    self.qyParm_secondLayer = qyParm_secondLayer;
}

- (void)qyFunc_updateToday:(NSString *)today {
    self.qyParm_todayView.detailLabel.text = today;
}
- (void)qyFunc_updateYesterday:(NSString *)yesterday {
    self.qyParm_yesterdayView.detailLabel.text = yesterday;
}
- (void)qyFunc_updateLastWeak:(NSString *)lastWeak {
    self.qyParm_lastWeakView.detailLabel.text = lastWeak;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat viewWidth = self.width / 3;
    
    CGFloat todayViewX = 0;
    CGFloat todayViewY = kScaleWidth(10);
    CGFloat todayViewW = viewWidth;
    CGFloat todayViewH = self.height - todayViewY * 2;
    self.qyParm_todayView.frame = CGRectMake(todayViewX, todayViewY, todayViewW, todayViewH);
    
    CGFloat yesterdayViewX = viewWidth;
    CGFloat yesterdayViewY = todayViewY;
    CGFloat yesterdayViewW = viewWidth;
    CGFloat yesterdayViewH = todayViewH;
    self.qyParm_yesterdayView.frame = CGRectMake(yesterdayViewX, yesterdayViewY, yesterdayViewW, yesterdayViewH);
    
    CGFloat lastWeakViewX = viewWidth * 2;
    CGFloat lastWeakViewY = todayViewY;
    CGFloat lastWeakViewW = viewWidth;
    CGFloat lastWeakViewH = todayViewH;
    self.qyParm_lastWeakView.frame = CGRectMake(lastWeakViewX, lastWeakViewY, lastWeakViewW, lastWeakViewH);
    
    CGFloat firstLayerW = 0.5;
    CGFloat firstLayerH = kScaleWidth(25);
    CGFloat firstLayerX = self.qyParm_todayView.right - firstLayerW * 0.5;
    CGFloat firstLayerY = (self.height - firstLayerH) * 0.5;
    self.qyParm_firstLayer.frame = CGRectMake(firstLayerX, firstLayerY, firstLayerW, firstLayerH);
    
    CGFloat secondLayerW = firstLayerW;
    CGFloat secondLayerH = firstLayerH;
    CGFloat secondLayerX = self.qyParm_yesterdayView.right - firstLayerW * 0.5;
    CGFloat secondLayerY = (self.height - secondLayerH) * 0.5;
    self.qyParm_secondLayer.frame = CGRectMake(secondLayerX, secondLayerY, secondLayerW, secondLayerH);
}

@end
