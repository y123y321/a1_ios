
#import "QYCLA_MyInvitationRecordCell.h"
#import "QYCLA_MyInvitationRecordModel.h"

@interface QYCLA_MyInvitationRecordCell ()
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UILabel *qyParm_idLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@end
static NSString * const reuseId = @"QYCLA_MyInvitationRecordCell";
@implementation QYCLA_MyInvitationRecordCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyInvitationRecordCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyInvitationRecordCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.font = kGlobelRegularFont(14);
    qyParm_nicknameLabel.textColor = kTitleColor999;
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_timeLabel.font = kGlobelRegularFont(11);
    qyParm_timeLabel.textColor = kTitleColor999;
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *qyParm_idLabel = [[UILabel alloc] init];
    qyParm_idLabel.font = kGlobelRegularFont(11);
    qyParm_idLabel.textColor = kTitleColor999;
    [self.contentView addSubview:qyParm_idLabel];
    self.qyParm_idLabel = qyParm_idLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_MyInvitationRecordModel *)model {
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    
    self.qyParm_nicknameLabel.text = model.user_nickname;
    
    self.qyParm_idLabel.text = [NSString stringWithFormat:@"ID:%@", model.user_number];
    
    self.qyParm_timeLabel.text = [model.register_time qyFunc_returnThisYearDateFromTimeStamp];
    if ([model.affect_flg isEqualToString:@"Y"]) {




        self.qyParm_nicknameLabel.textColor = kTitleColor222;
    } else {
        self.qyParm_nicknameLabel.textColor = kTitleColor999;
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat iconImageViewW = kScaleWidth(37);
    CGFloat iconImageViewH = kScaleWidth(37);
    CGFloat iconImageViewX = kMargin16;
    CGFloat iconImageViewY = (self.height - iconImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:iconImageViewH * 0.5];
    
    
    CGFloat nameLabelH = kScaleWidth(16);
    CGFloat idLabelH = kScaleWidth(11);
    CGFloat margin = kScaleWidth(13);
    
    
    CGFloat nameLabelX = self.qyParm_avatarImageView.right + kScaleWidth(10);
    CGFloat nameLabelY = (self.height - (nameLabelH + idLabelH + margin)) * 0.5;
    CGFloat nameLabelW = kScaleWidth(180);
    self.qyParm_nicknameLabel.frame = CGRectMake(nameLabelX, nameLabelY, nameLabelW, nameLabelH);
    
    
    CGFloat idLabelW = nameLabelW;
    CGFloat idLabelX = nameLabelX;
    CGFloat idLabelY = self.qyParm_nicknameLabel.bottom + margin;
    self.qyParm_idLabel.frame = CGRectMake(idLabelX, idLabelY, idLabelW, idLabelH);
    
    
    
    CGFloat timeLabelW = kScaleWidth(120);
    CGFloat timeLabelX = self.width - timeLabelW - kMargin16;
    CGFloat timeLabelY = 0;
    CGFloat timeLabelH = self.height - timeLabelY * 2;
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    
    
    
}


@end
