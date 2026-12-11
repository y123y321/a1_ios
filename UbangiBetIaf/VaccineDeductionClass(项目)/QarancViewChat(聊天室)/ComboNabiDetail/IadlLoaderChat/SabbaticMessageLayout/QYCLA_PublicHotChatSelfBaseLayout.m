
#import "QYCLA_PublicHotChatSelfBaseLayout.h"

@implementation QYCLA_PublicHotChatSelfBaseLayout

@synthesize qyParm_avatarLayout = _qyParm_avatarLayout;
@synthesize qyParm_nicknameLayout = _qyParm_nicknameLayout;
@synthesize qyParm_contentLayout = _qyParm_contentLayout;
@synthesize qyParm_bubbleLayout = _qyParm_bubbleLayout;
@synthesize cellHeight = _cellHeight;

- (void)setQyParm_chatModel:(QYCLA_PublicHotChatModel *)qyParm_chatModel {
    [super setQyParm_chatModel:qyParm_chatModel];
    
    
    
    CGFloat avatarY = AVATAR_TO_BORDER_HEIGHT;
    CGFloat avatarW = CHAT_AVATAR_WIDTH_HEIGHT;
    CGFloat avatarH = CHAT_AVATAR_WIDTH_HEIGHT;
    CGFloat avatarX = kWidth - AVATAR_TO_BORDER_WIDTH - avatarW;
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    
    CGFloat nicknameY = avatarY;
    CGFloat nicknameW = self.qyParm_nicknameTextLayout.textBoundingSize.width;
    CGFloat nicknameH = self.qyParm_nicknameTextLayout.textBoundingSize.height;
    CGFloat nicknameX = avatarX - AVATAR_TO_CONTENT_WIDTH - nicknameW;
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    
    
    CGFloat contentX = CONTENT_PADDING + kScaleWidth(10);
    CGFloat contentY = CONTENT_PADDING + kScaleWidth(10);
    CGFloat qyParm_contentW = self.qyParm_contentTextLayout.textBoundingSize.width;
    CGFloat qyParm_contentH = self.qyParm_contentTextLayout.textBoundingSize.height;
    _qyParm_contentLayout = CGRectMake(contentX, contentY, qyParm_contentW, qyParm_contentH);

    
    CGFloat bubbleY = nicknameY+nicknameH*2;
    CGFloat bubbleW = self.qyParm_contentLayout.size.width + self.qyParm_contentLayout.origin.x * 2;
    CGFloat bubbleH = self.qyParm_contentLayout.size.height + self.qyParm_contentLayout.origin.y * 2;
    CGFloat bubbleX = avatarX - AVATAR_TO_CONTENT_WIDTH - bubbleW + kScaleWidth(10);
    _qyParm_bubbleLayout = CGRectMake(bubbleX, bubbleY, bubbleW, bubbleH);
    
    
    _cellHeight = MAX(CGRectGetMaxY(_qyParm_avatarLayout), CGRectGetMaxY(_qyParm_bubbleLayout));
}

@end
