
#import "QYCLA_PublicHotChatSelfBaseCell.h"
#import "QYCLA_PublicHotChatSelfBaseLayout.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_PublicHotChatSelfBaseCell ()
@property (nonatomic, strong) QYCLA_PublicHotChatSelfBaseLayout *layout;
@end

@implementation QYCLA_PublicHotChatSelfBaseCell

static NSString *const reuseId = @"QYCLA_PublicHotChatSelfBaseCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_PublicHotChatSelfBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PublicHotChatSelfBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_PublicHotChatBaseLayout *)layout {
    self.layout = (QYCLA_PublicHotChatSelfBaseLayout *)layout;
    
    self.qyParm_labelView.right =
    self.qyParm_bubbleView.qyParm_isSelf = YES;
    
    [self.qyParm_bubbleView qyFunc_setViewDataWithBubbleId:@"" bubbleLocalImage:kHMD("publich_hot_chat_bubble_self")  bubbleUrl:layout.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source qyParm_gifModel:layout.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_gif_list];




    [super qyFunc_setCellDataWithModel:layout];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat avatarViewW = self.layout.qyParm_avatarLayout.size.width * scale;
    CGFloat avatarViewH = self.layout.qyParm_avatarLayout.size.height * scale;
    CGFloat avatarViewX = self.layout.qyParm_avatarLayout.origin.x + (self.layout.qyParm_avatarLayout.size.width - avatarViewW) * 0.5;
    CGFloat avatarViewY = self.layout.qyParm_avatarLayout.origin.y + (self.layout.qyParm_avatarLayout.size.height - avatarViewH) * 0.5;
    self.qyParm_avatarView.frame = CGRectMake(avatarViewX, avatarViewY, avatarViewW, avatarViewH);
    
    
    self.nickname.frame = self.layout.qyParm_nicknameLayout;
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    
    self.qyParm_bubbleView.frame = self.layout.qyParm_bubbleLayout;
    
    self.qyParm_labelView.right = self.nickname.right;
    self.qyParm_labelView.mj_y = CGRectGetMaxY(self.nickname.frame);
}


@end
