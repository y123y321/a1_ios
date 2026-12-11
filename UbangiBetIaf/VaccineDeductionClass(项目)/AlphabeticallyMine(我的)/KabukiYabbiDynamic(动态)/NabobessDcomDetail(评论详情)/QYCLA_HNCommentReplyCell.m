
#import "QYCLA_HNCommentReplyCell.h"
#import "QYCLA_UserInfoBaseLevelView.h"

@interface QYCLA_HNCommentReplyCell ()
@property (nonatomic, weak) QYCLA_UserInfoBaseLevelView *qyParm_userLevelView;

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;

@property (nonatomic, weak) UIImageView *qyParm_sexImageView;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) YYLabel *qyParm_replyLabel;
@property (nonatomic, strong) QYCLA_HNCommentReplyLayout *layout;

@end
static NSString *const reuseId = @"QYCLA_HNCommentReplyCell";
@implementation QYCLA_HNCommentReplyCell

+ (instancetype)qyFunc_createCellWithTabelView:(UITableView *)tableView {
    QYCLA_HNCommentReplyCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_HNCommentReplyCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
     
        self.backgroundColor = kColor(0xF9F9F9);
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self ttz_createCell];
        
    }
    return self;
}

- (void)ttz_createCell {
    
    
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.layer.masksToBounds = YES;
    qyParm_avatarImageView.layer.cornerRadius = COMMENT_REPLY_AVATAR_WIDTH_HEIGHT * 0.5;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(buttonClick)]];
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

    QYCLA_UserInfoBaseLevelView *qyParm_levelView = [QYCLA_UserInfoBaseLevelView new];
    [self addSubview:qyParm_levelView];
    self.qyParm_userLevelView = qyParm_levelView;

    
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.font =  kGlobelRegularFont(10);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    YYLabel *qyParm_replyLabel = [[YYLabel alloc] init];
    [self.contentView addSubview:qyParm_replyLabel];
    self.qyParm_replyLabel = qyParm_replyLabel;
    

}

- (void)buttonClick {
    
    if (self.qyParm_avatarHandler) {
        self.qyParm_avatarHandler(self.layout);
    }
    
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_HNCommentReplyLayout *)layout {
    self.layout = layout;
    
    HNCommentReplyModel *qyParm_replyModel = layout.qyParm_replyModel;
    
     [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_replyModel.user_avatar];
    
    
    
    self.qyParm_nicknameLabel.text = layout.qyParm_nicknameString;
    
    self.qyParm_timeLabel.text = [qyParm_replyModel.create_time qyFunc_returnChatDateFromTimeStamp];;
    
   
    self.qyParm_replyLabel.origin = layout.qyParm_replyLabelLayout.origin;
    self.qyParm_replyLabel.size = layout.qyParm_replyLabelLayout.size;
    self.qyParm_replyLabel.textLayout = layout.qyParm_replyTextLayout;
    
    _qyParm_sexImageView.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_replyModel.user_gender qyFunc_returnSexImageNamedWithUserGender]];
    

    [self.qyParm_userLevelView setQyParm_levelImg:qyParm_replyModel.user_rich_level qyParm_charm:qyParm_replyModel.user_charm_level jw:qyParm_replyModel.user_nobility_source];
    [self.qyParm_userLevelView setOrigin:layout.qyParm_userLevelViewLayout.origin];

}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarImageViewLayout;
    
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLabelLayout;
    
    self.qyParm_timeLabel.frame = self.layout.qyParm_timeLabelLayout;
    
    
   

    
    self.qyParm_sexImageView.frame = self.layout.qyParm_sexImageViewLayout;
    
}



@end

