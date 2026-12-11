
#import "QYCLA_IntegralDetailCell.h"
#import "QYCLA_IntegralDetailModel.h"
@interface QYCLA_IntegralDetailCell ()

@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UILabel *qyParm_integralLabel;

@end

@implementation QYCLA_IntegralDetailCell

static NSString *const reuseId = @"QYCLA_IntegralDetailCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_IntegralDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_IntegralDetailCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.backgroundColor = kColor(0xffffff);
        
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textColor = kTitleColor222;
    detailLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kColor(0x9A999A);
    qyParm_timeLabel.font = kGlobelRegularFont(11);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *qyParm_integralLabel = [[UILabel alloc] init];
    qyParm_integralLabel.textAlignment = NSTextAlignmentRight;
    qyParm_integralLabel.textColor = kTitleColor222;
    qyParm_integralLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_integralLabel];
    self.qyParm_integralLabel = qyParm_integralLabel;
    
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_IntegralDetailModel *)model {
    
    self.detailLabel.text = model.remark;
    
    if ([model.score hasPrefix:@"-"]) {




        self.qyParm_integralLabel.text = [NSString stringWithFormat:@"%@积分", model.score];
    } else {
        self.qyParm_integralLabel.text = [NSString stringWithFormat:@"+%@积分", model.score];
    }

    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnDateFromTimeStamp];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];

    
    CGFloat nameLabelH = kScaleWidth(16);
    CGFloat timeLabelH = kScaleWidth(13);
    CGFloat margin = kScaleWidth(5);
    
    CGFloat detailLabelW = kScaleWidth(100);
    CGFloat detailLabelX = self.width - detailLabelW - kMargin16;
    CGFloat detailLabelY = 0;
    CGFloat detailLabelH = self.height - detailLabelY * 2;
    self.qyParm_integralLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    
    CGFloat nameLabelX = kMargin16;
    CGFloat nameLabelY = (self.height - (nameLabelH + timeLabelH + margin)) * 0.5;
    CGFloat nameLabelW = detailLabelX - nameLabelX - kMargin16;
    self.detailLabel.frame = CGRectMake(nameLabelX, nameLabelY, nameLabelW, nameLabelH);
    
    CGFloat timeLabelX = nameLabelX;
    CGFloat timeLabelY = self.detailLabel.bottom + margin;
    CGFloat timeLabelW = nameLabelW;
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    
    
    
}

@end
