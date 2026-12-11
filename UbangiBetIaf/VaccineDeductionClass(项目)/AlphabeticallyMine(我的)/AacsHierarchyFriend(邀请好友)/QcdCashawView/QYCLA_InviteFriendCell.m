
#import "QYCLA_InviteFriendCell.h"
#import "QYCLA_InviteFriendModel.h"
@interface QYCLA_InviteFriendCell ()
@property (nonatomic, weak) UIButton *qyParm_inviteButton;
@property (nonatomic, strong) QYCLA_InviteFriendLayout *layout;

@end

@implementation QYCLA_InviteFriendCell
static NSString * const reuseId = @"QYCLA_InviteFriendCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_InviteFriendCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_InviteFriendCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
    
}



- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    self.qyParm_nicknameLabel.textColor = kTitleColor222;
    
    UIButton *qyParm_inviteButton = [[UIButton alloc] init];
    [qyParm_inviteButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_inviteButton.titleLabel.font = kGlobelMediumFont(12);
    [qyParm_inviteButton addTarget:self action:@selector(qyFunc_inviteFriend) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_inviteButton];
    self.qyParm_inviteButton = qyParm_inviteButton;
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_countDown) name:qyParm_MCO_INVITE_FRIEND_COUNT_DOWN_NOTIFICATION object:nil];
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRelationBaseLayout *)layout {
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.layout = (QYCLA_InviteFriendLayout *)layout;
    
    QYCLA_InviteFriendModel *model = (QYCLA_InviteFriendModel *)layout.qyParm_baseModel;
    
    if (model.invite_count_down <= 0) {
        [self.qyParm_inviteButton setTitle:@"邀请" forState:UIControlStateNormal];
        self.qyParm_inviteButton.backgroundColor = kThemeColor;
    } else {
        [self.qyParm_inviteButton setTitle:@"已邀请" forState:UIControlStateNormal];
        self.qyParm_inviteButton.backgroundColor = kColor(0xDDDDDD);
    }
}

- (void)qyFunc_inviteFriend {
    
    QYCLA_InviteFriendModel *model = (QYCLA_InviteFriendModel *)self.layout.qyParm_baseModel;
    
    if (model.invite_count_down <= 0) {
        if (self.qyParm_inviteHandler) {
            self.qyParm_inviteHandler(self.indexPath);
        }
    }
}

- (void)qyFunc_countDown {
    
    QYCLA_InviteFriendModel *model = (QYCLA_InviteFriendModel *)self.layout.qyParm_baseModel;
    
    NSInteger currentTime = model.invite_count_down;
    
    NSInteger newTime = currentTime - 1;
    
    model.invite_count_down = newTime;
    
    self.layout.qyParm_baseModel = model;
    
    
    [self qyFunc_setCellDataWithLayout:self.layout];
    
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_inviteButton.frame = self.layout.qyParm_inviteButtonLayout;
    
    [self.qyParm_inviteButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_inviteButton.height * 0.5];
    
}

@end
