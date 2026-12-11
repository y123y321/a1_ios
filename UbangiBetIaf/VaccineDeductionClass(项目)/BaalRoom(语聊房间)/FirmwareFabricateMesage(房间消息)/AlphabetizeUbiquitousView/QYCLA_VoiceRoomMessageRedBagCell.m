
#import "QYCLA_VoiceRoomMessageRedBagCell.h"
#import "QYCLA_XZLevelLabelView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_VoiceRoomMessageRedBagCell ()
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
@property (nonatomic, weak) UIView *qyParm_redBagView;
@property (nonatomic, weak) UILabel *qyParm_redBagNameLabel;
@property (nonatomic, weak) UILabel *qyParm_redBagTipsLabel;


@property (nonatomic, strong) QYCLA_VoiceRoomMessageChatLayout *layout;

@end

static NSString *const reuseId = @"QYCLA_VoiceRoomMessageRedBagCell";
@implementation QYCLA_VoiceRoomMessageRedBagCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_VoiceRoomMessageRedBagCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomMessageRedBagCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    
    UIView *qyParm_redBagView = [[UIView alloc] init];
    [self.contentView addSubview:qyParm_redBagView];
    self.qyParm_redBagView = qyParm_redBagView;

    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_message_redbag_icon")]];

    [self.qyParm_redBagView addSubview:qyParm_img];
    qyParm_img.whc_Size(kScaleWidth(21), kScaleWidth(29)).whc_LeftSpace(kScaleWidth(8)).whc_CenterY(0);
    
    
    UILabel *qyParm_redNameLab = [[UILabel alloc] init];
    qyParm_redNameLab.font = NICKNAME_FONT;
    qyParm_redNameLab.textColor = [UIColor whiteColor];
    [self.qyParm_redBagView addSubview:qyParm_redNameLab];
    self.qyParm_redBagNameLabel = qyParm_redNameLab;

    UILabel *redTipLab = [[UILabel alloc] init];
    redTipLab.font = kGlobelRegularFont(10);
    redTipLab.textColor = [UIColor whiteColor];
    [self.qyParm_redBagView addSubview:redTipLab];
    self.qyParm_redBagTipsLabel = redTipLab;

    qyParm_redNameLab.whc_LeftSpaceToView(kScaleWidth(5), qyParm_img).whc_TopSpaceEqualViewOffset(qyParm_img, -2).whc_RightSpace(5);
    redTipLab.whc_LeftSpaceEqualView(qyParm_redNameLab).whc_BottomSpaceEqualViewOffset(qyParm_img, -2).whc_RightSpace(5);

    
    [qyParm_redBagView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap2)]];

    
    
    QYCLA_XZLevelLabelView *leveleView = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:leveleView];
    self.qyParm_levelView = leveleView;
}

- (void)qyFunc_tap {
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)self.layout.model;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = model.fUser.user_id;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
    
}

- (void)qyFunc_tap2 {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_clickRedBag:)]) {
        [self.delegate qyFunc_clickRedBag:self.layout];
    }
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageChatLayout *)layout {
    self.layout = layout;
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)layout.model;
    
    self.qyParm_nicknameLabel.text = layout.nickname;
    
    self.qyParm_nicknameLabel.textColor = kRGBColor(0xFFFFFF, 0.8);

    
    self.qyParm_nUserImageView.hidden = ![model.fUser.user_show_new isEqualToString:@"Y"];




    
    self.qyParm_levelView.qyParm_user_agent_category = model.fUser.user_agent_category;
    [self.qyParm_levelView setLevle:model.fUser.user_rich_level qyParm_user_charm_level:model.fUser.user_charm_level KnighthoodUrl:model.fUser.user_nobility_source qyParm_userNum:model.fUser.user_number role:model.user_role_flg medal:model.user_radio_guard_top_flg qyParm_isNew:model.fUser.user_show_new];

    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.fUser.user_avatar];

    
    
    self.qyParm_redBagNameLabel.text = model.content;
    
    NSString *showStr = @"领取红包";
    if (model.redBagState == 0) {
        self.qyParm_redBagView.backgroundColor = kColor(0xFFB440);
    }else{
        self.qyParm_redBagView.backgroundColor = kColor(0xFFCD81);
        switch (model.redBagState) {
            case YZERoomRedBagExpires:
                showStr = @"已过期";
                break;
            case YZERoomRedBagOver:
                showStr = @"已被抢光";
                break;
            case YZERoomRedBagNoraml:
            case YZERoomRedBagRepeatGet:
                showStr = @"已领取";
                break;
            case YZERoomRedBagReturn:
                showStr = @"已过期";
                break;
            case YZERoomRedBagNotHaveAuth:
                showStr = @"不可领取";
                break;
            default:
                break;
        }
    }
    self.qyParm_redBagTipsLabel.text = showStr;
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
    
    self.qyParm_redBagView.frame = self.layout.qyParm_bubbleLayout;

    self.qyParm_levelView.frame = CGRectMake(self.qyParm_nicknameLabel.left, self.qyParm_nicknameLabel.bottom, self.qyParm_levelView.width, self.qyParm_levelView.height);
    [self.qyParm_redBagView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
}


@end
