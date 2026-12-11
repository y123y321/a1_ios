
#import "QYCLA_HNZoneSystemMessageCell.h"
#import "QYCLA_UserInfoBaseLevelView.h"
#import "QYCLA_XZLevelLabelView.h"

@interface QYCLA_HNZoneSystemMessageCell ()
@property (nonatomic, weak) QYCLA_UserInfoBaseLevelView *qyParm_userLevelView;

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UIImageView *qyParm_sexImageView;
@property (nonatomic, weak) QYCLA_XZLevelLabelView *qyParm_levelView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@property (nonatomic, weak) UIButton *qyParm_replyButton;
@property (nonatomic, weak) UILabel *qyParm_checkDetailLabel;
@property (nonatomic, weak) UIView *qyParm_replyView;
@property (nonatomic, weak) UILabel *qyParm_replyTimeLabel;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_replyAvatarImageView;
@property (nonatomic, weak) UILabel *qyParm_replyNicknameLabel;
@property (nonatomic, weak) YYLabel *qyParm_replyLabel;
@property (nonatomic, strong) QYCLA_HNZoneSystemMessageLayout *messageLayout;


@end

static NSString *const reuseId = @"QYCLA_HNZoneSystemMessageCell";
@implementation QYCLA_HNZoneSystemMessageCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    QYCLA_HNZoneSystemMessageCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_HNZoneSystemMessageCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = kColor(0xffffff);
        [self hn_SetCell];
    }
    return self;
}

- (void)setFrame:(CGRect)frame {
    
    frame.size.height -= kScaleWidth(10);
    
    [super setFrame:frame];
    
}

- (void)hn_SetCell {
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.layer.masksToBounds = YES;
    qyParm_avatarImageView.layer.cornerRadius = AVATAR_WIDTH_HEIGHT * 0.5;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    

    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor666;
    qyParm_nicknameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
   
    
    UIImageView *qyParm_sexImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_sexImageView];
    self.qyParm_sexImageView = qyParm_sexImageView;
    
    
    
    
    QYCLA_XZLevelLabelView *view = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:view];
    self.qyParm_levelView = view;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font = kGlobelRegularFont(10);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    qyParm_contentLabel.textVerticalAlignment =  YYTextVerticalAlignmentBottom;
    [self.contentView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    
    UIButton *qyParm_replyButton = [[UIButton alloc] init];
    [qyParm_replyButton setTitle:@"回复" forState:UIControlStateNormal];
    [qyParm_replyButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_replyButton.titleLabel.font = kGlobelRegularFont(12);
    qyParm_replyButton.layer.cornerRadius = kScaleWidth(14);
    qyParm_replyButton.layer.masksToBounds = YES;
    qyParm_replyButton.backgroundColor = kThemeColor;
    [qyParm_replyButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_replyButton];
    self.qyParm_replyButton = qyParm_replyButton;
    
    
    UILabel *qyParm_checkDetailLabel = [[UILabel alloc] init];
    qyParm_checkDetailLabel.text = @"查看详情 >";
    qyParm_checkDetailLabel.textColor = kThemeColor2;
    qyParm_checkDetailLabel.font = kGlobelRegularFont(10);
    [self.contentView addSubview:qyParm_checkDetailLabel];
    self.qyParm_checkDetailLabel = qyParm_checkDetailLabel;
    
    UIView *qyParm_replyView = [[UIView alloc] init];
    qyParm_replyView.layer.cornerRadius = kScaleWidth(5);
    qyParm_replyView.backgroundColor = kColor(0xf4f5fa);
    [self.contentView addSubview:qyParm_replyView];
    self.qyParm_replyView = qyParm_replyView;
    
    
    QYCLA_BUserImageView *qyParm_replyAvatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_replyAvatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_replyAvatarImageView.layer.masksToBounds = YES;
    qyParm_replyAvatarImageView.layer.cornerRadius = REPLY_AVATAR_WIDTH_HEIGHT * 0.5;
    [qyParm_replyView addSubview:qyParm_replyAvatarImageView];
    self.qyParm_replyAvatarImageView = qyParm_replyAvatarImageView;
    

    UILabel *qyParm_replyNicknameLabel = [[UILabel alloc] init];
    qyParm_replyNicknameLabel.textColor = kTitleColor666;
    qyParm_replyNicknameLabel.font = kGlobelRegularFont(12);
    [qyParm_replyView addSubview:qyParm_replyNicknameLabel];
    self.qyParm_replyNicknameLabel = qyParm_replyNicknameLabel;
    
    UILabel *qyParm_replyTimeLabel = [[UILabel alloc] init];
    qyParm_replyTimeLabel.textColor = kTitleColor999;
    qyParm_replyTimeLabel.font = kGlobelRegularFont(10);
    [qyParm_replyView addSubview:qyParm_replyTimeLabel];
    self.qyParm_replyTimeLabel = qyParm_replyTimeLabel;
    
    
    
    YYLabel *qyParm_replyLabel = [[YYLabel alloc] init];
    qyParm_replyLabel.textVerticalAlignment =  YYTextVerticalAlignmentBottom;
    [qyParm_replyView addSubview:qyParm_replyLabel];
    self.qyParm_replyLabel = qyParm_replyLabel;
}

- (void)buttonClick:(UIButton *)sender {
    
    if (self.qyParm_replyHandler) {
        self.qyParm_replyHandler();
    }
    
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_HNZoneSystemMessageLayout *)messageLayout {
    self.messageLayout = messageLayout;
    HNZoneSystemMessageModel *messageModel = messageLayout.messageModel;
    
    HNZoneMessageExtraModel *extraModel = messageModel.message_target_extra;
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:messageModel.send_user_avatar];
    
    self.qyParm_nicknameLabel.text = messageLayout.qyParm_nicknameString;

    _qyParm_sexImageView.image = [QYCLA_Image qyFunc_imageNamed:[messageModel.send_user_gender qyFunc_returnSexImageNamedWithUserGender]];
    

    
    [self.qyParm_levelView  setLevle:self.messageLayout.qyParm_rich qyParm_user_charm_level:self.messageLayout.qyParm_charm KnighthoodUrl:self.messageLayout.messageModel.user_nobility_source];
    

    self.qyParm_timeLabel.text = [messageModel.create_time qyFunc_returnChatDateFromTimeStamp];;
    
    self.qyParm_contentLabel.origin = messageLayout.qyParm_contentLabelLayout.origin;
    self.qyParm_contentLabel.size = messageLayout.qyParm_contentLabelLayout.size;
    self.qyParm_contentLabel.textLayout = messageLayout.qyParm_contentTextLayout;
    
  
    
    if ([messageModel.message_type isEqualToString:kHMD("gift")]) {

        self.qyParm_checkDetailLabel.hidden = NO;
        self.qyParm_replyButton.hidden = YES;
    } else {
        self.qyParm_checkDetailLabel.hidden = YES;
        self.qyParm_replyButton.hidden = NO;
    }
    
    if (messageLayout.qyParm_replyString.length) {
        [self.qyParm_replyAvatarImageView qyFunc_setImageWithUrl:extraModel.user_avatar];
        self.qyParm_replyNicknameLabel.text = messageLayout.qyParm_replyNicknameString;
        self.qyParm_replyTimeLabel.text = [extraModel.extra_time qyFunc_returnChatDateFromTimeStamp];
        self.qyParm_replyLabel.origin = messageLayout.qyParm_replyLabelLayout.origin;
        self.qyParm_replyLabel.size = messageLayout.qyParm_replyLabelLayout.size;
        self.qyParm_replyLabel.textLayout = messageLayout.qyParm_replyTextLayout;
        
        if ([messageModel.message_type isEqualToString:kHMD("gift")] || [messageModel.message_type isEqualToString:kHMD("comment")]) {

            self.qyParm_replyTimeLabel.textAlignment = NSTextAlignmentRight;
        } else {
            
            if ([messageModel.message_type isEqualToString:kHMD("love_wall_like")] || [messageModel.message_type isEqualToString:kHMD("love_wall_comment")]) {

                self.qyParm_replyTimeLabel.textAlignment = NSTextAlignmentRight;
                self.qyParm_replyButton.hidden = YES;
            } else {
                self.qyParm_replyTimeLabel.textAlignment = NSTextAlignmentLeft;
            }
        }
    }
    
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    self.qyParm_avatarImageView.frame = self.messageLayout.qyParm_avatarImageViewLayout;
    
    self.qyParm_nicknameLabel.frame = self.messageLayout.qyParm_nicknameLabelLayout;
 
    self.qyParm_sexImageView.frame = self.messageLayout.qyParm_sexImageViewLayout;
 
    
    self.qyParm_levelView.frame = self.messageLayout.qyParm_levelLayout;
    
    self.qyParm_timeLabel.frame = self.messageLayout.qyParm_timeLabelLayout;
    
    self.qyParm_replyButton.frame = self.messageLayout.qyParm_replyButtonLayout;
    
    self.qyParm_checkDetailLabel.frame = self.messageLayout.qyParm_checkDetailLabelLayout;
    
    self.qyParm_replyView.frame = self.messageLayout.qyParm_replyViewLayout;
    
    self.qyParm_replyAvatarImageView.frame = self.messageLayout.qyParm_replyAvatarImageViewLayout;
    
    self.qyParm_replyNicknameLabel.frame = self.messageLayout.qyParm_replyNicknameLabelLayout;
    
    self.qyParm_replyTimeLabel.frame = self.messageLayout.qyParm_replyTimeLayout;
    
}

@end
