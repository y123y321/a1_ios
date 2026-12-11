
#import "QYCLA_InteractMessageCell.h"
#import "QYCLA_InteractMessageModel.h"

@interface QYCLA_InteractMessageCell ()
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, strong) QYCLA_InteractMessageModel *model;
@end

static NSString * const reuseId = @"QYCLA_InteractMessageCell";
@implementation QYCLA_InteractMessageCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_InteractMessageCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_InteractMessageCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor222;
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    

    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.font = kGlobelRegularFont(12);
    detailLabel.textColor = kTitleColor999;
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    qyParm_timeLabel.textColor = kTitleColor999;
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_InteractMessageModel *)model {
    self.model = model;
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    self.titleLabel.text = model.user_nickname;
    self.detailLabel.text = model.content;
    self.qyParm_timeLabel.text = [model.update_time qyFunc_returnChatDateFromTimeStamp];
    
}

- (void)qyFunc_tapAvatar {
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: self.model.user_id];

}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat avatarImageViewW = kScaleWidth(52);
    CGFloat avatarImageViewH = kScaleWidth(52);
    CGFloat avatarImageViewX = kScaleWidth(17);
    CGFloat avatarImageViewY = (self.height - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    
    CGFloat titleLabelH = kScaleWidth(16);
    CGFloat detailLabelH = kScaleWidth(14);
    CGFloat margin = kScaleWidth(8);
    
    CGFloat titleLabelX = self.qyParm_avatarImageView.right + kScaleWidth(16);
    CGFloat titleLabelY = (self.height - (titleLabelH + detailLabelH + margin)) * 0.5;
    CGFloat titleLabelW = kScaleWidth(150);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);


    CGFloat detailLabelX = titleLabelX;
    CGFloat detailLabelY = self.titleLabel.bottom + margin;
    CGFloat detailLabelW = titleLabelW;
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);


    CGFloat timeLabelW = kScaleWidth(100);
    CGFloat timeLabelX = self.width - timeLabelW - kScaleWidth(16);
    CGFloat timeLabelY = 0;
    CGFloat timeLabelH = self.height - timeLabelY * 2;
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
}

@end
