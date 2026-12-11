
#import "QYCLA_HNMyZoneCommentCell.h"

@interface QYCLA_HNMyZoneCommentCell ()
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UIImageView *qyParm_sexImageView;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@property (nonatomic, weak) UIView *qyParm_replyView;
@property (nonatomic, weak) UILabel *qyParm_replyTimeLabel;
@property (nonatomic, weak) UIImageView *qyParm_replyAvatarImageView;
@property (nonatomic, weak) UILabel *qyParm_replyNicknameLabel;
@property (nonatomic, weak) YYLabel *qyParm_replyLabel;
@property (nonatomic, strong) QYCLA_HNMyZoneCommentLayout *qyParm_commentLayout;
@end
static NSString *const reuseId = @"QYCLA_HNMyZoneCommentCell";
@implementation QYCLA_HNMyZoneCommentCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    QYCLA_HNMyZoneCommentCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_HNMyZoneCommentCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.layer.masksToBounds = YES;
    qyParm_avatarImageView.layer.cornerRadius = AVATAR_WIDTH_HEIGHT * 0.5;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(buttonClick)]];
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    

    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
 
    UIImageView *qyParm_sexImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_sexImageView];
    self.qyParm_sexImageView = qyParm_sexImageView;
    
    
    UIImageView *qyParm_richImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_richImageView];
    self.qyParm_richImageView = qyParm_richImageView;
    
    UIImageView *qyParm_charmImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_charmImageView];
    self.qyParm_charmImageView = qyParm_charmImageView;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font = kGlobelRegularFont(10);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    qyParm_contentLabel.textVerticalAlignment =  YYTextVerticalAlignmentBottom;
    [self.contentView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    
    UIView *qyParm_replyView = [[UIView alloc] init];
    qyParm_replyView.layer.cornerRadius = kScaleWidth(5);
    qyParm_replyView.backgroundColor = kColor(0xf3f3f3);
    [self.contentView addSubview:qyParm_replyView];
    self.qyParm_replyView = qyParm_replyView;
    
    
    UIImageView *qyParm_replyAvatarImageView = [[UIImageView alloc] init];
    qyParm_replyAvatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_replyAvatarImageView.layer.masksToBounds = YES;
    qyParm_replyAvatarImageView.layer.cornerRadius = REPLY_AVATAR_WIDTH_HEIGHT * 0.5;
    [qyParm_replyView addSubview:qyParm_replyAvatarImageView];
    self.qyParm_replyAvatarImageView = qyParm_replyAvatarImageView;
    
    
    UILabel *qyParm_replyNicknameLabel = [[UILabel alloc] init];
    qyParm_replyNicknameLabel.textColor = kTitleColor222;
    qyParm_replyNicknameLabel.font = kGlobelRegularFont(12);
    [qyParm_replyView addSubview:qyParm_replyNicknameLabel];
    self.qyParm_replyNicknameLabel = qyParm_replyNicknameLabel;
    
    UILabel *qyParm_replyTimeLabel = [[UILabel alloc] init];
    qyParm_replyTimeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_replyTimeLabel.textColor = kTitleColor999;
    qyParm_replyTimeLabel.font = kGlobelRegularFont(10);
    [qyParm_replyView addSubview:qyParm_replyTimeLabel];
    self.qyParm_replyTimeLabel = qyParm_replyTimeLabel;
    
    
    
    YYLabel *qyParm_replyLabel = [[YYLabel alloc] init];
    qyParm_replyLabel.textVerticalAlignment =  YYTextVerticalAlignmentBottom;
    [qyParm_replyView addSubview:qyParm_replyLabel];
    self.qyParm_replyLabel = qyParm_replyLabel;
}

- (void)buttonClick {
    
    if (self.qyParm_avatarHandler) {
        self.qyParm_avatarHandler(self.qyParm_commentLayout);
    }
    
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_HNMyZoneCommentLayout *)qyParm_commentLayout {
    self.qyParm_commentLayout = qyParm_commentLayout;
    
    HNMyZoneCommentModel *qyParm_commentModel = qyParm_commentLayout.qyParm_commentModel;
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_commentModel.comment_user_avatar];
    
    self.qyParm_nicknameLabel.text = qyParm_commentLayout.qyParm_nicknameString;
    
   
    _qyParm_sexImageView.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_commentModel.comment_user_gender qyFunc_returnSexImageNamedWithUserGender]];
    
    
    self.qyParm_richImageView.image = [QYCLA_Image qyFunc_imageNamed:self.qyParm_commentLayout.qyParm_rich];
    
    self.qyParm_charmImageView.image = [QYCLA_Image qyFunc_imageNamed:self.qyParm_commentLayout.qyParm_charm];
    
    self.qyParm_timeLabel.text = [qyParm_commentModel.comment_create_time qyFunc_returnChatDateFromTimeStamp];;
    
    self.qyParm_contentLabel.origin = qyParm_commentLayout.qyParm_contentLabelLayout.origin;
    self.qyParm_contentLabel.size = qyParm_commentLayout.qyParm_contentLabelLayout.size;
    self.qyParm_contentLabel.textLayout = qyParm_commentLayout.qyParm_contentTextLayout;
    

    
    
    if (qyParm_commentLayout.qyParm_replyString.length) {
        
        [self.qyParm_replyAvatarImageView qyFunc_setImageWithUrl:qyParm_commentModel.user_avatar];
        
        self.qyParm_replyNicknameLabel.text = qyParm_commentLayout.qyParm_replyNicknameString;
        
        self.qyParm_replyTimeLabel.text = [qyParm_commentModel.create_time qyFunc_returnChatDateFromTimeStamp];
        
        self.qyParm_replyLabel.origin = qyParm_commentLayout.qyParm_replyLabelLayout.origin;
        self.qyParm_replyLabel.size = qyParm_commentLayout.qyParm_replyLabelLayout.size;
        self.qyParm_replyLabel.textLayout = qyParm_commentLayout.qyParm_replyTextLayout;
        
    }
    
    [self layoutSubviews];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    self.qyParm_avatarImageView.frame = self.qyParm_commentLayout.qyParm_avatarImageViewLayout;
    
    self.qyParm_nicknameLabel.frame = self.qyParm_commentLayout.qyParm_nicknameLabelLayout;
    
    self.qyParm_sexImageView.frame = self.qyParm_commentLayout.qyParm_sexImageViewLayout;
    
    self.qyParm_richImageView.frame = self.qyParm_commentLayout.qyParm_richLayout;
    self.qyParm_charmImageView.frame = self.qyParm_commentLayout.qyParm_charmLayout;
    
    self.qyParm_timeLabel.frame = self.qyParm_commentLayout.qyParm_timeLabelLayout;
    
    self.qyParm_replyView.frame = self.qyParm_commentLayout.qyParm_replyViewLayout;
    
    self.qyParm_replyAvatarImageView.frame = self.qyParm_commentLayout.qyParm_replyAvatarImageViewLayout;
    
    self.qyParm_replyNicknameLabel.frame = self.qyParm_commentLayout.qyParm_replyNicknameLabelLayout;
    
    self.qyParm_replyTimeLabel.frame = self.qyParm_commentLayout.qyParm_replyTimeLayout;
    
}




@end
