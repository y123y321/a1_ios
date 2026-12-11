
#import "QYCLA_NumberBaseCell.h"
@interface QYCLA_NumberBaseCell ()
@property (nonatomic, weak) UIImageView *qyParm_cardImageView;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIView *numberView;
@property (nonatomic, weak) UIImageView *qyParm_prettyIcon;
@property (nonatomic, weak) UIView *shadowView;
@property (nonatomic, weak) UILabel *numberLabel;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UIImageView *qyParm_coinImageView;
@property (nonatomic, weak) UILabel *qyParm_coinLabel;
@property (nonatomic, strong) QYCLA_NumberBaseModel *model;
@end

@implementation QYCLA_NumberBaseCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {

    UIImageView *qyParm_cardImageView = [[UIImageView alloc] init];
    qyParm_cardImageView.image = [kHMD("decoration_base_card_normal_deselect") qyFunc_defaultCapInsetsResizableImage];

    [self.contentView addSubview:qyParm_cardImageView];
    self.qyParm_cardImageView = qyParm_cardImageView;
    
    
    UIView *containerView = [[UIView alloc] init];
    containerView.layer.cornerRadius = kScaleWidth(5);
    containerView.layer.masksToBounds = YES;
    containerView.layer.borderColor = kThemeColor.CGColor;
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    
    
    
    UIView *numberView = [[UIView alloc] init];
    numberView.backgroundColor = kColor(0xFFF7FF);
    [containerView addSubview:numberView];
    self.numberView = numberView;
    
    
    UIView *shadowView = [[UIView alloc] init];
    shadowView.layer.shadowColor = kRGBColor(0xF8CC00, 0.45).CGColor;
    shadowView.layer.shadowOffset = CGSizeMake(0, 0);
    shadowView.layer.shadowRadius = 2;
    shadowView.layer.shadowOpacity = 1;
    [numberView addSubview:shadowView];
    self.shadowView = shadowView;
    
    
    
    UIImageView *qyParm_prettyIcon = [[UIImageView alloc] init];
    qyParm_prettyIcon.image = [QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")];

    [numberView addSubview:qyParm_prettyIcon];
    self.qyParm_prettyIcon = qyParm_prettyIcon;
    
    
    UILabel *numberLabel = [[UILabel alloc] init];
    numberLabel.font = kGlobelMediumFont(19);
    [numberView addSubview:numberLabel];
    self.numberLabel = numberLabel;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.textColor = kTitleColor222;
    qyParm_nameLabel.font = kGlobelRegularFont(13);
    qyParm_nameLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
    UIImageView *qyParm_coinImageView = [[UIImageView alloc] init];
    qyParm_coinImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];


    [containerView addSubview:qyParm_coinImageView];
    self.qyParm_coinImageView = qyParm_coinImageView;
    
    
    UILabel *qyParm_coinLabel = [[UILabel alloc] init];
    qyParm_coinLabel.textColor = kTitleColor666;
    qyParm_coinLabel.font = kGlobelRegularFont(12);
    [containerView addSubview:qyParm_coinLabel];
    self.qyParm_coinLabel = qyParm_coinLabel;
    
    
    
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_NumberBaseModel *)model {
    self.model = model;
    if (model.isSelect) {
        self.containerView.layer.borderWidth = 1.5;
        self.numberLabel.textColor = kColor(0xFF6600);
    } else {
      
        self.containerView.layer.borderWidth = 0;
        self.numberLabel.textColor = kTitleColor222;
    }
    
    self.numberLabel.text = model.special_number;
    
    self.qyParm_nameLabel.text = model.special_number_name;
    
    self.qyParm_coinLabel.text = model.special_number_coin;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_cardImageView.frame = self.bounds;
    
    CGFloat containerViewX = kScaleWidth(2);
    CGFloat containerViewY = kScaleWidth(2);
    
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = self.height - containerViewY * 2;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    CGFloat numberViewX = 0;
    CGFloat numberViewY = 0;
    CGFloat numberViewW = containerViewW - numberViewX * 2;
    CGFloat numberViewH = kScaleWidth(72);
    self.numberView.frame = CGRectMake(numberViewX, numberViewY, numberViewW, numberViewH);
    
    
    CGFloat numberLabelW = [self.numberLabel.text qyFunc_sizeWithFont:self.numberLabel.font].width;
    CGFloat prettyLabelW = kScaleWidth(17);
    CGFloat numberAndPrettyMarginW = kScaleWidth(8);
    
    CGFloat prettyLabelH = kScaleWidth(17);
    CGFloat prettyLabelX = (numberViewW - numberLabelW - prettyLabelW - numberAndPrettyMarginW) * 0.5;
    CGFloat prettyLabelY = (numberViewH - prettyLabelH) * 0.5;
    self.qyParm_prettyIcon.frame = CGRectMake(prettyLabelX, prettyLabelY, prettyLabelW, prettyLabelH);
    
    CGFloat numberLabelH = kScaleWidth(18);
    CGFloat numberLabelX = self.qyParm_prettyIcon.right + numberAndPrettyMarginW;
    CGFloat numberLabelY = (numberViewH - numberLabelH) * 0.5;
    self.numberLabel.frame = CGRectMake(numberLabelX, numberLabelY, numberLabelW, numberLabelH);
    
    
    CGFloat nameLabelH = kScaleWidth(15);
    CGFloat marginH = kScaleWidth(7);
    CGFloat coinLabelH = kScaleWidth(14);
    CGFloat marginW = kScaleWidth(5);
    CGFloat coinImageViewW = kScaleWidth(16);
    CGFloat coinLabelW = [self.qyParm_coinLabel.text qyFunc_sizeWithFont:self.qyParm_coinLabel.font].width;
     
     
    
     
    CGFloat nameLabelX = 0;
    CGFloat nameLabelY = numberViewY + numberViewH + (containerViewH - numberViewH - nameLabelH - marginH - coinLabelH) * 0.5;
    CGFloat nameLabelW = containerViewW - nameLabelX * 2;
    self.qyParm_nameLabel.frame = CGRectMake(nameLabelX, nameLabelY, nameLabelW, nameLabelH);
     
     
    
    CGFloat coinLabelY = self.qyParm_nameLabel.bottom + marginH;
     
    
    CGFloat coinImageViewH = kScaleWidth(16);
    CGFloat coinImageViewX = (containerViewW - marginW - coinImageViewW - coinLabelW) * 0.5;
    CGFloat coinImageViewY = coinLabelY + (coinLabelH - coinImageViewH) * 0.5;
     self.qyParm_coinImageView.frame = CGRectMake(coinImageViewX, coinImageViewY, coinImageViewW, coinImageViewH);
          
    CGFloat coinLabelX = self.qyParm_coinImageView.right + marginW;
     
    self.qyParm_coinLabel.frame = CGRectMake(coinLabelX, coinLabelY, coinLabelW, coinLabelH);
    
}

@end
