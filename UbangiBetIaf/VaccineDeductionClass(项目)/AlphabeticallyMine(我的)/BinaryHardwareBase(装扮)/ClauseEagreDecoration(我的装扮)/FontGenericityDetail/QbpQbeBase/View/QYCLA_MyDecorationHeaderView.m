
#import "QYCLA_MyDecorationHeaderView.h"

@interface QYCLA_MyDecorationHeaderView ()


@property (nonatomic, weak) UILabel *titleLabel;

@end

@implementation QYCLA_MyDecorationHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIView *containerView = [[UIImageView alloc] init];
    containerView.backgroundColor = kColor(0xF0F0F0);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(14);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
}

- (void)qyFunc_setTitle:(NSString *)title {
    self.titleLabel.text = title;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_MyDecorationBaseModel *)model {
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containerViewX = kScaleWidth(16);
    CGFloat containerViewY = kScaleWidth(15);
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(155);
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
    
    
    CGFloat titleLabelX = containerViewX;
    CGFloat titleLabelY = self.containerView.bottom + kScaleWidth(15);
    CGFloat titleLabelW = self.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(15);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
}


@end
