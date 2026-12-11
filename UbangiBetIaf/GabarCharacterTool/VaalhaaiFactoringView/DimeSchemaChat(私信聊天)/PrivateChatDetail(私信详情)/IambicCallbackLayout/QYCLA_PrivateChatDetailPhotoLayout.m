
#import "QYCLA_PrivateChatDetailPhotoLayout.h"

@implementation QYCLA_PrivateChatDetailPhotoLayout

@synthesize cellHeight = _cellHeight;
@synthesize qyParm_statusLayout = _qyParm_statusLayout;

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];

    
    CGFloat photoImageViewY = CGRectGetMinY(self.qyParm_avatarImageViewLayout) + kScaleWidth(10);
    CGFloat photoImageViewW = kScaleWidth(105);
    CGFloat photoImageViewH = kScaleWidth(155);
    CGFloat photoImageViewX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(self.qyParm_avatarImageViewLayout) - AVATAR_CONTENT_HORIZONTAL_PADDING - photoImageViewW : CGRectGetMaxX(self.qyParm_avatarImageViewLayout) + AVATAR_CONTENT_HORIZONTAL_PADDING;
    _qyParm_photoImageViewLayout = CGRectMake(photoImageViewX, photoImageViewY, photoImageViewW, photoImageViewH);
    
    
    CGFloat statusW = STATUS_WIDTH;
    CGFloat statusH = STATUS_HEIGHT;
    CGFloat statusX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(_qyParm_photoImageViewLayout) - kScaleWidth(10) - statusW : CGRectGetMaxX(_qyParm_photoImageViewLayout) + kScaleWidth(10);
    CGFloat statusY = CGRectGetMaxY(_qyParm_photoImageViewLayout) - statusH;
    _qyParm_statusLayout = CGRectMake(statusX, statusY, statusW, statusH);
    
    
    CGFloat giftLabelW = kScaleWidth(30);
    CGFloat giftLabelH = kScaleWidth(15);
    CGFloat giftLabelX = photoImageViewW - giftLabelW - kScaleWidth(5);
    CGFloat giftLabelY = photoImageViewH - giftLabelH - kScaleWidth(5);
    _qyParm_giftLabelLayout = CGRectMake(giftLabelX, giftLabelY, giftLabelW, giftLabelH);
    
  
    
    _cellHeight = CGRectGetMaxY(_qyParm_photoImageViewLayout) + CELL_PADDING;
    
    kLog(@"---photo=%f", _cellHeight);
}


@end
