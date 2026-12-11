
#import "QYCLA_PrivateChatDetailBaseCell.h"


@interface QYCLA_PrivateChatDetailBaseCell ()


@end

static NSString *const reuseId = @"QYCLA_PrivateChatDetailBaseCell";
@implementation QYCLA_PrivateChatDetailBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_PrivateChatDetailBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }

    return cell;
    
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = kBackgroundColor;
        [self qyFunc_setUpCell];
        
        [self qyFunc_otherConfig];
    }
    return self;
}

- (void)qyFunc_otherConfig {
    
}

- (void)qyFunc_setUpCell {
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor999;
    qyParm_timeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [qyParm_avatarView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(hn_avatarClick)]];
    [self.contentView addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    

    UIImageView *qyParm_statusImageView = [[UIImageView alloc] init];
    qyParm_statusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("private_chat_send_message_fail")];

    [self.contentView addSubview:qyParm_statusImageView];
    self.qyParm_statusImageView = qyParm_statusImageView;
    
}

- (void)hn_avatarClick {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_cell:didTouchAvatarWithLayout:indexPath:)]) {
        [self.delegate qyFunc_cell:self didTouchAvatarWithLayout:self.layout indexPath:_indexPath];
    }
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.layout = layout;
    
    
    self.qyParm_timeLabel.text = [layout.qyParm_chatModel.time qyFunc_returnChatDateFromTimeStamp];
    HNPrivateChatUserModel *fromUser = layout.qyParm_chatModel.fromUser;
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:fromUser.user_avatar decorationUrl:fromUser.user_frame_source WithSvgaUrl:fromUser.user_avatar_frame_svga];
   
    self.qyParm_statusImageView.hidden = !(layout.qyParm_chatModel.timStatus == Msg_Status_Fail);
    
    kLog(@"%@",layout.qyParm_chatModel.status);
    
   
    [self layoutSubviews];
}

- (void)layoutSubviews {
    
    self.qyParm_timeLabel.frame = self.layout.qyParm_timeLabelLayout;
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat avatarViewW = self.layout.qyParm_avatarImageViewLayout.size.width * scale;
    CGFloat avatarViewH = self.layout.qyParm_avatarImageViewLayout.size.height * scale;
    CGFloat avatarViewX = self.layout.qyParm_avatarImageViewLayout.origin.x + (self.layout.qyParm_avatarImageViewLayout.size.width - avatarViewW) * 0.5;
    CGFloat avatarViewY = self.layout.qyParm_avatarImageViewLayout.origin.y + (self.layout.qyParm_avatarImageViewLayout.size.height - avatarViewH) * 0.5;
    self.qyParm_avatarView.frame = CGRectMake(avatarViewX, avatarViewY, avatarViewW, avatarViewH);
    
 
    
    self.qyParm_statusImageView.frame = self.layout.qyParm_statusLayout;
}

@end
