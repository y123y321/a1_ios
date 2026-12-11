
#import "QYCLA_IntegralDecorationBaseSectionView.h"
#import "QYCLA_IntegralDecorationSectionModel.h"
@interface QYCLA_IntegralDecorationBaseSectionView ()
@property (nonatomic, weak) UIImageView *qyParm_backImage;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_moreButton;
@property (nonatomic, strong) QYCLA_IntegralDecorationSectionModel *model;

@property (nonatomic, weak) UILabel *qyParm_subTitleLabel;

@end

@implementation QYCLA_IntegralDecorationBaseSectionView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_backImage = [[UIImageView alloc] init];
    qyParm_backImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("integral_section_back")];

    [self addSubview:qyParm_backImage];
    self.qyParm_backImage = qyParm_backImage;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelMediumFont(16);
    titleLabel.textColor = kTitleColor222;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIButton *qyParm_moreButton = [[UIButton alloc] init];
    qyParm_moreButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_moreButton setTitle:@"查看更多" forState:UIControlStateNormal];
    [qyParm_moreButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [qyParm_moreButton addTarget:self action:@selector(qyFunc_more) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_moreButton];
    self.qyParm_moreButton = qyParm_moreButton;
    
    
    UILabel *qyParm_subTitleLabel = [[UILabel alloc] init];
    qyParm_subTitleLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_subTitleLabel.font = kGlobelMediumFont(16);
    qyParm_subTitleLabel.textColor = kTitleColor222;
    [self addSubview:qyParm_subTitleLabel];
    self.qyParm_subTitleLabel = qyParm_subTitleLabel;
    
}





- (void)qyFunc_setTitleWithModel:(QYCLA_IntegralDecorationSectionModel *)model {
    self.model = model;
    self.titleLabel.text = model.title;
}

- (void)qyFunc_setTitle:(NSString *)title :(NSString *)qyParm_subTitle :(BOOL)hideMore{
    self.titleLabel.text = title;
    self.qyParm_moreButton.hidden = hideMore;
    self.qyParm_subTitleLabel.hidden = !qyParm_subTitle.isNotBlank;
    self.qyParm_subTitleLabel.text = qyParm_subTitle;
    self.qyParm_backImage.hidden = !title.isNotBlank;
}


- (void)qyFunc_more {
    
    if (self.qyParm_moreHandler) {
        self.qyParm_moreHandler(self.model);
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat backImageW = kScaleWidth(109);
    CGFloat backImageH = kScaleWidth(22);
    CGFloat backImageX = (self.width - backImageW) * 0.5;
    CGFloat backImageY = kScaleWidth(56 - 22) * 0.5;
    self.qyParm_backImage.frame = CGRectMake(backImageX, backImageY, backImageW, backImageH);
    
    
    CGFloat titleLabelX = backImageX;
    CGFloat titleLabelY = backImageY + kScaleWidth(1);
    CGFloat titleLabelW = backImageW;
    CGFloat titleLabelH = kScaleWidth(21);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat moreButtonW = kScaleWidth(80);
    CGFloat moreButtonX = self.width - moreButtonW;
    CGFloat moreButtonY = backImageY;
    CGFloat moreButtonH = backImageH;
    self.qyParm_moreButton.frame = CGRectMake(moreButtonX, moreButtonY, moreButtonW, moreButtonH);
    
    CGFloat subTitleLabelX = kMargin16;
    CGFloat subTitleLabelY = titleLabelY + kScaleWidth(7) + titleLabelH;
    CGFloat subTitleLabelW = kScaleWidth(50);
    CGFloat subTitleLabelH = kScaleWidth(21);
    
    if (!self.titleLabel.text.isNotBlank) {
        subTitleLabelY = kScaleWidth(38 - 21) * 0.5;
    }
    
    self.qyParm_subTitleLabel.frame = CGRectMake(subTitleLabelX, subTitleLabelY, subTitleLabelW, subTitleLabelH);
}

@end
