
#import "QYCLA_PublicHotChatBaseCell.h"
#import "QYCLA_PublicHotChatBaseLayout.h"
#import "QYCLA_PublicHotChatSelfBaseCell.h"
#import "QYCLA_PublicHotChatOhterBaseCell.h"

@interface QYCLA_PublicHotChatBaseCell ()
@property (nonatomic, strong) QYCLA_PublicHotChatBaseLayout *layout;
@end

@implementation QYCLA_PublicHotChatBaseCell

static NSString *const reuseId = @"QYCLA_PublicHotChatBaseCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_PublicHotChatBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PublicHotChatBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
        
        
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.backgroundColor = kBackgroundColor;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}



- (void)qyFunc_setUpCell {
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [qyParm_avatarView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_avatarClick)]];
    [self.contentView addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    
    YYLabel *nickname = [[YYLabel alloc] init];
    [self.contentView addSubview:nickname];
    self.nickname = nickname;
    
    QYCLA_BubbleView *qyParm_bubbleView = [[QYCLA_BubbleView alloc] init];
    [self.contentView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    [qyParm_bubbleView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    UIImageView *liangImg = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")]];

    liangImg.hidden = YES;
    [self.contentView addSubview:liangImg];
    self.qyParm_liangImgView = liangImg;
    
    
    QYCLA_XZLevelLabelView *qyParm_levelView = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:qyParm_levelView];
    self.qyParm_labelView = qyParm_levelView;
}

- (void)qyFunc_avatarClick {
    
    if (self.qyParm_avatarHandler) {
        self.qyParm_avatarHandler(self.layout);
    }
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_PublicHotChatBaseLayout *)layout {
    self.layout = layout;
    
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:layout.qyParm_chatModel.fromUser.user_avatar decorationUrl:layout.qyParm_chatModel.fromUser.user_frame_source];
    
    self.nickname.textLayout = self.layout.qyParm_nicknameTextLayout;
    
    self.qyParm_contentLabel.textLayout = self.layout.qyParm_contentTextLayout;
    
    YZEPublicHotChatUserModel *qyParm_fromUser = layout.qyParm_chatModel.fromUser;
    self.qyParm_labelView.qyParm_user_agent_category = qyParm_fromUser.user_agent_category;
    [self.qyParm_labelView setLevle:qyParm_fromUser.user_rich_level qyParm_user_charm_level:qyParm_fromUser.user_charm_level KnighthoodUrl:qyParm_fromUser.user_nobility_source qyParm_userNum:qyParm_fromUser.user_number role:@"" medal:@"" qyParm_isNew:qyParm_fromUser.user_show_new titleUrl:qyParm_fromUser.user_title_source];


    
    [self setNeedsLayout];
    [self layoutIfNeeded];

}

- (void)selector {
    self.layout.qyParm_chatModel = self.layout.qyParm_chatModel;
    self.nickname.textLayout = self.layout.qyParm_nicknameTextLayout;
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
}


@end
