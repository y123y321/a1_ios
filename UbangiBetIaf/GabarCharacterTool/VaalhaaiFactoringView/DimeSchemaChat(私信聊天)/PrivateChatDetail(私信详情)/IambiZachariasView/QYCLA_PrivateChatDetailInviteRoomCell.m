
#import "QYCLA_PrivateChatDetailInviteRoomCell.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_VoiceRoomTool.h"
@interface QYCLA_PrivateChatDetailInviteRoomCell ()

@property (nonatomic, weak) UIImageView *qyParm_inviteImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_subtilteLabel;
@property (nonatomic, weak) UIButton *qyParm_goButton;
@property (nonatomic, strong) QYCLA_PrivateChatDetailInviteRoomLayout *layout;
@end
static NSString * const reuseId = @"QYCLA_PrivateChatDetailInviteRoomCell";

@implementation QYCLA_PrivateChatDetailInviteRoomCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    
    QYCLA_PrivateChatDetailInviteRoomCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailInviteRoomCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    UIImageView *qyParm_inviteImageView = [[UIImageView alloc] init];
    qyParm_inviteImageView.userInteractionEnabled = YES;
    qyParm_inviteImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("private_chat_invite_background")];

    [self.contentView addSubview:qyParm_inviteImageView];
    self.qyParm_inviteImageView = qyParm_inviteImageView;
 

    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kColor(0xffffff);
    titleLabel.font = kGlobelRegularFont(13);
    [qyParm_inviteImageView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_subtilteLabel = [[UILabel alloc] init];
    qyParm_subtilteLabel.textColor = kColor(0xffffff);
    qyParm_subtilteLabel.font = kGlobelRegularFont(14);
    [qyParm_inviteImageView addSubview:qyParm_subtilteLabel];
    self.qyParm_subtilteLabel = qyParm_subtilteLabel;
    
    
    QYCLA_GradientButton *qyParm_goButton = [[QYCLA_GradientButton alloc] init];
    qyParm_goButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_goButton.qyParm_gradientColorArrays = @[kColor(0xFF8BCC), kColor(0xFF6DDC)];
    [qyParm_goButton setTitle:@"接受" forState:UIControlStateNormal];
    [qyParm_goButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_goButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_goButton addTarget:self action:@selector(qyFunc_enterRoom) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_inviteImageView addSubview:qyParm_goButton];
    self.qyParm_goButton = qyParm_goButton;
    
}

- (void)qyFunc_enterRoom {
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomInviteEnter];
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:self.userId room_id:self.layout.qyParm_chatModel.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




       
   }];
    
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.layout = (QYCLA_PrivateChatDetailInviteRoomLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];

    
    
    self.titleLabel.text = self.layout.qyParm_chatModel.content;
    
    self.qyParm_subtilteLabel.text = self.layout.qyParm_chatModel.room_name;

    
    
    self.qyParm_goButton.hidden = layout.qyParm_isSendBySelf;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_inviteImageView.frame = self.layout.qyParm_inviteImageLayout;
    
    self.titleLabel.frame = self.layout.qyParm_titleLayout;
    
    self.qyParm_subtilteLabel.frame = self.layout.qyParm_subTitleLayout;
    
    self.qyParm_goButton.frame = self.layout.qyParm_goButtonLayout;
    [self.qyParm_goButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_goButton.height * 0.5];
}

@end
