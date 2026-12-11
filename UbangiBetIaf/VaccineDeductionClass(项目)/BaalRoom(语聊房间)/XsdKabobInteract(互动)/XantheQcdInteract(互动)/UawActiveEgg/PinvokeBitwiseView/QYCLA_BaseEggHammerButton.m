
#import "QYCLA_BaseEggHammerButton.h"

@interface QYCLA_BaseEggHammerButton ()

@property (nonatomic, weak) UIImageView *qyParm_hammerImageView;
@property (nonatomic, weak) UILabel *qyParm_countLabel;
@property (nonatomic, weak) UIImageView *qyParm_addImageView;

@end

@implementation QYCLA_BaseEggHammerButton

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.backgroundColor = kRGBColor(0xffffff, 0.2);
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setHammerCount:@"0"];




    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_hammerImageView = [[UIImageView alloc] init];
    qyParm_hammerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_hammer")];

    [self addSubview:qyParm_hammerImageView];
    self.qyParm_hammerImageView = qyParm_hammerImageView;
    
    UILabel *qyParm_countLabel = [[UILabel alloc] init];
    qyParm_countLabel.textColor = kColor(0xffffff);
    qyParm_countLabel.font = kGlobelRegularFont(13);
    
    [self addSubview:qyParm_countLabel];
    self.qyParm_countLabel = qyParm_countLabel;
    
    
    UIImageView *qyParm_addImageView = [[UIImageView alloc] init];
    qyParm_addImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_add")];

    [self addSubview:qyParm_addImageView];
    self.qyParm_addImageView = qyParm_addImageView;
}

- (void)qyFunc_setHammerCount:(NSString *)count {
    
    self.qyParm_countLabel.text = count;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    CGFloat hammerImageViewH = kScaleWidth(22);
    CGFloat hammerImageViewW = kScaleWidth(22);
    CGFloat hammerImageViewX = kScaleWidth(5);
    CGFloat hammerImageViewY = (self.height - hammerImageViewH) * 0.5;
    self.qyParm_hammerImageView.frame = CGRectMake(hammerImageViewX, hammerImageViewY, hammerImageViewW, hammerImageViewH);
    
    
    CGFloat countLabelX = self.qyParm_hammerImageView.right + kScaleWidth(3);
    CGFloat countLabelY = 0;
    CGFloat countLabelW = [self.qyParm_countLabel.text qyFunc_sizeWithFont:self.qyParm_countLabel.font].width;
    CGFloat countLabelH = self.height - countLabelY * 2;
    self.qyParm_countLabel.frame = CGRectMake(countLabelX, countLabelY, countLabelW, countLabelH);
 

    CGFloat addImageViewH = kScaleWidth(18);
    CGFloat addImageViewW = kScaleWidth(18);
    CGFloat addImageViewY = (self.height - addImageViewH) * 0.5;
    CGFloat addImageViewX = self.qyParm_countLabel.right + kScaleWidth(6);
    self.qyParm_addImageView.frame = CGRectMake(addImageViewX, addImageViewY, addImageViewW, addImageViewH);
    
    
    self.width = self.qyParm_addImageView.right + kScaleWidth(4);
    [self qyFunc_cornerAllCornersWithCornerRadius:self.height * 0.5];
    
}

@end
