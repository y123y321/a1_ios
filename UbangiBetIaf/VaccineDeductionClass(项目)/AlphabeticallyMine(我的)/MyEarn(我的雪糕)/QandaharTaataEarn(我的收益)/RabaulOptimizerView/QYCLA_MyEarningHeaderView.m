
#import "QYCLA_MyEarningHeaderView.h"

@interface QYCLA_MyEarningHeaderView ()

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_earningLabel;
@property (nonatomic, weak) CALayer *qyParm_lineLayer;


@end

@implementation QYCLA_MyEarningHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_updateEaring];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = [NSString stringWithFormat:@"总%@", kDotName];
    titleLabel.textColor = kTitleColor666;
    titleLabel.font = kGlobelMediumFont(13);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_earningLabel = [[UILabel alloc] init];
    
    qyParm_earningLabel.textColor = kTitleColor222;
    qyParm_earningLabel.font = kGlobelMediumFont(25);
    qyParm_earningLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_earningLabel];
    self.qyParm_earningLabel = qyParm_earningLabel;
    
    CALayer *qyParm_lineLayer = [CALayer layer];
    qyParm_lineLayer.backgroundColor = kLineColor.CGColor;
    [self.layer addSublayer:qyParm_lineLayer];
    self.qyParm_lineLayer = qyParm_lineLayer;
}

- (void)qyFunc_updateEaring {
    
    self.qyParm_earningLabel.text = [NSString stringWithFormat:kHMD("%.2f"), [[QYCLA_UserDefaults qyFunc_getUserModel].user_dot floatValue] + [[QYCLA_UserDefaults qyFunc_getUserModel].user_cash floatValue]];;

    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelH = kScaleWidth(15);
    CGFloat earningLabelH = kScaleWidth(29);
    CGFloat margin = kScaleWidth(7);
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = (self.height - (titleLabelH + earningLabelH + margin)) * 0.5;
    CGFloat titleLabelW = self.width - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat earningLabelX = titleLabelX;
    CGFloat earningLabelY = self.titleLabel.bottom + margin;
    CGFloat earningLabelW = titleLabelW;
    self.qyParm_earningLabel.frame = CGRectMake(earningLabelX, earningLabelY, earningLabelW, earningLabelH);
    
    
    CGFloat lineLayerH = 0.5;
    CGFloat lineLayerX = titleLabelX;
    CGFloat lineLayerY = self.height - lineLayerH;
    CGFloat lineLayerW = titleLabelW;
    self.qyParm_lineLayer.frame = CGRectMake(lineLayerX, lineLayerY, lineLayerW, lineLayerH);
}

@end
