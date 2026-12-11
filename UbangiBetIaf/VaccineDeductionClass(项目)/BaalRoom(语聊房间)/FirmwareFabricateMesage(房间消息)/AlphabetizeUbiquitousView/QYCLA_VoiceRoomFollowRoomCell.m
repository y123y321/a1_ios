
#import "QYCLA_VoiceRoomFollowRoomCell.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_JPSuspensionEntrance.h"
@interface QYCLA_VoiceRoomFollowRoomCell ()
@property (nonatomic, strong) QYCLA_VoiceRoomFollowRoomLayout *layout;
@property (nonatomic, weak) UIImageView *qyParm_followImageView;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_followButton;
@end

static NSString *const reuseId = @"QYCLA_VoiceRoomFollowRoomCell";

@implementation QYCLA_VoiceRoomFollowRoomCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_VoiceRoomFollowRoomCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomFollowRoomCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_otherConfig {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_cancleFollowRoom) name:qyParm_MCOVoiceRoomCancelFollowRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_followRoom) name:qyParm_MCOVoiceRoomFollowRoomSuccessNotification object:nil];
}


- (void)qyFunc_setUpCell {
    
    UIImageView *qyParm_followImageView = [[UIImageView alloc] init];
    qyParm_followImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_message_follow_icon")];

    [self.contentView addSubview:qyParm_followImageView];
    self.qyParm_followImageView = qyParm_followImageView;
    
    QYCLA_GradientButton *qyParm_followButton = [[QYCLA_GradientButton alloc] init];
    qyParm_followButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    [qyParm_followButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_followButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_followButton addTarget:self action:@selector(qyFunc_follow) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_followButton];
    self.qyParm_followButton = qyParm_followButton;
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomFollowRoomLayout *)layout {
    self.layout = layout;
    QYCLA_VoiceRoomMessageFollowModel *followModel = (QYCLA_VoiceRoomMessageFollowModel *)layout.model;
    NSString *trueStr = @"已收藏";
    NSString *falseStr = @"收藏房间";
    if (followModel.isLive) {
        [self.qyParm_followImageView setImage:kIMAGEMake(kHMD("room_message_live_follow_icon"))];

        trueStr = @"已关注";
        falseStr = @"关注主播";
    }
    
    if (followModel.is_follow == YES) {
        self.qyParm_followButton.userInteractionEnabled = NO;
        [self.qyParm_followButton setTitle:trueStr forState:UIControlStateNormal];
        self.qyParm_followButton.qyParm_gradientColorArrays = @[kColor(0xDDDDDD), kColor(0xDDDDDD)];
    } else {
        self.qyParm_followButton.userInteractionEnabled = YES;
        [self.qyParm_followButton setTitle:falseStr forState:UIControlStateNormal];
        self.qyParm_followButton.qyParm_gradientColorArrays = @[kColor(0xFF8BCC), kColor(0xFF8BCC)];
    }
    
    [self.qyParm_followButton setNeedsDisplay];
}

- (void)qyFunc_cancleFollowRoom {
    QYCLA_VoiceRoomMessageFollowModel *followModel = (QYCLA_VoiceRoomMessageFollowModel *)self.layout.model;
    followModel.is_follow = NO;
    [self.layout qyFunc_layoutWithModel:followModel];
    [self qyFunc_setCellDataWithLayout:self.layout];
}

- (void)qyFunc_followRoom {
    QYCLA_VoiceRoomMessageFollowModel *followModel = (QYCLA_VoiceRoomMessageFollowModel *)self.layout.model;
    followModel.is_follow = YES;
    [self.layout qyFunc_layoutWithModel:followModel];
    [self qyFunc_setCellDataWithLayout:self.layout];
}

- (void)qyFunc_follow {
    QYCLA_VoiceRoomMessageFollowModel *followModel = (QYCLA_VoiceRoomMessageFollowModel *)self.layout.model;

    if (followModel.isLive) {
        [QYCLA_MGJRouter openURL:kHMD("live_room_mesg_click_follow")];

        return;
    }
    
    [QYCLA_CommonRequestManager qyFunc_setCollectionWithRoom_id:JPSEInstance.qyParm_currentSuspensionId qySucHandler:^(id  _Nonnull responseObject) {
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_followImageView.frame = self.layout.qyParm_followImageLayout;
    
    self.qyParm_followButton.frame = self.layout.qyParm_followButtonLayout;
    [self.qyParm_followButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_followButton.height * 0.5];
    
}

@end
