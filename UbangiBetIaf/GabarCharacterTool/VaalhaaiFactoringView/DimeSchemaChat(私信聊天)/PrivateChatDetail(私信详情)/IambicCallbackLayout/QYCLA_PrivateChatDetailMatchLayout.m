
#import "QYCLA_PrivateChatDetailMatchLayout.h"


@implementation QYCLA_PrivateChatDetailMatchLayout

@synthesize cellHeight = _cellHeight;
- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    _cellHeight = kScaleWidth(80);
}


@end
