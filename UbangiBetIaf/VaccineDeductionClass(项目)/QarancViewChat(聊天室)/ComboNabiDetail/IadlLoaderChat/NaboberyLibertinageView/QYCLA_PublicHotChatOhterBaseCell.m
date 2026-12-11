
#import "QYCLA_PublicHotChatOhterBaseCell.h"
#import "QYCLA_PublicHotChatOtherBaseLayout.h"

@interface QYCLA_PublicHotChatOhterBaseCell ()
@property (nonatomic, strong) QYCLA_PublicHotChatOtherBaseLayout *layout;
@end
@implementation QYCLA_PublicHotChatOhterBaseCell

static NSString *const reuseId = @"QYCLA_PublicHotChatOhterBaseCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_PublicHotChatOhterBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PublicHotChatOhterBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_PublicHotChatBaseLayout *)layout {
    
    self.layout = (QYCLA_PublicHotChatOtherBaseLayout *)layout;

    QYCLA_PublicHotChatModel *qyParm_chatModel = layout.qyParm_chatModel;
    
    self.qyParm_bubbleView.qyParm_isSelf = YES;
    
    
    NSString *bubbleLocal;
    
    if (qyParm_chatModel.messageType == YZEPublicHotChatMessageGift) {
        bubbleLocal = kHMD("publich_hot_chat_bubble_official");

    } else {
        if ([qyParm_chatModel.fromUser.user_gender isEqualToString:kFemale]) {


            bubbleLocal = kHMD("publich_hot_chat_bubble_female");

        } else {
            bubbleLocal = kHMD("publich_hot_chat_bubble_male");

        }
    }
    
    [self.qyParm_bubbleView qyFunc_setViewDataWithBubbleId:@"" bubbleLocalImage:bubbleLocal  bubbleUrl:layout.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source qyParm_gifModel:layout.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_gif_list];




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
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    
    
    self.qyParm_labelView.left = self.nickname.left;
    self.qyParm_labelView.mj_y = CGRectGetMaxY(self.nickname.frame);

}

@end
