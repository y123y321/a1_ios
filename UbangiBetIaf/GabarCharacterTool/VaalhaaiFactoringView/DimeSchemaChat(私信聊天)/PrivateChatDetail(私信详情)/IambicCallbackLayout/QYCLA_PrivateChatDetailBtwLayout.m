
#import "QYCLA_PrivateChatDetailBtwLayout.h"

@implementation QYCLA_PrivateChatDetailBtwLayout

@synthesize cellHeight = _cellHeight;
- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];

    BOOL isLong = self.qyParm_isSendBySelf && [qyParm_chatModel.intimacy_relation.operate_status integerValue]<4;
     
    CGFloat w = kScaleWidth(isLong?172:164);
    CGFloat h = kScaleWidth(isLong?115:140);

    
    _qyParm_centerViewLayout.size = CGSizeMake(kScaleWidth(36), kScaleWidth(36));
    _qyParm_containerViewLayout.size = CGSizeMake(w, h);

    if (isLong) {
        _qyParm_contentLabLayout.size = CGSizeMake(kScaleWidth(132), kScaleWidth(16));
        _qyParm_contentLabLayout2.size = CGSizeMake(kScaleWidth(132), kScaleWidth(30));
    }else{
        _qyParm_contentLabLayout.size = CGSizeMake(kScaleWidth(120), kScaleWidth(32));
        _qyParm_contentLabLayout2.size = CGSizeMake(kScaleWidth(80), kScaleWidth(30));
    }
    
    _cellHeight = CGRectGetMaxY(self.qyParm_avatarImageViewLayout) + kScaleWidth(isLong?85:110);

    
    if (self.qyParm_isSendBySelf) {
        _qyParm_containerViewLayout.origin = CGPointMake(self.qyParm_avatarImageViewLayout.origin.x -w-kMargin16 , self.qyParm_avatarImageViewLayout.origin.y);
        _qyParm_centerViewLayout.origin = CGPointMake(_qyParm_containerViewLayout.origin.x + kScaleWidth(68), self.qyParm_avatarImageViewLayout.origin.y+kScaleWidth(24));
        _qyParm_contentLabLayout.origin = CGPointMake(_qyParm_containerViewLayout.origin.x + kScaleWidth(20), self.qyParm_avatarImageViewLayout.origin.y+kScaleWidth(63));
        _qyParm_contentLabLayout2.origin = CGPointMake(_qyParm_contentLabLayout.origin.x, self.qyParm_avatarImageViewLayout.origin.y+kScaleWidth(79));
    }else{
        _qyParm_containerViewLayout.origin = CGPointMake(CGRectGetMaxX(self.qyParm_avatarImageViewLayout) +kMargin16, self.qyParm_avatarImageViewLayout.origin.y);
        _qyParm_centerViewLayout.origin = CGPointMake(CGRectGetMaxX(_qyParm_containerViewLayout)+ 16, self.qyParm_avatarImageViewLayout.origin.y);

        _qyParm_contentLabLayout.origin = CGPointMake(_qyParm_containerViewLayout.origin.x + kScaleWidth(23), self.qyParm_avatarImageViewLayout.origin.y+kScaleWidth(19));
        _qyParm_contentLabLayout2.origin = CGPointMake((_qyParm_containerViewLayout.size.width- kScaleWidth(80))/2 + _qyParm_containerViewLayout.origin.x, self.qyParm_avatarImageViewLayout.origin.y+kScaleWidth(50));
    }

    if ([qyParm_chatModel.intimacy_relation.operate_status integerValue]>3 && self.qyParm_isSendBySelf) {
        _qyParm_contentLabLayout.origin.y -= kScaleWidth(40);
    }
    
}


@end
