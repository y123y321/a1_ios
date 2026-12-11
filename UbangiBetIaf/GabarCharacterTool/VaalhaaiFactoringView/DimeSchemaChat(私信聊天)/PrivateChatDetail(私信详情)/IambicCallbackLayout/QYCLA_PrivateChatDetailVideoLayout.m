
#import "QYCLA_PrivateChatDetailVideoLayout.h"

@implementation QYCLA_PrivateChatDetailVideoLayout

@synthesize cellHeight = _cellHeight;
@synthesize qyParm_statusLayout = _qyParm_statusLayout;

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];

    
    CGFloat coverImageViewY = CGRectGetMinY(self.qyParm_avatarImageViewLayout) + kScaleWidth(10);
    CGFloat coverImageViewW = kScaleWidth(105);
    CGFloat coverImageViewH = kScaleWidth(155);
    CGFloat coverImageViewX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(self.qyParm_avatarImageViewLayout) - AVATAR_CONTENT_HORIZONTAL_PADDING - coverImageViewW : CGRectGetMaxX(self.qyParm_avatarImageViewLayout) + AVATAR_CONTENT_HORIZONTAL_PADDING;
    _qyParm_coverImageViewLayout = CGRectMake(coverImageViewX, coverImageViewY, coverImageViewW, coverImageViewH);
    
    _qyParm_playButtonLayout = _qyParm_coverImageViewLayout;
    
    
    
    CGFloat statusW = STATUS_WIDTH;
    CGFloat statusH = STATUS_HEIGHT;
    CGFloat statusX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(_qyParm_playButtonLayout) - kScaleWidth(10) - statusW : CGRectGetMaxX(_qyParm_playButtonLayout) + kScaleWidth(10);
    CGFloat statusY = CGRectGetMaxY(_qyParm_playButtonLayout) - statusH;
    _qyParm_statusLayout = CGRectMake(statusX, statusY, statusW, statusH);

    _cellHeight = CGRectGetMaxY(_qyParm_coverImageViewLayout) + CELL_PADDING;
    
    
    kLog(@"---video=%f", _cellHeight);
    
}

@end
