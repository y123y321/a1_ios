

typedef NS_ENUM(NSInteger, HNPrivateChatUserType) {
    HNPrivateChatUserTypeNull,
    HNPrivateChatUserTypeNormal,
    HNPrivateChatUserTypeOnce,
    HNPrivateChatUserTypeDestroy
};

typedef NS_ENUM(NSInteger, HNPrivateChatType) {
    HNPrivateChatTypeWord,
    HNPrivateChatTypeImage,
    HNPrivateChatTypeGift,
    HNPrivateChatTypeVoice,
    HNPrivateChatTypeVideo,
    HNPrivateChatTypeNotice,
    HNPrivateChatTypeHi,
    HNPrivateChatTypeRoomInvite,
    
    HNPrivateChatTypeEmoticons,
    
    HNPrivateChatTypeOrder,
    
    HNPrivateChatTypeMatch,
    
    HNPrivateChatTypeBeat,
    
    HNPrivateChatTypInvite,
    HNPrivateChatTypCallMsg,
    HNPrivateChatTypeRelation,
    
    HNPrivateChatTypeXdlm,
    HNPrivateChatTypeRedPack

};





typedef NS_ENUM(NSInteger, XZPrivateCallType) {
    XZPrivateCallTypeOff_Line,
    XZPrivateCallTypeWheat,
    XZPrivateCallTypeHang_up,
    XZPrivateCallTypeAuton_Hang_up,
    XZPrivateCallTypeRefuse,
    XZPrivateCallTypeAnswer_Hang_up,
    XZPrivateCallTypeCall_In
};

typedef NS_ENUM(NSInteger, HNPrivateChatNoticeType) {
    HNPrivateChatNoticeSendGift,
    HNPrivateChatNoticeFollow
};

typedef NS_ENUM(NSUInteger, TMsgStatus) {
    Msg_Status_Init,
    Msg_Status_Sending,
    Msg_Status_Sending_2,
    Msg_Status_Succ,
    Msg_Status_Fail,
    Msg_Status_UFail,
};

typedef NS_ENUM(NSUInteger, OrderStatus) {
    OrderStatus_WaitingOrder = 1,
    OrderStatus_WaitingService,
    OrderStatus_Conduct,
    OrderStatus_UserConfirmed,
    OrderStatus_Evaluated,
    OrderStatus_Completed,
    OrderStatus_Cancelled,
    OrderStatus_Rejected,
    OrderStatus_Refund,
    OrderStatus_PlayNoRefund,
    OrderStatus_Complaint,
    OrderStatus_AccountingRejection,
    OrderStatus_StartAdvance,
    OrderStatus_RefundCompleted
};

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class HNPrivateChatUserModel, HNPrivateChatGiftModel, HNPrivateChatFileModel, HNPrivateChatOrderModel,HNPrivateChatRelationModel;
@interface QYCLA_PrivateChatDetailBaseModel : NSObject
@property (nonatomic, strong) HNPrivateChatUserModel *fromUser;
@property (nonatomic, strong) HNPrivateChatUserModel *toUser;
@property (nonatomic, strong) HNPrivateChatGiftModel *gift;
@property (nonatomic, strong) HNPrivateChatFileModel *file;


@property (nonatomic, strong) HNPrivateChatOrderModel *order;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *technician_title;
@property (nonatomic, copy) NSString *technician_content;

@property (nonatomic, copy) NSString *user_content;

@property (nonatomic, copy) NSString *orderOperation;

@property (nonatomic, copy) NSString *time;
@property (nonatomic, copy) NSString *lastTime;
@property (nonatomic, copy) NSString *intimate_value;
@property (nonatomic, copy) NSString *direct;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *sessionType;
@property (nonatomic, copy) NSString *sessionId;
@property (nonatomic, copy) NSString *readType;
@property (nonatomic, copy) NSString *msgType;

@property (nonatomic, copy) NSString *textType;
@property (nonatomic, copy) NSString *user_chat_duration;
@property (nonatomic, assign) HNPrivateChatType chatType;

@property (nonatomic, assign) XZPrivateCallType callType;

@property (nonatomic, copy) NSString *clickType;
@property (nonatomic, assign) HNPrivateChatNoticeType noticeType;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *room_name;

@property (nonatomic, copy) NSString *team_room_id;
@property (nonatomic, assign) BOOL isPlaying;
@property (nonatomic, assign) TMsgStatus timStatus;
@property(nonatomic,assign) uint64_t msgSeq;

@property (nonatomic, copy) NSString *user_chat_forbid_flg;


@property (nonatomic, strong) HNPrivateChatRelationModel *intimacy_relation;
@property (nonatomic, copy) NSString *is_stranger;

@property (nonatomic, copy) NSString *order_type;


@property (nonatomic, copy) NSString *repacket_coin;
@property (nonatomic, copy) NSString *repacket_content;

@end

@interface HNPrivateChatFileModel : NSObject
@property (nonatomic, copy) NSString *videoExtension;
@property (nonatomic, copy) NSString *videoPath;
@property (nonatomic, copy) NSString *videoCoverPath;
@property (nonatomic, copy) NSString *duration;
@property (nonatomic, copy) NSString *fileUrl;
@property (nonatomic, copy) NSString *videoCoverUrl;
@end

@interface HNPrivateChatGiftModel : NSObject
@property (nonatomic, copy) NSString *charmAddNum;
@property (nonatomic, copy) NSString *giftId;
@property (nonatomic, copy) NSString *giftLogo;
@property (nonatomic, copy) NSString *giftName;
@property (nonatomic, copy) NSString *giftNum;
@property (nonatomic, copy) NSString *richAddNum;
@end


@interface HNPrivateChatUserModel : NSObject
@property (nonatomic, strong) YZEUserBubbleModel *user_bubble_info;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *user_avatar_frame_svga;

@end

@interface HNPrivateChatOrderModel : NSObject
@property (copy, nonatomic) NSString *skill_id;


@property (nonatomic, copy) NSString *order_appointment_time;
@property (nonatomic, copy) NSString *order_count;
@property (nonatomic, copy) NSString *order_dot;
@property (nonatomic, copy) NSString *order_id;
@property (nonatomic, copy) NSString *order_single_coin;


@property (nonatomic, copy) NSString *skill_name;
@property (nonatomic, copy) NSString *skill_single_unit;

@property (nonatomic, assign) NSInteger order_count_down_duration;
@property (nonatomic, assign) OrderStatus order_status;
@property (nonatomic, assign) NSInteger action_status;

@property (nonatomic, copy) NSString *order_create_time;
@property (nonatomic, copy) NSString *order_accompany_type;
@property (nonatomic, copy) NSString *order_skill_unit;


@end

@interface HNPrivateChatRelationModel : NSObject

@property (nonatomic, copy) NSString *relation_name;
@property (nonatomic, copy) NSString *relation_gift_url;
@property (nonatomic, copy) NSString *declaration;
@property (nonatomic, copy) NSString *operate_status;
@property (nonatomic, copy) NSString *end_time;
@property (nonatomic, copy) NSString *intimacy_log_id;

@property (nonatomic, copy) NSString *intimacy_log_coin;

@end


NS_ASSUME_NONNULL_END
