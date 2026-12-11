
#import "QYCLA_HNCommentDetailCell.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_UserInfoBaseLevelView.h"

@interface QYCLA_HNCommentDetailCell ()
@property (nonatomic, weak) QYCLA_UserInfoBaseLevelView *qyParm_userLevelView;

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UIImageView *qyParm_vipImageView;

@property (nonatomic, weak) UIImageView *qyParm_sexImageView;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) YYLabel *qyParm_commentLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_followButton;
@property (nonatomic, strong) QYCLA_HNCommentDetailLyout *layout;
@end
static NSString *const reuseId = @"QYCLA_HNCommentDetailCell";
@implementation QYCLA_HNCommentDetailCell


+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView {
    
    QYCLA_HNCommentDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_HNCommentDetailCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self ttz_createCell];
        
    }
    return self;
}

- (void)ttz_createCell {
    
    
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.layer.masksToBounds = YES;
    qyParm_avatarImageView.layer.cornerRadius = COMMENT_DETAIL_AVATAR_WIDTH_HEIGHT * 0.5;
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
    qyParm_timeLabel.font =  kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    YYLabel *qyParm_commentLabel = [[YYLabel alloc] init];
    qyParm_commentLabel.textVerticalAlignment =  YYTextVerticalAlignmentBottom;
    [self.contentView addSubview:qyParm_commentLabel];
    self.qyParm_commentLabel = qyParm_commentLabel;
    

    QYCLA_CustomButton *qyParm_followButton = [[QYCLA_CustomButton alloc] init];
    qyParm_followButton.start = kScaleWidth(15);
    qyParm_followButton.margin = kScaleWidth(2);
    qyParm_followButton.qyParm_customType = YZECustomTypeTitleRightImageLeftRight;
    [qyParm_followButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    qyParm_followButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_followButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("timeline_praise_yes")] forState:UIControlStateSelected];

    [qyParm_followButton setTitleColor:kColor(0x333333) forState:UIControlStateSelected];
    [qyParm_followButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("timeline_praise_no")] forState:UIControlStateNormal];

    [qyParm_followButton setTitleColor:kColor(0x333333) forState:UIControlStateNormal];
    [self.contentView addSubview:qyParm_followButton];
    self.qyParm_followButton = qyParm_followButton;
    
}

- (void)buttonClick {
    
    if (self.qyParm_avatarHandler) {
        self.qyParm_avatarHandler(self.layout);
    }

}



- (void)buttonClick:(UIButton *)sender {
    
    HNZoneDetailCommentsModel *commentsModel = self.layout.qyParm_commentModel;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("comment_id")] = commentsModel.comment_id;

    
    if (commentsModel.comment_like_id == YES) {
        parameters[kHMD("is_like")] = @"N";




    } else {
        parameters[kHMD("is_like")] = @"Y";




    }
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/likeComment") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSInteger count = [commentsModel.comment_like_num integerValue];
        
        if (commentsModel.comment_like_id == YES) {
            count--;
        } else {
            count++;
        }
        
        commentsModel.comment_like_id = !commentsModel.comment_like_id;
        
        commentsModel.comment_like_num = @(count).stringValue;
        
        [self.layout qyFunc_layoutWithCommentModel:commentsModel];
        
        self.qyParm_followButton.selected = commentsModel.comment_like_id;
        
        [self.qyParm_followButton setTitle:commentsModel.comment_like_num forState:UIControlStateNormal];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
}


- (void)qyFunc_setCellWithLayout:(QYCLA_HNCommentDetailLyout *)layout {
    self.layout = layout;
    
    HNZoneDetailCommentsModel *qyParm_commentModel = layout.qyParm_commentModel;
    
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_commentModel.user_avatar];
    

        self.qyParm_vipImageView.hidden = YES;
    
    self.qyParm_nicknameLabel.text = layout.qyParm_nicknameString;
    
    _qyParm_sexImageView.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_commentModel.user_gender qyFunc_returnSexImageNamedWithUserGender]];
    
    
    [self.qyParm_userLevelView setQyParm_levelImg:qyParm_commentModel.user_rich_level qyParm_charm:qyParm_commentModel.user_charm_level jw:qyParm_commentModel.user_nobility_source];
    [self.qyParm_userLevelView setOrigin:layout.qyParm_userLevelViewLayout.origin];

    
    self.qyParm_timeLabel.text = [qyParm_commentModel.create_time qyFunc_returnChatDateFromTimeStamp];;
    
    
    self.qyParm_commentLabel.origin = layout.qyParm_commentLabelLayout.origin;
    self.qyParm_commentLabel.size = layout.qyParm_commentLabelLayout.size;
    self.qyParm_commentLabel.textLayout = layout.qyParm_commentTextLayout;
    
    self.qyParm_followButton.selected = qyParm_commentModel.comment_like_id;
    [self.qyParm_followButton setTitle:qyParm_commentModel.comment_like_num forState:UIControlStateNormal];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarImageViewLayout;
    
   
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLabelLayout;
    
    self.qyParm_sexImageView.frame = self.layout.qyParm_sexImageViewLayout;
    
    
    self.qyParm_timeLabel.frame = self.layout.qyParm_timeLabelLayout;

    self.qyParm_followButton.frame = self.layout.qyParm_followButtonLayout;
    
}

@end

