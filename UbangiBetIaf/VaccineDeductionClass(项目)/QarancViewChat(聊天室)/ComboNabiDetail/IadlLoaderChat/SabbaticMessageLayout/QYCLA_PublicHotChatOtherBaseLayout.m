
#import "QYCLA_PublicHotChatOtherBaseLayout.h"

@implementation QYCLA_PublicHotChatOtherBaseLayout
@synthesize qyParm_avatarLayout = _qyParm_avatarLayout;
@synthesize qyParm_nicknameLayout = _qyParm_nicknameLayout;
@synthesize qyParm_contentLayout = _qyParm_contentLayout;
@synthesize qyParm_bubbleLayout = _qyParm_bubbleLayout;
@synthesize cellHeight = _cellHeight;

- (void)setQyParm_chatModel:(QYCLA_PublicHotChatModel *)qyParm_chatModel {
    [super setQyParm_chatModel:qyParm_chatModel];
    
    
    CGFloat avatarX = AVATAR_TO_BORDER_WIDTH;
    CGFloat avatarY = AVATAR_TO_BORDER_HEIGHT;
    CGFloat avatarW = CHAT_AVATAR_WIDTH_HEIGHT;
    CGFloat avatarH = CHAT_AVATAR_WIDTH_HEIGHT;
    _qyParm_avatarLayout = CGRectMake(avatarX, avatarY, avatarW, avatarH);
    
    
    CGFloat nicknameX = CGRectGetMaxX(_qyParm_avatarLayout) + AVATAR_TO_CONTENT_WIDTH;
    CGFloat nicknameY = avatarY;
    CGFloat nicknameW = self.qyParm_nicknameTextLayout.textBoundingSize.width;
    CGFloat nicknameH = self.qyParm_nicknameTextLayout.textBoundingSize.height;
    _qyParm_nicknameLayout = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    

    CGFloat contentX = CONTENT_PADDING + kScaleWidth(10);
    CGFloat contentY = CONTENT_PADDING + kScaleWidth(10);
    CGFloat qyParm_contentW = self.qyParm_contentTextLayout.textBoundingSize.width;
    CGFloat qyParm_contentH = self.qyParm_contentTextLayout.textBoundingSize.height;
    _qyParm_contentLayout = CGRectMake(contentX, contentY, qyParm_contentW, qyParm_contentH);
    
    CGFloat bubbleX = nicknameX - kScaleWidth(10);
    CGFloat bubbleY = nicknameY+nicknameH*2;
    CGFloat bubbleW = self.qyParm_contentLayout.size.width + self.qyParm_contentLayout.origin.x * 2;
    CGFloat bubbleH = self.qyParm_contentLayout.size.height + self.qyParm_contentLayout.origin.y * 2;
    _qyParm_bubbleLayout = CGRectMake(bubbleX, bubbleY, bubbleW, bubbleH);
    
    
    _cellHeight = MAX(CGRectGetMaxY(_qyParm_avatarLayout), CGRectGetMaxY(_qyParm_bubbleLayout));
}

@end
