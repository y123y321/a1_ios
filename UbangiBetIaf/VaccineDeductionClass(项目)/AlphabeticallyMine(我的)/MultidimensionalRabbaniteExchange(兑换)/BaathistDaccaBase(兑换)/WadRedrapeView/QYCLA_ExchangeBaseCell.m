
#import "QYCLA_ExchangeBaseCell.h"
#import "QYCLA_ExchangeBaseModel.h"

@interface QYCLA_ExchangeBaseCell ()
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_exchangeLabel;
@end
static NSString * const reuseId = @"QYCLA_ExchangeBaseCell";
@implementation QYCLA_ExchangeBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_ExchangeBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_ExchangeBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        
        [self qyFunc_setUpCell];
        
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];


    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor222;
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *qyParm_exchangeLabel = [[UILabel alloc] init];
    qyParm_exchangeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_exchangeLabel.font = kGlobelRegularFont(13);
    qyParm_exchangeLabel.textColor = kThemeColor;
    [self.contentView addSubview:qyParm_exchangeLabel];
    self.qyParm_exchangeLabel = qyParm_exchangeLabel;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_ExchangeBaseModel *)model {
    
    NSString *priceUnit = @"";




    NSString *priceUnit2 = @"";




    if ([model.category isEqualToString:kHMD("dot")] || [model.category isEqualToString:kHMD("cash")]) {

        priceUnit = kCoinName;
        priceUnit2 = kDotName;
    }else if ([model.category isEqualToString:kHMD("technician")]){


        priceUnit = kCoinName;
        priceUnit2 = kCoinNameTechnician;
    }else if ([model.category isEqualToString:kHMD("coin_to_technician")]){

        priceUnit = kCoinNameTechnician;
        priceUnit2 = kCoinName;
    }else if ([model.category isEqualToString:kHMD("dot_to_technician")]){

        priceUnit = kCoinNameTechnician;
        priceUnit2 = kDotName;
    }
    if ([model.category isEqualToString:kHMD("coin_to_technician")] || [model.category isEqualToString:kHMD("dot_to_technician")]) {

        [self.iconImageView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("technician_sweet_talk")]];


    }

    

    self.titleLabel.text = [NSString stringWithFormat:@"兑换%@%@", model.coin, priceUnit];
    self.qyParm_exchangeLabel.text = [NSString stringWithFormat:@"%@ %@", model.consume, priceUnit2];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat iconImageViewH = kScaleWidth(31);
    CGFloat iconImageViewX = kMargin16;
    CGFloat iconImageViewY = (self.height - iconImageViewH) * 0.5;
    CGFloat iconImageViewW = kScaleWidth(31);
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    CGFloat titleLabelX = self.iconImageView.right + kScaleWidth(11);
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = kScaleWidth(150);
    CGFloat titleLabelH = self.height - titleLabelY * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat exchangeLabelW = self.qyParm_btnWidth>0?self.qyParm_btnWidth:kScaleWidth(80);
    CGFloat exchangeLabelH = kScaleWidth(25);
    CGFloat exchangeLabelX = self.width - exchangeLabelW - kMargin16;
    CGFloat exchangeLabelY = (self.height - exchangeLabelH) * 0.5;
    self.qyParm_exchangeLabel.frame = CGRectMake(exchangeLabelX, exchangeLabelY, exchangeLabelW, exchangeLabelH);
    [self.qyParm_exchangeLabel qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.radius = YZERectSameCornerRadiusMake(exchangeLabelH * 0.5);
        rectCorner.borderWidth = 1;
        rectCorner.borderColor= kThemeColor;
    }];
}

- (CGFloat)qyParm_btnWidth{
    if (!_qyParm_btnWidth) {
        _qyParm_btnWidth = 0;
    }
    return _qyParm_btnWidth;
}

@end
