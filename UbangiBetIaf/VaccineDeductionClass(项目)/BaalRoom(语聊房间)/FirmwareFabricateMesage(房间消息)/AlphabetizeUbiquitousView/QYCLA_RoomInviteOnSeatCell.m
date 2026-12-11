
#import "QYCLA_RoomInviteOnSeatCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomMessageChatLayout.h"


@interface QYCLA_RoomInviteOnSeatCell()
@property (nonatomic, strong) QYCLA_VoiceRoomMessageChatLayout *layout;
@property (nonatomic, weak) UIView *qyParm_bubbleView;

@property (nonatomic, weak) UILabel *qyParm_contentLab;
@property (nonatomic, weak) UILabel *qyParm_inSeatLab;

@end

static NSString *const reuseId = @"QYCLA_RoomInviteOnSeatCell";
@implementation QYCLA_RoomInviteOnSeatCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_RoomInviteOnSeatCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_RoomInviteOnSeatCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    
    UIView *qyParm_bubbleView = [[UIView alloc] init];
    qyParm_bubbleView.backgroundColor = kColor(0x3EC6FF);
    [self.contentView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    qyParm_bubbleView.userInteractionEnabled = true;
    [qyParm_bubbleView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap2)]];

    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("icon_inviteOnSeat"))];

    [self.contentView addSubview:img];
 
    UILabel *lab1 = [UILabel new];
    lab1.textColor = [UIColor whiteColor];
    lab1.font = kGlobelRegularFont(12);
    lab1.numberOfLines = 2;
    [self.contentView addSubview:lab1];
    self.qyParm_contentLab = lab1;
    
    UILabel *lab2 = [UILabel new];
    lab2.textAlignment = NSTextAlignmentCenter;
    lab2.textColor = kColor(0x3EC6FF);
    lab2.text = @"邀请上麦";
    lab2.font = kGlobelRegularFont(12);
    lab2.backgroundColor = [UIColor whiteColor];
    [self.contentView addSubview:lab2];
    self.qyParm_inSeatLab = lab2;

    
    lab2.whc_Size(kScaleWidth(64), kScaleWidth(24)).whc_RightSpaceEqualViewOffset(qyParm_bubbleView, 8).whc_CenterYToView(0, qyParm_bubbleView);
    img.whc_Size(13, 11).whc_LeftSpaceEqualViewOffset(qyParm_bubbleView, kScaleWidth(8)).whc_TopSpaceEqualViewOffset(qyParm_bubbleView, kScaleWidth(12));
    
    lab1.whc_LeftSpaceToView(4, img).whc_TopSpaceEqualViewOffset(qyParm_bubbleView, kScaleWidth(8)).whc_RightSpaceToView(7, lab2);
}

- (void)qyFunc_tap2 {
    
    kWeakObj(self);
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否邀请该用户上麦互动" leftTitle:@"取消" rightRititle:@"邀请" rightAction:^{
        kStrongObj(self);
        QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)self.layout.model;
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = model.room_id;


        parameters[@"user_id"] = model.fUser.user_id;


        [QYCLA_CommonRequestManager qyFunc_inviteSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            [Toast showTipsViewWithString:@"已经发送上麦邀请"];
        }];
    }];

    
    

}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageChatLayout *)layout {
    self.layout = layout;
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)layout.model;
    
    
    self.qyParm_contentLab.text = [NSString stringWithFormat:@"%@进房间一分钟啦，邀请Ta上麦一起玩吧～",model.fUser.user_nickname];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    self.qyParm_bubbleView.frame = self.layout.qyParm_bubbleLayout;
    [self.qyParm_bubbleView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    
    [self.qyParm_inSeatLab qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
}



@end
