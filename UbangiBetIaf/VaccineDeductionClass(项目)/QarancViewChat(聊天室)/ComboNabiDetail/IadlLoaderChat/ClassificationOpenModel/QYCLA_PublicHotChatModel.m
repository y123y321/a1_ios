



#import "QYCLA_PublicHotChatModel.h"

@implementation QYCLA_PublicHotChatModel

- (void)setMsgType:(NSString *)msgType {
    _msgType = msgType;
    
    if ([msgType isEqualToString:kHMD("public_chat_gift")]) {

        _messageType = YZEPublicHotChatMessageGift;
    } else if ([msgType isEqualToString:kHMD("public_chat_red_envelope")]){

        _messageType = YZEPublicHotChatMessageRedBag;
    } else {
        _messageType = YZEPublicHotChatMessageWord;
    }
    
}

@end

@implementation YZEPublicHotChatUserModel


@end

@implementation YZEPublicHotChatGiftModel

@end
