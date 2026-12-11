
#import "QYCLA_PrivateChatDetailHiLayout.h"

@implementation QYCLA_PrivateChatDetailHiLayout

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    
    if (self.qyParm_isSendBySelf == YES) {
        _qyParm_hiImage = [QYCLA_Image qyFunc_imageNamed:kHMD("private_chat_dialog_hi_self")];

    } else {
        _qyParm_hiImage = [QYCLA_Image qyFunc_imageNamed:kHMD("private_chat_dialog_hi_other")];

    }
    
    CGFloat hiImageW = kScaleWidth(22);
    CGFloat hiImageX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(self.qyParm_avatarImageViewLayout) - hiImageW - kScaleWidth(10) : CGRectGetMaxX(self.qyParm_avatarImageViewLayout) + kScaleWidth(10);
    CGFloat hiImageY = CGRectGetMinY(self.qyParm_avatarImageViewLayout) - kScaleWidth(4);
    CGFloat hiImageH = kScaleWidth(22);
    _qyParm_hiImageLayout = CGRectMake(hiImageX, hiImageY, hiImageW, hiImageH);
    
}

@end
