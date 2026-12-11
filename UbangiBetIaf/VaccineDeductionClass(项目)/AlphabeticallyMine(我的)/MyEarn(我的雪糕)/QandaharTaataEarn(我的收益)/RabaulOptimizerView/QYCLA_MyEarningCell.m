
#import "QYCLA_MyEarningCell.h"
#import "QYCLA_MyEarningModel.h"

@interface QYCLA_MyEarningCell ()

@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_subTitleLabel;
@end


static NSString * const reuseId = @"QYCLA_MyEarningCell";
@implementation QYCLA_MyEarningCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyEarningCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyEarningCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    
    UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelMediumFont(19);
    titleLabel.textColor = kColor(0xffffff);
    [qyParm_backgroundImageView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    
    UILabel *qyParm_subTitleLabel = [[UILabel alloc] init];
    qyParm_subTitleLabel.font = kGlobelMediumFont(17);
    qyParm_subTitleLabel.textColor = kColor(0xffffff);
    [qyParm_backgroundImageView addSubview:qyParm_subTitleLabel];
    self.qyParm_subTitleLabel = qyParm_subTitleLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_MyEarningModel *)model {
    
    self.qyParm_backgroundImageView.image = [QYCLA_Image qyFunc_imageNamed:model.imageName];
    
    NSShadow *shadow = [[NSShadow alloc] init];
    shadow.shadowBlurRadius = 1.0;
    shadow.shadowOffset = CGSizeMake(0, 1);
    
    
    if (model.type == YZEMyEarningGift) {
        shadow.shadowColor = kRGBColor(0x00CF9F, 0.5);
    } else if (model.type == YZEMyEarningShare) {
        shadow.shadowColor = kRGBColor(0xF185DC, 0.5);
    } else if (model.type == YZEMyEarningWithdraw) {
        shadow.shadowColor = kRGBColor(0x4B00CC, 0.5);
    } else {
        shadow.shadowColor = kRGBColor(0x000000, 0.3);
    }
    
    
    
    self.titleLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSShadowAttributeName : shadow} text:model.title];
    
    
    if (model.subTitle.isNotBlank) {
        self.qyParm_subTitleLabel.hidden = NO;
        self.qyParm_subTitleLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSShadowAttributeName : shadow} text:model.subTitle];
    } else {
        self.qyParm_subTitleLabel.hidden = YES;
    }
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat backgroundImageViewW = kScaleWidth(342);
    CGFloat backgroundImageViewH = kScaleWidth(126);
    CGFloat backgroundImageViewX = (self.width - backgroundImageViewW) * 0.5;
    CGFloat backgroundImageViewY = (self.height - backgroundImageViewH) * 0.5;
    self.qyParm_backgroundImageView.frame = CGRectMake(backgroundImageViewX, backgroundImageViewY, backgroundImageViewW, backgroundImageViewH);
    
    
    CGFloat subTitleLabelH = kScaleWidth(18);
    CGFloat titleLabelH = kScaleWidth(20);
    CGFloat margin = kScaleWidth(13);
    
    
     CGFloat titleLabelY = (backgroundImageViewH - (subTitleLabelH + titleLabelH + margin)) * 0.5;
    if (!self.qyParm_subTitleLabel.text.isNotBlank) {
        titleLabelY = (backgroundImageViewH - titleLabelH) * 0.5;
    }
    
    CGFloat titleLabelX = kScaleWidth(33);
    CGFloat titleLabelW = backgroundImageViewW - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    if (!self.qyParm_subTitleLabel.text.isNotBlank) {
        self.qyParm_subTitleLabel.frame = CGRectZero;
    } else {
        CGFloat subTitleLabelX = titleLabelX;
        CGFloat subTitleLabelY = self.titleLabel.bottom + margin;;
        CGFloat subTitleLabelW = titleLabelW;
        self.qyParm_subTitleLabel.frame = CGRectMake(subTitleLabelX, subTitleLabelY, subTitleLabelW, subTitleLabelH);
    }
    
    
}

@end
