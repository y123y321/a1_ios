
#import "QYCLA_XZVoiceRoomMsgGifLayout.h"

@implementation QYCLA_XZVoiceRoomMsgGifLayout

- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageChatModel *)model {
    [super qyFunc_layoutWithModel:model];
  
    
    CGFloat photoImageViewY = CGRectGetMaxY(self.qyParm_levelLayout) + kScaleWidth(5);
    CGFloat photoImageViewW = kScaleWidth(34);
    CGFloat photoImageViewH = kScaleWidth(34);
    CGFloat photoImageViewX = CGRectGetMinX(self.qyParm_avatarLayout);
    _qyParm_photoImageViewLayout = CGRectMake(photoImageViewX, photoImageViewY, photoImageViewW, photoImageViewH);
    
    self.cellHeight = CGRectGetMaxY(_qyParm_photoImageViewLayout)+ kScaleWidth(10);
}


@end
