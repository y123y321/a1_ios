
#import "QYCLA_PrivateChatListBaseCell.h"
#import "QYCLA_PrivateChatListBaseLayout.h"
#import "QYCLA_PrivateChatListBaseModel.h"
#import "QYCLA_AvatarView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_PrivateChatListBaseCell ()
@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;
@property (nonatomic, weak) YYLabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UILabel *qyParm_contentLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, strong) QYCLA_PrivateChatListBaseLayout *layout;
@end

@implementation QYCLA_PrivateChatListBaseCell

static NSString *const reuseId = @"QYCLA_PrivateChatListBaseCell";

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_PrivateChatListBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatListBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [qyParm_avatarView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    [self.contentView addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    

    
    
    YYLabel *qyParm_nicknameLabel = [[YYLabel alloc] init];
    qyParm_nicknameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nicknameLabel.textVerticalAlignment = YYTextVerticalAlignmentCenter;
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    
    UILabel *qyParm_contentLabel = [[UILabel alloc] init];
    qyParm_contentLabel.font = kGlobelMediumFont(14);
    qyParm_contentLabel.textColor = kTitleColor999;
    [self.contentView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    qyParm_timeLabel.textColor = kTitleColor999;
    [self.contentView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    UILabel *qyParm_unreadLabel = [[UILabel alloc] init];
    qyParm_unreadLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_unreadLabel.backgroundColor = [UIColor redColor];
    qyParm_unreadLabel.font = kGlobelRegularFont(10);
    qyParm_unreadLabel.textColor = kColor(0xffffff);
    [self.contentView addSubview:qyParm_unreadLabel];
    self.qyParm_unreadLabel = qyParm_unreadLabel;
    
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("icon_jinggao")];

    [self.contentView addSubview:img1];
    img1.tag = 92399;
    img1.hidden = true;
    img1.whc_SizeWH(kMargin16).whc_CenterYToView(0, qyParm_contentLabel).whc_LeftSpaceEqualView(qyParm_contentLabel);
    
}

- (UIColor *)contentNormalColor {
    if (!_contentNormalColor) {
        _contentNormalColor = kTitleColor999;
    }
    return _contentNormalColor;
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatListBaseLayout *)layout {
    self.layout = layout;
    
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:layout.qyParm_baseModel.user_avatar decorationUrl:layout.qyParm_baseModel.user_frame_source WithSvgaUrl:layout.qyParm_baseModel.user_avatar_frame_svga];
    
    self.qyParm_nicknameLabel.textLayout = layout.qyParm_nicknameTextLayout;
    
    self.qyParm_contentLabel.text = layout.content;
    
    self.qyParm_timeLabel.text = [layout.qyParm_baseModel.update_time qyFunc_returnChatDateFromTimeStamp2];
    
    self.qyParm_unreadLabel.hidden = [layout.qyParm_baseModel.unread integerValue] <= 0;
    
    self.qyParm_unreadLabel.text = layout.qyParm_unread;
    
    if (layout.qyParm_baseModel.last_forbid) {
        self.qyParm_contentLabel.textColor = kRed2Color;
        [self.contentView viewWithTag:92399].hidden = false;
        self.qyParm_contentLabel.text = kstrForMat(kHMD("     "), layout.content);
        self.qyParm_timeLabel.textColor = kTitleColor999;
    }else{
        self.qyParm_contentLabel.textColor = self.contentNormalColor;
        self.qyParm_timeLabel.textColor = kTitleColor999;
        [self.contentView viewWithTag:92399].hidden = true;
    }
    
    if (layout.qyParm_baseModel.user_chat_dialog_top_time.isNotBlank && layout.qyParm_baseModel.user_chat_dialog_top_time.integerValue > 0) {
        self.contentView.backgroundColor =  kColor(0xFAFAFA);
    }else{
        self.contentView.backgroundColor =  kWhiteColor;
    }
    

    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)qyFunc_tapAvatar {
    
    if (self.qyParm_avatarTouchHandler) {
        self.qyParm_avatarTouchHandler();
    }

}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    
    CGFloat avatarViewW = self.layout.qyParm_avatarLayout.size.width * scale;
    CGFloat avatarViewH = self.layout.qyParm_avatarLayout.size.height * scale;
    CGFloat avatarViewX = self.layout.qyParm_avatarLayout.origin.x + (self.layout.qyParm_avatarLayout.size.width - avatarViewW) * 0.5;
    CGFloat avatarViewY = self.layout.qyParm_avatarLayout.origin.y + (self.layout.qyParm_avatarLayout.size.height - avatarViewH) * 0.5;
    self.qyParm_avatarView.frame = CGRectMake(avatarViewX, avatarViewY, avatarViewW, avatarViewH);
    
    
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLayout;
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    self.qyParm_unreadLabel.frame = self.layout.qyParm_unreadLayout;
    [self.qyParm_unreadLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_unreadLabel.height * 0.5];
    self.qyParm_timeLabel.frame = self.layout.qyParm_timeLayout;
    
}

@end
