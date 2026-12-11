
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class TIMMessage, QYCLA_PrivateChatDetailBaseModel;
@interface QYCLA_PrivateChatDetailManager : NSObject

+ (void)qyFunc_revokeWithUser_id:(NSString *)user_id msgSeq:(int64_t)msgSeq;

+ (QYCLA_PrivateChatDetailBaseModel *)qyFunc_transTIMMessageIntoModelWithMessage:(TIMMessage *)msg;

+ (TIMMessage *)qyFunc_getMessageWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel;

+ (TIMMessage *)qyFunc_getMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser;

+ (QYCLA_PrivateChatDetailBaseModel *)qyFunc_getChatModelWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser;

+ (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser prepareHandler:(void(^)(QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))prepareHandler qySucHandler:(void (^)( QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))qySucHandler failHandler:(void(^)(int code, NSString *msg, QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))failHandler;

+ (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser prepareHandler:(void(^)(QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))prepareHandler qySucHandler:(void (^)( QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))qySucHandler failHandler:(void(^)(int code, NSString *msg, QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))failHandler localShow:(BOOL)localShow;


+ (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters qyParm_toUser:(NSMutableDictionary *)qyParm_toUser prepareHandler:(void(^)(QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))prepareHandler qySucHandler:(void (^)( QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))qySucHandler failHandler:(void(^)(int code, NSString *msg, QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel))failHandler isMsr:(NSString *)msrStr;

@end

NS_ASSUME_NONNULL_END
