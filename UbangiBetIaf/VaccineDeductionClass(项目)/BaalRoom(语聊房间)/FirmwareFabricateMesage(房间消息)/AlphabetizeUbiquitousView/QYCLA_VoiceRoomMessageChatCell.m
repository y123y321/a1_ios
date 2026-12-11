
#import "QYCLA_VoiceRoomMessageChatCell.h"
#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_FansTeamLevelView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_BubbleView.h"

@interface QYCLA_VoiceRoomMessageChatCell ()
@property (nonatomic, weak) UIImageView *qyParm_nUserImageView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UIImageView *qyParm_medalImageView;
@property (nonatomic, weak) UIImageView *qyParm_roleLabel;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;

@property (nonatomic, weak) UIImageView *qyParm_liangImageView;

@property (nonatomic, weak) UIImageView *qyParm_jwImageView;
@property (nonatomic, weak) UIImageView *qyParm_mlImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;

@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_levelView;
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@property (nonatomic, strong) QYCLA_VoiceRoomMessageChatLayout *layout;


@property (nonatomic, strong) QYCLA_FansTeamLevelView *qyParm_fansTeamLevelView;

@property (nonatomic, weak) QYCLA_BubbleView *qyParm_chbubbleView;
@property (nonatomic, weak) QYCLA_BubbleView *qyParm_bubbleView;

@end

static NSString *const reuseId = @"QYCLA_VoiceRoomMessageChatCell";
@implementation QYCLA_VoiceRoomMessageChatCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_VoiceRoomMessageChatCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomMessageChatCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
        
        
    }
    return cell;
}

- (void)qyFunc_tap {
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)self.layout.model;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = model.fUser.user_id;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
    [QYCLA_MGJRouter openURL:@"open://TeamCard" withUserInfo:[parameters copy] completion:nil];




    
}



- (void)qyFunc_setUpCell {
    

    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    qyParm_avatarImageView.userInteractionEnabled = true;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap)]];

    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.font = NICKNAME_FONT;
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    
    QYCLA_BubbleView *qyParm_bubble2View = [[QYCLA_BubbleView alloc] init];
    [self.contentView addSubview:qyParm_bubble2View];
    self.qyParm_chbubbleView = qyParm_bubble2View;
    qyParm_bubble2View.isRoom = true;

    QYCLA_BubbleView *qyParm_bubbleView = [[QYCLA_BubbleView alloc] init];
    [self.contentView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    qyParm_bubbleView.isRoom = true;

    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    [qyParm_bubbleView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    QYCLA_XZLevelLabelView *leveleView = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:leveleView];
    self.qyParm_levelView = leveleView;
    
    QYCLA_FansTeamLevelView *leveleView2 = [[QYCLA_FansTeamLevelView alloc] init];
    [self.contentView addSubview:leveleView2];
    self.qyParm_fansTeamLevelView = leveleView2;
    leveleView2.whc_LeftSpaceToView(3, leveleView).whc_CenterYToView(0, leveleView);
    leveleView2.hidden = true;
    
    
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageChatLayout *)layout {
    self.layout = layout;
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)layout.model;
    
    self.qyParm_nicknameLabel.text = layout.nickname;
    
    if ([model.fUser.is_last_month_super_user isEqualToString:@"Y"]) {

        self.qyParm_nicknameLabel.textColor = kColor(0xFFFF47);
        self.qyParm_chbubbleView.hidden = false;
        self.qyParm_bubbleView.backgroundColor = [UIColor clearColor];
        self.qyParm_bubbleView.qyParm_bubbleImageView.hidden = true;

        QYCLA_VipConfigModel *mode = KLocalUserDefault.vipModel;
        if (!self.qyParm_chbubbleView.qyParm_gifModel) {
            [self.qyParm_chbubbleView qyFunc_setViewDataWithBubbleId:@"" bubbleUrl:mode.bubble_info.user_bubble_source qyParm_gifModel:mode.bubble_info.user_bubble_gif_list];;
        }
    }else{
        self.qyParm_nicknameLabel.textColor = kRGBColor(0xFFFFFF, 0.8);
        self.qyParm_chbubbleView.hidden = true;
        if (model.fUser.user_bubble_source.isNotBlank){
            self.qyParm_bubbleView.backgroundColor = [UIColor clearColor];
            self.qyParm_bubbleView.qyParm_bubbleImageView.hidden = false;
            [self.qyParm_bubbleView qyFunc_setViewDataWithBubbleId:@"" bubbleUrl:model.fUser.user_bubble_source qyParm_gifModel:[QYCLA_BubbleGifModel new]];
        }else{
            self.qyParm_bubbleView.backgroundColor = kRGBColor(0x000000, 0.16);
            self.qyParm_bubbleView.qyParm_bubbleImageView.hidden = true;
        }
    }

    self.qyParm_nUserImageView.hidden = ![model.fUser.user_show_new isEqualToString:@"Y"];
    
    self.qyParm_levelView.qyParm_user_agent_category = model.fUser.user_agent_category;
    if (model.fUser.fans_group_user_level.isNotBlank && ![model.fUser.fans_group_user_level isEqualToString:@"0"] ) {

        [self.qyParm_levelView setLevle:model.fUser.user_rich_level qyParm_user_charm_level:model.fUser.user_charm_level KnighthoodUrl:model.fUser.user_nobility_source qyParm_userNum:model.fUser.user_number role:model.user_role_flg medal:model.user_radio_guard_top_flg qyParm_isNew:model.fUser.user_show_new titleUrl:@""];

        self.qyParm_fansTeamLevelView.hidden = false;
        self.qyParm_fansTeamLevelView.groupName = model.fUser.fans_group_name;
        [self.qyParm_fansTeamLevelView userSetLevel:model.fUser.fans_group_user_level];
    }else{
        self.qyParm_fansTeamLevelView.hidden = true;
        [self.qyParm_levelView setLevle:model.fUser.user_rich_level qyParm_user_charm_level:model.fUser.user_charm_level KnighthoodUrl:model.fUser.user_nobility_source qyParm_userNum:model.fUser.user_number role:model.user_role_flg medal:model.user_radio_guard_top_flg qyParm_isNew:model.fUser.user_show_new titleUrl:model.fUser.user_title_source];
    }
    
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.fUser.user_avatar];

    self.qyParm_contentLabel.textLayout = self.layout.qyParm_contentTextLayout;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarLayout;
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
    [self.qyParm_roleLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_roleLabel.height * 0.5];
    
    self.qyParm_nUserImageView.frame = self.layout.qyParm_newIconLayout;
    

    
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLayout;
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    


    self.qyParm_bubbleView.frame = self.layout.qyParm_bubbleLayout;
    
    self.qyParm_chbubbleView.frame = self.layout.qyParm_bubbleLayout;

    
    self.qyParm_levelView.frame = CGRectMake(self.qyParm_nicknameLabel.left, self.qyParm_nicknameLabel.bottom, self.qyParm_levelView.width, self.qyParm_levelView.height);
    
    [self.qyParm_bubbleView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
}


@end

