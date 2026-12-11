
#import "QYCLA_VoiceRoomTotalDetailCell.h"
#import "QYCLA_VoiceRoomTotalDetailModel.h"
@interface QYCLA_VoiceRoomTotalDetailCell ()

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;

@end

@implementation QYCLA_VoiceRoomTotalDetailCell

static NSString *const reuseId = @"QYCLA_VoiceRoomTotalDetailCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomTotalDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomTotalDetailCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;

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
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor222;
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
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

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomTotalDetailModel *)model {
    
    self.titleLabel.text = model.gift_name;
    
    self.detailLabel.text = [NSString stringWithFormat:@"%@%@", model.total_coin, kCoinName];
    
    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnDateFromTimeStamp];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelH = kScaleWidth(16);
    CGFloat timeLabelH = kScaleWidth(12);
    CGFloat margin = kScaleWidth(12);
    
    
    CGFloat titleLabelX = kMargin16;
    CGFloat titleLabelY = (self.height - (titleLabelH + timeLabelH + margin)) * 0.5;
    CGFloat titleLabelW = kScaleWidth(150);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat timeLabelX = titleLabelX;
    CGFloat timeLabelY = self.titleLabel.bottom + margin;
    CGFloat timeLabelW = titleLabelW;
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    
    
    CGFloat detailLabelW = kScaleWidth(150);
    CGFloat detailLabelX = self.width - detailLabelW - kMargin16;
    CGFloat detailLabelY = 0;
    CGFloat detailLabelH = self.height - detailLabelY * 2;
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
}

@end
