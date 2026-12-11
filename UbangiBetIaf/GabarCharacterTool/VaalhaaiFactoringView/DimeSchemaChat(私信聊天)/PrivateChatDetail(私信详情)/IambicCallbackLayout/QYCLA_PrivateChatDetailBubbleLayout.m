
#import "QYCLA_PrivateChatDetailBubbleLayout.h"

@implementation QYCLA_PrivateChatDetailBubbleLayout



- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    
    ///  无用
    if (self.qyParm_isSendBySelf == YES) {
    
        _qyParm_bubbleImage = [UIImage imageWithColor:kThemeAlphaColor(0.5)];
    } else {
        _qyParm_bubbleImage = [UIImage imageWithColor:kBackgroundColor];
  
    }
}
@end
