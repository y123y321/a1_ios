
#import "QYCLA_ExchangeRecordCell.h"
#import "QYCLA_ExchangeRecordModel.h"

@interface QYCLA_ExchangeRecordCell ()
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UILabel *qyParm_exchangeLabel;
@end
static NSString * const reuseId = @"QYCLA_ExchangeRecordCell";
@implementation QYCLA_ExchangeRecordCell


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_ExchangeRecordCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_ExchangeRecordCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor222;
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.font = kGlobelRegularFont(11);
    qyParm_timeLabel.textColor = kColor(0x9A999A);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    
    UILabel *qyParm_exchangeLabel = [[UILabel alloc] init];
    qyParm_exchangeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_exchangeLabel.font = kGlobelRegularFont(14);
    qyParm_exchangeLabel.textColor = kTitleColor222;
    [self.contentView addSubview:qyParm_exchangeLabel];
    self.qyParm_exchangeLabel = qyParm_exchangeLabel;
    
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_ExchangeRecordModel *)model withCategory:(nonnull NSString *)category {
    
    
    
    self.qyParm_exchangeLabel.text = [NSString stringWithFormat:@"-%@", model.consume];
    
    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnTodayDateFromTimeStamp];
    
    if ([category isEqualToString:kHMD("dot")] || [category isEqualToString:kHMD("cash")] || [category isEqualToString:kHMD("technician")]) {


        self.titleLabel.text = [NSString stringWithFormat:@"兑换%@%@", model.coin, kCoinName];
    }else if ([category isEqualToString:kHMD("coin_to_technician")] || [category isEqualToString:kHMD("dot_to_technician")]){

        self.titleLabel.text = [NSString stringWithFormat:@"兑换%@%@", model.coin, kCoinNameTechnician];
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelH = kScaleWidth(16);
    CGFloat timeLabelH = kScaleWidth(13);
    CGFloat margin = kScaleWidth(7);
    
    CGFloat titleLabelX = kMargin16;
    CGFloat titleLabelY = (self.height - (titleLabelH + timeLabelH + margin)) * 0.5;
    CGFloat titleLabelW = kScaleWidth(150);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat timeLabelX = kMargin16;
    CGFloat timeLabelY = self.titleLabel.bottom + margin;
    CGFloat timeLabelW = titleLabelW;
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    
    
    CGFloat exchangeLabelW = kScaleWidth(100);
    CGFloat exchangeLabelX = self.width - exchangeLabelW - kMargin16;
    CGFloat exchangeLabelY = 0;
    CGFloat exchangeLabelH = self.height - exchangeLabelY * 2;
    self.qyParm_exchangeLabel.frame = CGRectMake(exchangeLabelX, exchangeLabelY, exchangeLabelW, exchangeLabelH);
    
}

@end
