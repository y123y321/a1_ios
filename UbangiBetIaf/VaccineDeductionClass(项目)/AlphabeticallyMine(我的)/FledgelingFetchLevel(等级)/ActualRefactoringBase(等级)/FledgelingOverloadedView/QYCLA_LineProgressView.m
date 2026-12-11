
#import "QYCLA_LineProgressView.h"

@interface QYCLA_LineProgressView ()
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *qyParm_progressLabel;
@property (nonatomic, weak) UIImageView *imageView;
@end

@implementation QYCLA_LineProgressView {
    
    CAShapeLayer* _layer;
    
}

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self setupView];
    }
    return self;
}



-(void)setupView{
    
    CGFloat width =self.bounds.size.width;
    
    CGFloat height = self.bounds.size.height;
    
    
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = self.bounds;
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIBezierPath * bezierPath = [[UIBezierPath alloc]init];
    
    [bezierPath moveToPoint:CGPointMake(0, height/2)];
    
    [bezierPath addLineToPoint:CGPointMake(width, height/2)];
    
    _layer = [CAShapeLayer layer];
    
    _layer.path= bezierPath.CGPath;
    
    _layer.fillColor = [UIColor clearColor].CGColor;
    
    _layer.strokeEnd = 0;
    
    _layer.strokeColor = kColor(0xffb8bb).CGColor;
    
    _layer.lineWidth = height;
    
    _layer.lineCap = kHMD("round");

    
    [containerView.layer addSublayer:_layer];
    
    containerView.layer.cornerRadius=  height/2;
    
    containerView.layer.borderWidth = 1;
    
    containerView.layer.borderColor = kColor(0xff9a9e).CGColor;
    
    containerView.clipsToBounds = YES;
    
    containerView.backgroundColor = kColor(0xF2F2F2);
    
    UILabel *qyParm_progressLabel = [[UILabel alloc] init];
    qyParm_progressLabel.frame = self.bounds;
    qyParm_progressLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_progressLabel.font = kGlobelMediumFont(10);
    qyParm_progressLabel.textColor = kColor(0xffffff);
    [containerView addSubview:qyParm_progressLabel];
    self.qyParm_progressLabel = qyParm_progressLabel;
    
    
    CGFloat imageViewW = kScaleWidth(10);
    CGFloat imageViewH = kScaleWidth(10);
    CGFloat imageViewX = 0;
    CGFloat imageViewY = (self.height - imageViewH) * 0.5;
    CGRect imageViewF = CGRectMake(imageViewX, imageViewY, imageViewW, imageViewH);
    UIImageView *imageView = [[UIImageView alloc] init];
    imageView.frame = imageViewF;
    [self addSubview:imageView];
    self.imageView = imageView;
    
    
}

-(void)setQyParm_progressValue:(float)qyParm_progressValue {
    _qyParm_progressValue = qyParm_progressValue;
    
    if (qyParm_progressValue >= 1) {
        _qyParm_progressValue = 1;
    }
    
    _layer.strokeEnd = qyParm_progressValue;
    
    CGFloat progressWith = self.bounds.size.width * qyParm_progressValue;
    
    if (progressWith <= self.imageView.width * 0.5) {
        self.imageView.left = 0;
    } else {
        self.imageView.left = progressWith - self.imageView.width * 0.5;
    }
}

- (void)qyFunc_progressText:(NSString *)text {
    self.qyParm_progressLabel.text = text;
}

- (void)qyFunc_setProgressIcon:(NSString *)imageName {
    self.imageView.image = [QYCLA_Image qyFunc_imageNamed:imageName];
}

- (void)setQyParm_backColor:(UIColor *)qyParm_backColor {
    _qyParm_backColor = qyParm_backColor;
    self.backgroundColor = qyParm_backColor;
}

- (void)setQyParm_progressColor:(UIColor *)qyParm_progressColor {
    _qyParm_progressColor = qyParm_progressColor;
    _layer.strokeColor = qyParm_progressColor.CGColor;
}

- (void)setTitleColor:(UIColor *)titleColor {
    _titleColor = titleColor;
    self.qyParm_progressLabel.textColor = titleColor;
}

- (void)setBorderColor:(UIColor *)borderColor {
    _borderColor = borderColor;
    self.layer.borderColor = borderColor.CGColor;
}


@end
