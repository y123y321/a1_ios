
#import "QYCLA_ExchangeBaseHeaderView.h"

@interface QYCLA_ExchangeBaseHeaderView ()

@property (nonatomic, weak) UIImageView *qyParm_containerImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_earningLabel;
@property (nonatomic, weak) UILabel *qyParm_exchangeTitleLabel;

@end

@implementation QYCLA_ExchangeBaseHeaderView


- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
  
    }
    return self;
}
- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_containerImageView = [[UIImageView alloc] init];
    qyParm_containerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_exchange_background")];

    [self addSubview:qyParm_containerImageView];
    self.qyParm_containerImageView = qyParm_containerImageView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kColor(0xFFFFFF);
    titleLabel.font = kGlobelMediumFont(13);
    titleLabel.text = [NSString stringWithFormat:@"可兑换%@数量", kDotName];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [qyParm_containerImageView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *qyParm_earningLabel = [[UILabel alloc] init];
    qyParm_earningLabel.textColor = kColor(0xFFFFFF);
    qyParm_earningLabel.font = kGlobelMediumFont(25);
    qyParm_earningLabel.textAlignment = NSTextAlignmentCenter;
    [qyParm_containerImageView addSubview:qyParm_earningLabel];
    self.qyParm_earningLabel = qyParm_earningLabel;
    
    
}

- (void)qyFunc_updateShareEarningWithEarning:(NSString *)earning {

    self.qyParm_earningLabel.text = [earning qyFunc_getPriceTwoFloat];
    
}
- (void)setPriceUnit:(NSString *)priceUnit{
    [self.titleLabel setText:[NSString stringWithFormat:@"可兑换%@数量", priceUnit]];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = 0;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(94);
    self.qyParm_containerImageView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
   
    
    
    CGFloat titleLabelH = kScaleWidth(15);
    CGFloat earningLabelH = kScaleWidth(23);
    CGFloat margin = kScaleWidth(10);
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = (containerViewH - (titleLabelH + earningLabelH + margin)) * 0.5;
    CGFloat titleLabelW = containerViewW - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat earningLabelX = titleLabelX;
    CGFloat earningLabelY = self.titleLabel.bottom + margin;
    CGFloat earningLabelW = titleLabelW;
    self.qyParm_earningLabel.frame = CGRectMake(earningLabelX, earningLabelY, earningLabelW, earningLabelH);
    
    
}

@end
