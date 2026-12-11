
#import "QYCLA_PrivateChatDetailInviteRoomLayout.h"

@implementation QYCLA_PrivateChatDetailInviteRoomLayout
@synthesize cellHeight = _cellHeight;
- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    
    CGFloat inviteImageW = kScaleWidth(205);
    CGFloat inviteImageH = kScaleWidth(82);
    CGFloat inviteImageX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(self.qyParm_avatarImageViewLayout) - AVATAR_CONTENT_HORIZONTAL_PADDING - inviteImageW : CGRectGetMaxX(self.qyParm_avatarImageViewLayout) + AVATAR_CONTENT_HORIZONTAL_PADDING;
    CGFloat inviteImageY = CGRectGetMinY(self.qyParm_avatarImageViewLayout) + kScaleWidth(10);
    _qyParm_inviteImageLayout = CGRectMake(inviteImageX, inviteImageY, inviteImageW, inviteImageH);
    
    CGFloat goButtonW = kScaleWidth(50);
    CGFloat goButtonH = kScaleWidth(22);
    CGFloat goButtonX = inviteImageW - goButtonW - kScaleWidth(8);
    CGFloat goButtonY = (inviteImageH - goButtonH) * 0.5;
    _qyParm_goButtonLayout = CGRectMake(goButtonX, goButtonY, goButtonW, goButtonH);
    
    CGFloat subTitleH = kScaleWidth(16);
    CGFloat qyParm_titleH = kScaleWidth(15);
    CGFloat margin = kScaleWidth(10);
    
    CGFloat titleX = kScaleWidth(11);
    CGFloat titleY = (inviteImageH - subTitleH - qyParm_titleH - margin) * 0.5;
    CGFloat titleW = self.qyParm_isSendBySelf == YES ? inviteImageW - titleX * 2 : goButtonX - titleX * 2;
    _qyParm_titleLayout = CGRectMake(titleX, titleY, titleW, qyParm_titleH);
    
    
    CGFloat subTitleX = titleX;
    CGFloat subTitleY = CGRectGetMaxY(_qyParm_titleLayout) + margin;
    CGFloat subTitleW = titleW;
    _qyParm_subTitleLayout = CGRectMake(subTitleX, subTitleY, subTitleW, subTitleH);
    
    
    _cellHeight = CGRectGetMaxY(_qyParm_inviteImageLayout) + CELL_PADDING;
}

@end
