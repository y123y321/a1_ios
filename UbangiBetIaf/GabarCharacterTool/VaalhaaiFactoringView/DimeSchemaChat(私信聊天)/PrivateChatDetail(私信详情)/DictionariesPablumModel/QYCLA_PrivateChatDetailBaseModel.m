

#import "QYCLA_PrivateChatDetailBaseModel.h"

@implementation HNPrivateChatUserModel



@end

@implementation HNPrivateChatRelationModel

@end

@implementation HNPrivateChatGiftModel

@end

@implementation HNPrivateChatFileModel



@end

@implementation HNPrivateChatOrderModel

- (void)setOrder_dot:(NSString *)order_dot{
    _order_dot = [order_dot qyFunc_getPriceTwoFloat];
}

@end

@implementation QYCLA_PrivateChatDetailBaseModel

- (void)setMsgType:(NSString *)msgType {
    _msgType = msgType;
    if ([msgType isEqualToString:kHMD("image")]) {

        _chatType = HNPrivateChatTypeImage;
    } else if ([msgType isEqualToString:kHMD("voice")]) {


        _chatType = HNPrivateChatTypeVoice;
    } else if ([msgType isEqualToString:kHMD("gift")]) {

        _chatType = HNPrivateChatTypeGift;
    } else if ([msgType isEqualToString:@"video"]) {

        _chatType = HNPrivateChatTypeVideo;
    } else if ([msgType isEqualToString:kHMD("notice")]) {

        _chatType = HNPrivateChatTypeNotice;
    } else if ([msgType isEqualToString:kHMD("say_hi")]) {

        _chatType = HNPrivateChatTypeHi;
    } else if ([msgType isEqualToString:kHMD("room_invite")]) {

        _chatType = HNPrivateChatTypeRoomInvite;
    } else if ([msgType isEqualToString:@"order"]) {


        _chatType = HNPrivateChatTypeOrder;
    }else if ([msgType isEqualToString:kHMD("beat")]){

        _chatType = HNPrivateChatTypeBeat;
    }else if ([msgType isEqualToString:kHMD("team_room_invite")]){

        _chatType = HNPrivateChatTypInvite;
    } else if ([msgType isEqualToString:kHMD("expression")]) {


        _chatType = HNPrivateChatTypeEmoticons;
    } else if ([msgType isEqualToString:kHMD("voice_call")]) {

        _chatType = HNPrivateChatTypCallMsg;
    } else if ([msgType isEqualToString:kHMD("quick_match")]) {


        _chatType = HNPrivateChatTypeMatch;
    } else if ([msgType isEqualToString:kHMD("intimacy_relation")] || [msgType isEqualToString:kHMD("split_intimacy_relation")]){

        _chatType = HNPrivateChatTypeRelation;
    } else if ([msgType isEqualToString:@"heartbeat_voice_call"]){
        
        _chatType = HNPrivateChatTypeXdlm;
    }else if ([msgType isEqualToString:@"redpacket"]){
        
        _chatType = HNPrivateChatTypeRedPack;
    }else {
        _chatType = HNPrivateChatTypeWord;
    }
    
}

 



- (void)setTextType:(NSString *)textType {
    _textType = textType;
    
    if ([textType isEqualToString:kHMD("voice_chat_off_line")]) {

        _callType = XZPrivateCallTypeOff_Line;
    } else if ([textType isEqualToString:kHMD("voice_chat_wheat")]) {

        _callType = XZPrivateCallTypeWheat;
    } else if ([textType isEqualToString:kHMD("voice_chat_hang_up")]) {

        _callType = XZPrivateCallTypeHang_up;
    } else if ([textType isEqualToString:kHMD("voice_chat_automatic_hang_up")]) {

        _callType = XZPrivateCallTypeAuton_Hang_up;
    } else if ([textType isEqualToString:kHMD("voice_chat_refuse")]) {

        _callType = XZPrivateCallTypeRefuse;
    } else if ([textType isEqualToString:kHMD("voice_chat_answer_hang_up")]) {

        _callType = XZPrivateCallTypeAnswer_Hang_up;
    } else if ([textType isEqualToString:kHMD("voice_chat_call_in")]) {

        _callType = XZPrivateCallTypeCall_In;
    }
    
}

- (void)setClickType:(NSString *)clickType {
    _clickType = clickType;
    
    if ([clickType isEqualToString:kHMD("follow")]) {

        _noticeType = HNPrivateChatNoticeFollow;
    } else if ([clickType isEqualToString:@"send_gift"]) {

        _noticeType = HNPrivateChatNoticeSendGift;
    }else{
        _noticeType = -11;
    }
}

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"order":[HNPrivateChatOrderModel class]};


}

@end





