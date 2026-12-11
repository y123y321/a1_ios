
#import "QYCLA_MyEarningSectionView.h"

@interface QYCLA_MyEarningSectionView ()
@property (nonatomic, weak) CALayer *qyParm_lineLayer;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) CALayer *bottomLayer;
@end

@implementation QYCLA_MyEarningSectionView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}



- (void)qyFunc_setUpView {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    CALayer *qyParm_lineLayer = [[CALayer alloc] init];
    [self.layer addSublayer:qyParm_lineLayer];
    self.qyParm_lineLayer = qyParm_lineLayer;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = [NSString stringWithFormat:@"%@明细", kDotName];
    titleLabel.font = kGlobelMediumFont(16);
    titleLabel.textColor = kTitleColor222;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    CALayer *bottomLayer = [[CALayer alloc] init];
    bottomLayer.backgroundColor = kLineColor.CGColor;
    [self.layer addSublayer:bottomLayer];
    self.bottomLayer = bottomLayer;
}

- (void)setLineColor:(UIColor *)lineColor {
    _lineColor = lineColor;
    
    self.qyParm_lineLayer.backgroundColor = lineColor.CGColor;
}

- (void)setImageName:(NSString *)imageName {
    _imageName = imageName;
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:imageName];
    
    
    [self setNeedsLayout];
    [self layoutSubviews];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    
    CGFloat temple = 0;
    CGFloat height = kScaleWidth(22);
    CGFloat y = kScaleWidth(16);
    if (self.iconImageView.image != nil) {
        
        CGFloat iconImageViewX = kScaleWidth(16);
        CGFloat iconImageViewY = kScaleWidth(16);
        CGFloat iconImageViewW = kScaleWidth(22);
        CGFloat iconImageViewH = kScaleWidth(22);
        self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
        
        temple = self.iconImageView.right + kScaleWidth(10);
        
    } else {
        CGFloat lineLayerX = 0;
        CGFloat lineLayerY = kScaleWidth(16);
        CGFloat lineLayerW = kScaleWidth(2);
        CGFloat lineLayerH = kScaleWidth(22);
        self.qyParm_lineLayer.frame = CGRectMake(lineLayerX, lineLayerY, lineLayerW, lineLayerH);
        
        temple = self.qyParm_lineLayer.right + kScaleWidth(14);
    }
    
    CGFloat titleLabelW = kScaleWidth(100);
    CGFloat titleLabelH = kScaleWidth(17);
    CGFloat titleLabelX = temple;
    CGFloat titleLabelY = y + (height - titleLabelH) * 0.5;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat bottomLayerH = 0.5;
    CGFloat bottomLayerX = 0;
    CGFloat bottomLayerY = self.height - bottomLayerH;
    CGFloat bottomLayerW = self.width - bottomLayerX * 2;
    self.bottomLayer.frame = CGRectMake(bottomLayerX, bottomLayerY, bottomLayerW, bottomLayerH);
    
}

@end
