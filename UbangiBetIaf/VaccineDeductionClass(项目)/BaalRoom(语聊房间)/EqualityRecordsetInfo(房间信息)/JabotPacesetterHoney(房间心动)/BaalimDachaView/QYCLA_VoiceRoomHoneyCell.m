
#import "QYCLA_VoiceRoomHoneyCell.h"
#import "QYCLA_VoiceRoomHoneyModel.h"

@interface QYCLA_VoiceRoomHoneyCell ()
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_seatLabel;
@property (nonatomic, weak) UIImageView *qyParm_firstHoneyImageView;
@property (nonatomic, weak) UILabel *qyParm_userHoneyLabel;
@property (nonatomic, weak) UIImageView *qyParm_secondHoneyImageView;
@property (nonatomic, weak) UILabel *qyParm_seatHoneyLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, strong) QYCLA_VoiceRoomHoneyModel *model;

@end

@implementation QYCLA_VoiceRoomHoneyCell

static NSString *const reuseId = @"QYCLA_VoiceRoomHoneyCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomHoneyCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomHoneyCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    UILabel *qyParm_seatLabel = [[UILabel alloc] init];
    qyParm_seatLabel.textColor = kTitleColor222;
    qyParm_seatLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_seatLabel];
    self.qyParm_seatLabel = qyParm_seatLabel;
    
    UIImageView *qyParm_firstHoneyImageView = [[UIImageView alloc] init];
    qyParm_firstHoneyImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_honey_detail")];

    [self.contentView addSubview:qyParm_firstHoneyImageView];
    self.qyParm_firstHoneyImageView = qyParm_firstHoneyImageView;
    
    UILabel *qyParm_userHoneyLabel = [[UILabel alloc] init];
    qyParm_userHoneyLabel.textColor = kColor(0xF95353);
    qyParm_userHoneyLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_userHoneyLabel];
    self.qyParm_userHoneyLabel = qyParm_userHoneyLabel;
    
    
    UIImageView *qyParm_secondHoneyImageView = [[UIImageView alloc] init];
    qyParm_secondHoneyImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_honey_detail")];

    [self.contentView addSubview:qyParm_secondHoneyImageView];
    self.qyParm_secondHoneyImageView = qyParm_secondHoneyImageView;
    
    UILabel *qyParm_seatHoneyLabel = [[UILabel alloc] init];
    qyParm_seatHoneyLabel.textColor = kColor(0xF95353);
    qyParm_seatHoneyLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_seatHoneyLabel];
    self.qyParm_seatHoneyLabel = qyParm_seatHoneyLabel;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomHoneyModel *)model {
    self.model = model;
    
    [self.qyParm_avatarImageView qyFunc_setImageUserWithUrl:model.user_avatar];
    
    if ([model.room_seat_number isEqualToString:@"0"]) {




        self.qyParm_seatLabel.text = @"主持麦";
    } else {
        self.qyParm_seatLabel.text = [NSString stringWithFormat:@"%@号麦", model.room_seat_number];
    }
    
    self.qyParm_userHoneyLabel.text = model.user_heart_value;
    
    self.qyParm_seatHoneyLabel.text = [NSString stringWithFormat:@"累计%@", model.room_seat_heart_value];
    
    self.qyParm_timeLabel.text = [NSString stringWithFormat:@"%@ 至今", [model.room_seat_heart_stat_start qyFunc_returnThisYearDateFromTimeStamp]];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}


- (void)qyFunc_tapAvatar {
    
    if (![self.model.user_id isEqualToString:@"0"] && self.model.user_id.isNotBlank) {




        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"user_id"] = self.model.user_id;



        
        [QYCLA_MGJRouter openURL:qyParm_MCORoomHoneyViewUserRouter withUserInfo:[parameters copy] completion:nil];
        
    }
   
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat avatarImageViewW = kScaleWidth(36);
    CGFloat avatarImageViewH = kScaleWidth(36);
    CGFloat avatarImageViewX = kScaleWidth(16);
    CGFloat avatarImageViewY = (self.height - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat seatLabelH = kScaleWidth(14);
    CGFloat firstHoneyImageViewH = kScaleWidth(12);
    CGFloat margin = kScaleWidth(10);
    
    CGFloat seatLabelX = self.qyParm_avatarImageView.right + kScaleWidth(16);
    CGFloat seatLabelY = avatarImageViewY + (avatarImageViewH - (seatLabelH + firstHoneyImageViewH + margin)) * 0.5;
    CGFloat seatLabelW = kScaleWidth(100);
    
    self.qyParm_seatLabel.frame = CGRectMake(seatLabelX, seatLabelY, seatLabelW, seatLabelH);
    
    
    CGFloat firstHoneyImageViewX = seatLabelX;
    CGFloat firstHoneyImageViewY = self.qyParm_seatLabel.bottom + margin;
    CGFloat firstHoneyImageViewW = kScaleWidth(12);
    self.qyParm_firstHoneyImageView.frame = CGRectMake(firstHoneyImageViewX, firstHoneyImageViewY, firstHoneyImageViewW, firstHoneyImageViewH);
    
    
    CGFloat userHoneyLabelH = kScaleWidth(13);
    CGFloat userHoneyLabelX = self.qyParm_firstHoneyImageView.right + kScaleWidth(5);
    CGFloat userHoneyLabelY = firstHoneyImageViewY + (firstHoneyImageViewH - userHoneyLabelH) * 0.5;
    CGFloat userHoneyLabelW = kScaleWidth(150);
    self.qyParm_userHoneyLabel.frame = CGRectMake(userHoneyLabelX, userHoneyLabelY, userHoneyLabelW, userHoneyLabelH);
    
    
    CGFloat seatHoneyLabelW = [self.qyParm_seatHoneyLabel.text qyFunc_sizeWithFont:self.qyParm_seatLabel.font].width;
    CGFloat seatHoneyLabelX = self.width - seatHoneyLabelW - kScaleWidth(16);
    CGFloat seatHoneyLabelY = seatLabelY;
    CGFloat seatHoneyLabelH = seatLabelH;
    self.qyParm_seatHoneyLabel.frame = CGRectMake(seatHoneyLabelX, seatHoneyLabelY, seatHoneyLabelW, seatHoneyLabelH);
    
    
    CGFloat secondHoneyImageViewW = firstHoneyImageViewW;
    CGFloat secondHoneyImageViewH = firstHoneyImageViewH;
    CGFloat secondHoneyImageViewX = self.qyParm_seatHoneyLabel.left - secondHoneyImageViewW - kScaleWidth(10);
    CGFloat secondHoneyImageViewY = seatHoneyLabelY + (seatHoneyLabelH - secondHoneyImageViewH) * 0.5;
    self.qyParm_secondHoneyImageView.frame = CGRectMake(secondHoneyImageViewX, secondHoneyImageViewY, secondHoneyImageViewW, secondHoneyImageViewH);
    
    
    CGFloat timeLabelW = kScaleWidth(180);
    CGFloat timeLabelX = self.width - timeLabelW - kScaleWidth(16);
    CGFloat timeLabelY = userHoneyLabelY;
    CGFloat timeLabelH = userHoneyLabelH;
    self.qyParm_timeLabel.frame = CGRectMake(timeLabelX, timeLabelY, timeLabelW, timeLabelH);
    
}

@end
