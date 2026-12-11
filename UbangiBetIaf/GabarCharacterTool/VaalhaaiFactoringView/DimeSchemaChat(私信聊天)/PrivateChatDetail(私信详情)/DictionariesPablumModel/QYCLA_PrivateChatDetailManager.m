
#import "QYCLA_PrivateChatDetailManager.h"
#import <ImSDK/ImSDK.h>
#import "QYCLA_PrivateChatDetailBaseModel.h"
#import "QYCLA_YZEUIKit.h"
#import "NSString+XZTim.h"
@implementation QYCLA_PrivateChatDetailManager

+ (void)qyFunc_revokeWithUser_id:(NSString *)user_id msgSeq:(int64_t)msgSeq{
    
    TIMConversation *qyParm_conversation = [[TIMManager sharedInstance] getConversation:TIM_C2C receiver:user_id];
    
    [qyParm_conversation getLocalMessage:100000 last:nil succ:^(NSArray *msgs) {
        
        for (TIMMessage *msg in msgs) {
            
            if (msg.locator.seq == msgSeq) {
                
                [qyParm_conversation revokeMessage:msg succ:^{
                    
                    kLog(@"--撤销成功");
                
                
                    
                } fail:^(int code, NSString *msg) {
                    kLog(@"--撤销失败--%@", msg);
                }];
                
                return ;
                
            }
            
        }
        
    } fail:^(int code, NSString *msg) {
        
    }];
    
    
    
}

+ (QYCLA_PrivateChatDetailBaseModel *)qyFunc_transTIMMessageIntoModelWithMessage:(TIMMessage *)msg {
    
    kLog(@"---msg.locator.seq%llu---", msg.locator.seq);
    

   
    
    if(msg.status == TIM_MSG_STATUS_HAS_DELETED){
        return nil;
    }
    
    if(msg.status == TIM_MSG_STATUS_LOCAL_REVOKED){
        return nil;
    }
    
    for (int i = 0; i < msg.elemCount; ++i) {
        TIMElem *elem = [msg getElem:i];
        
        int32_t code = [msg customInt];
        
  
        if ([elem isKindOfClass:[TIMSNSSystemElem class]] || [elem isKindOfClass:[TIMProfileSystemElem class]]) {
            continue;
        }
        NSDictionary *dataDic;
        if([elem isKindOfClass:[TIMTextElem class]]){
            TIMTextElem *text = (TIMTextElem *)elem;
            
            NSString *msgText = text.text;
            
            NSDictionary * msgDict = [QYCLA_YZEGlobalTool qyFunc_convertJsonStringIntoObjectWithJsonString:msgText];
            kLog(@"----string=%@----TIM接收消息：%@", msgText, msgDict);
            
            if (msgDict) {
                dataDic = msgDict;
            }
            
            
        }else if ([elem isKindOfClass:[TIMCustomElem class]]) {
            TIMCustomElem *custom = (TIMCustomElem *)elem;
            NSData *data = custom.data;
            NSString *msgText = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            
            NSDictionary * msgDict = [QYCLA_YZEGlobalTool qyFunc_convertJsonStringIntoObjectWithJsonString:msgText];
            kLog(@"----string=%@----TIM接收消息：%@", msgText, msgDict);
            
            if (msgDict) {
                dataDic = msgDict;;
            }
        } else {
            
        }
        QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailBaseModel qyFunc_modelWithJson:[dataDic valueForKey:@"data"]];


        
        qyParm_chatModel.msgSeq = msg.locator.seq;
        
        if(qyParm_chatModel){
            
            switch (msg.status) {
                case TIM_MSG_STATUS_SEND_SUCC:
                    qyParm_chatModel.timStatus = Msg_Status_Succ;
                    break;
                case TIM_MSG_STATUS_SEND_FAIL:
                    qyParm_chatModel.timStatus = Msg_Status_Fail;
                    break;
                case TIM_MSG_STATUS_SENDING:
                    qyParm_chatModel.timStatus = Msg_Status_Sending_2;
                    break;
                default:
                    break;
            }
            
            if (code == 120007) {
                qyParm_chatModel.timStatus = Msg_Status_Succ;
            }
            
            if (code == 190001) {
                qyParm_chatModel.orderOperation = @"1";




            }else if (code == 190002) {
                qyParm_chatModel.orderOperation = @"2";




            }else if (code == 190009) {
                qyParm_chatModel.orderOperation = @"9";




            }else if (code == 190010) {
                qyParm_chatModel.orderOperation = @"10";




            }
            return qyParm_chatModel;
            
        } else {
            return nil;
        }
    }
    return nil;
}

+ (TIMMessage *)qyFunc_getMessageWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    
    NSDictionary *data = [qyParm_chatModel yy_modelToJSONObject];
    
    NSString *dataString = [QYCLA_YZEGlobalTool qyFunc_convertObjectIntoStringWithObject:data];
    
    NSData *send = [dataString dataUsingEncoding:NSUTF8StringEncoding];
    
    
    TIMCustomElem *customElem = [[TIMCustomElem alloc] init];
    customElem.data = send;
    
    TIMMessage *message = [[TIMMessage alloc] init];
    [message addElem:customElem];
    
    return message;
}

+ (TIMMessage *)qyFunc_getMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser {
    return [self qyFunc_getMessageWithParameters:parameters qyParm_toUser:qyParm_toUser qyParm_isMsr:@""];

}

+ (TIMMessage *)qyFunc_getMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser qyParm_isMsr:(NSString *)str{

    
    NSMutableDictionary *qyParm_fromUser = [NSMutableDictionary dictionary];
    qyParm_fromUser[@"user_avatar"] = [QYCLA_UserDefaults qyFunc_getUserModel].user_avatar;
    qyParm_fromUser[@"user_id"] = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    qyParm_fromUser[@"user_nickname"] = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;

    parameters[@"fromUser"] = qyParm_fromUser;
    
    if (str.isNotBlank) {
        parameters[@"is_stranger"] = str;
    }

    parameters[kHMD("toUser")] = qyParm_toUser;

    parameters[@"time"] = @([[NSString qyFunc_getCurrentTimeStamp] integerValue]);
    parameters[kHMD("readType")] = kHMD("normal");
    
    NSMutableDictionary *data = [NSMutableDictionary dictionary];
    data[@"data"] = parameters;
    data[@"type"] = @"privateMsg";

    
    NSString *dataString = [QYCLA_YZEGlobalTool qyFunc_convertObjectIntoStringWithObject:data];
    NSData *send = [dataString dataUsingEncoding:NSUTF8StringEncoding];
    
    
    TIMCustomElem *customElem = [[TIMCustomElem alloc] init];
    customElem.data = send;
    
    TIMMessage *message = [[TIMMessage alloc] init];
    [message addElem:customElem];
    
    return message;
}

+ (QYCLA_PrivateChatDetailBaseModel *)qyFunc_getChatModelWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser {

    TIMMessage *message = [self qyFunc_getMessageWithParameters:parameters qyParm_toUser:qyParm_toUser];
    
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailManager qyFunc_transTIMMessageIntoModelWithMessage:message];
    
    return qyParm_chatModel;
    
}

+ (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser prepareHandler:(void(^)(QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))prepareHandler qySucHandler:(void (^)( QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))qySucHandler failHandler:(void(^)(int code, NSString *msg, QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))failHandler {
    
    
    [self qyFunc_sendMessageWithParameters:parameters qyParm_toUser:qyParm_toUser prepareHandler:prepareHandler qySucHandler:qySucHandler failHandler:failHandler localShow:NO];
    
}

+ (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser prepareHandler:(void(^)(QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))prepareHandler qySucHandler:(void (^)( QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))qySucHandler failHandler:(void(^)(int code, NSString *msg, QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))failHandler localShow:(BOOL)localShow {
    [self qyFunc_sendMessageWithParameters:parameters qyParm_toUser:qyParm_toUser prepareHandler:prepareHandler qySucHandler:qySucHandler failHandler:failHandler localShow:localShow isMsr:@""];
}

+ (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser prepareHandler:(void(^)(QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))prepareHandler qySucHandler:(void (^)( QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))qySucHandler failHandler:(void(^)(int code, NSString *msg, QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))failHandler isMsr:(NSString *)msrStr {
    [self qyFunc_sendMessageWithParameters:parameters qyParm_toUser:qyParm_toUser prepareHandler:prepareHandler qySucHandler:qySucHandler failHandler:failHandler isMsr:msrStr];
}

+ (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser prepareHandler:(void(^)(QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))prepareHandler qySucHandler:(void (^)( QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))qySucHandler failHandler:(void(^)(int code, NSString *msg, QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))failHandler localShow:(BOOL)localShow isMsr:(NSString *)msrStr {
    
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhonePrivate]) {
        return;
    }
    [parameters setValue:@"Y" forKey:@"check_flg"];

    TIMMessage *message = [self qyFunc_getMessageWithParameters:parameters qyParm_toUser:qyParm_toUser qyParm_isMsr:msrStr];
    

    
    TIMOfflinePushInfo *info = [[TIMOfflinePushInfo alloc] init];
    info.desc = [NSString getDescWithDic:parameters];
    
    NSDictionary *qyParm_fromUser = parameters[@"fromUser"];

    
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:qyParm_fromUser options:0 error:nil];

    NSString *jsonString = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
    
    info.ext = jsonString;
    
    [message setOfflinePushInfo:info];
    
    kLog(@"---locator.seq%llu---", message.locator.seq);
    
    dispatch_async(dispatch_get_main_queue(), ^{
        QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = [QYCLA_PrivateChatDetailManager qyFunc_transTIMMessageIntoModelWithMessage:message];
        if (prepareHandler) {
            prepareHandler(qyParm_chatModel);
        }
        if (localShow == YES) {
            return ;
        }
        kWeakObj(self);
        NSString *user_id = [qyParm_toUser valueForKey:@"user_id"];

        if (user_id.isNotBlank) {
            TIMConversation *qyParm_conversation = [[TIMManager sharedInstance] getConversation:TIM_C2C receiver:[qyParm_toUser valueForKey:@"user_id"]];
            [qyParm_conversation sendMessage:message succ:^{
                
                kLog(@"---message.locator.seq%llu---", message.locator.seq);
                qyParm_chatModel.msgSeq = message.locator.seq;
                kLog(@"---发送成功");
                [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPrivateChatSendBySelfSuccessNotification object:parameters];
                if (qySucHandler) {
                    qySucHandler(qyParm_chatModel);
                }
            } fail:^(int code, NSString *msg) {
                kLog(@"---发送失败--%@",msg);
                if (code == 6014) {
                    [[QYCLA_YZEUIKit sharedInstance] qyParm_loginIm:^{
                    }];
                }
                if (code == 120007) {
                    [message setCustomInt:120007];
                }
                if (failHandler) {
                    failHandler(code, msg, qyParm_chatModel);
                }
            }];
        }
    });
}


@end
