
#import "QYCLA_XZVoiceExpressionCell.h"
#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_VoiceRoomMessageChatLayout.h"

static NSString *const reuseId = @"QYCLA_XZVoiceExpressionCell";

@interface QYCLA_XZVoiceExpressionCell ()

@property (nonatomic, weak) UIImageView *qyParm_nUserImageView;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UIImageView *qyParm_medalImageView;
@property (nonatomic, weak) UIImageView *qyParm_roleLabel;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;

@property (nonatomic, weak) UIImageView *qyParm_liangImageView;

@property (nonatomic, weak) UIImageView *qyParm_jwImageView;
@property (nonatomic, weak) UIImageView *qyParm_mlImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;

@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_levelView;
@property (nonatomic, strong) QYCLA_BUserBoxImageView *qyParm_gifImgView;
@property (nonatomic, strong) QYCLA_XZVoiceRoomMsgGifLayout *layout;

@end

@implementation QYCLA_XZVoiceExpressionCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_XZVoiceExpressionCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_XZVoiceExpressionCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
        
        
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    

    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    qyParm_avatarImageView.userInteractionEnabled = true;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap)]];

    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.font = NICKNAME_FONT;
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    
    _qyParm_gifImgView = [[QYCLA_BUserBoxImageView alloc] init];
    [self.contentView addSubview:_qyParm_gifImgView];
    
    
    QYCLA_XZLevelLabelView *leveleView = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:leveleView];
    self.qyParm_levelView = leveleView;
}

- (void)qyFunc_tap {
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)self.layout.model;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = model.fUser.user_id;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
    [QYCLA_MGJRouter openURL:@"open://TeamCard" withUserInfo:[parameters copy] completion:nil];




    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_XZVoiceRoomMsgGifLayout *)layout {
    self.layout = layout;
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)layout.model;
    
    self.qyParm_nicknameLabel.text = layout.nickname;
    
    if ([model.fUser.is_last_month_super_user isEqualToString:@"Y"]) {

        self.qyParm_nicknameLabel.textColor = kColor(0xFFFF47);
    }else{
        self.qyParm_nicknameLabel.textColor = kRGBColor(0xFFFFFF, 0.8);
    }

    self.qyParm_nUserImageView.hidden = ![model.fUser.user_show_new isEqualToString:@"Y"];




    self.qyParm_levelView.qyParm_user_agent_category = model.fUser.user_agent_category;
    [self.qyParm_levelView setLevle:model.fUser.user_rich_level qyParm_user_charm_level:model.fUser.user_charm_level KnighthoodUrl:model.fUser.user_nobility_source qyParm_userNum:model.fUser.user_number role:model.user_role_flg medal:model.user_radio_guard_top_flg qyParm_isNew:model.fUser.user_show_new titleUrl:model.fUser.user_title_source];

    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.fUser.user_avatar];

    
    [self.qyParm_gifImgView qyFunc_setImageWithUrl:model.content];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarLayout;
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
    [self.qyParm_roleLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_roleLabel.height * 0.5];
    
    self.qyParm_nUserImageView.frame = self.layout.qyParm_newIconLayout;
    
    self.qyParm_gifImgView.frame = self.layout.qyParm_photoImageViewLayout;
    
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLayout;
    
    
    self.qyParm_levelView.frame = CGRectMake(self.qyParm_nicknameLabel.left, self.qyParm_nicknameLabel.bottom, self.qyParm_levelView.width, self.qyParm_levelView.height);
    
}


@end
