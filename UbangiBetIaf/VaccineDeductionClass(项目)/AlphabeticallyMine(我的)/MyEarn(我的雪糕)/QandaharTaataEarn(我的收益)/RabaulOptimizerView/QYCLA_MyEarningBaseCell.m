
#import "QYCLA_MyEarningBaseCell.h"

@interface QYCLA_MyEarningBaseCell ()

@end
static NSString * const reuseId = @"QYCLA_MyEarningBaseCell";
@implementation QYCLA_MyEarningBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyEarningBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyEarningBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.font = kGlobelRegularFont(14);
    qyParm_nameLabel.textColor = kTitleColor222;
    [self.contentView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    qyParm_timeLabel.textColor = kTitleColor666;
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textAlignment = NSTextAlignmentRight;
    detailLabel.font = kGlobelRegularFont(12);
    detailLabel.textColor = kTitleColor222;
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat iconImageViewW = kScaleWidth(36);
    CGFloat iconImageViewH = kScaleWidth(36);
    CGFloat iconImageViewX = kMargin16;
    CGFloat iconImageViewY = (self.height - iconImageViewH) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    CGFloat nameLabelH = kScaleWidth(16);
    CGFloat timeLabelH = kScaleWidth(12);
    CGFloat margin = kScaleWidth(12);
    
    
    CGFloat nameLabelX = self.iconImageView.right + kMargin16;
    CGFloat nameLabelY = (self.height - (nameLabelH + timeLabelH + margin)) * 0.5;
    CGFloat nameLabelW = kScaleWidth(150);
    self.qyParm_nameLabel.frame = CGRectMake(nameLabelX, nameLabelY, nameLabelW, nameLabelH);
    
    CGFloat timeLabelX = nameLabelX;
    CGFloat timeLabelY = self.qyParm_nameLabel.bottom + margin;
    CGFloat timeLabelW = nameLabelW;
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    
    
    CGFloat detailLabelW = kScaleWidth(100);
    CGFloat detailLabelX = self.width - detailLabelW - kMargin16;
    CGFloat detailLabelY = 0;
    CGFloat detailLabelH = self.height - detailLabelY * 2;
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
}

@end
