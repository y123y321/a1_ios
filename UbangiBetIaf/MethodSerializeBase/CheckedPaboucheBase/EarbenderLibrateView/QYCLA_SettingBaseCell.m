
#import "QYCLA_SettingBaseCell.h"

@interface QYCLA_SettingBaseCell ()
@property (nonatomic, weak) UIImageView *arrowImageView;
@property (nonatomic, strong) QYCLA_SettingBaseLayout *layout;
@end

static NSString *const reuseId = @"QYCLA_SettingBaseCell";
@implementation QYCLA_SettingBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_SettingBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_SettingBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self qyFunc_setUpCell];
    }
    return self;
    
}

- (void)qyFunc_setUpCell {
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    UIImageView *arrowImageView = [[UIImageView alloc] init];
    arrowImageView.image = kIMAGEMake(kHMD("right_new"));
    [self.contentView addSubview:arrowImageView];
    self.arrowImageView = arrowImageView;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SettingBaseLayout *)layout {
    self.layout = layout;


    self.titleLabel.text = layout.qyParm_baseModel.title;
    
    self.detailLabel.text = layout.qyParm_baseModel.detail;
    self.detailLabel.textColor = layout.qyParm_baseModel.detailColor;
    
  
    self.arrowImageView.hidden = !layout.qyParm_baseModel.showArrow;
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    self.titleLabel.frame = self.layout.qyParm_titleLayout;
    
    self.detailLabel.frame = self.layout.qyParm_detailLayout;
    
    self.arrowImageView.frame = self.layout.qyParm_arrowLayout;
}

- (void)setFrame:(CGRect)frame{
    frame.origin.x = kScaleWidth(16);
    frame.size.width -= 2*kScaleWidth(16);

    [super setFrame:frame];
}
@end
