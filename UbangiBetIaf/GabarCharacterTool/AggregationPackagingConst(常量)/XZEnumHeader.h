
#ifndef XZEnumHeader_h
#define XZEnumHeader_h


typedef NS_ENUM(NSInteger, YZEVoiceRoomFunctionViewButtonType) {
    YZEVoiceRoomFunctionViewChat,
    YZEVoiceRoomFunctionViewFace,
    YZEVoiceRoomFunctionViewPrivateChat,
    YZEVoiceRoomFunctionViewSetMute,
    YZEVoiceRoomFunctionViewCloseRemoteVoice,
    YZEVoiceRoomFunctionViewMore,
    YZEVoiceRoomFunctionViewQueue,
    YZEVoiceRoomFunctionViewOnMic,
    YZEVoiceRoomFunctionViewOffMic,
    YZEVoiceRoomFunctionViewGift,
    YZEVoiceRoomFunctionViewOrder,
    YZEVoiceRoomFunctionViewEffect
};


typedef enum : NSUInteger {
    XZSeatTypeNormel, 
    XZSeatTypeOut, 
    XZSeatTypeSay, 
    XZSeatTypeEliminated, 
    XZSeatTypeSnag, 
    XZSeatTypeNotOpenMic, 
    XZSeatTypeExit 
} XZSeatType;

typedef enum : NSUInteger {
    XZSnappingStateSuc, 
    XZSnappingStateUserSuc, 
    XZSnappingStateNext, 
    XZSnappingStateGoOut, 
    XZSnappingStateUserFail, 
    XZSnappingStateUserAllFail, 
    XZSnappingStateAIIdentify,
    XZSnappingStateWaitPM
} XZSnappingState;


typedef NS_ENUM(NSInteger, XZCallType) {
    XZCallTypeSpeedDating, 
    XZCallTypePersonal 
};




typedef NS_ENUM(NSInteger, XZUserType) {
    XZUserTypeSelf,
    XZUserTypeOther
};

typedef NS_ENUM(NSInteger, XZHangupType) {
    XZHangupTypeAuto, 
    XZHangupTypeSelf,
    XZHangupTypeRefuse,
    XZHangupTypeAnswerHangUp
};

typedef enum : NSUInteger {
    XZPKRoomTypeLeft,
    XZPKRoomTypeRight
} XZPKRoomType;


typedef enum : NSUInteger {
    XZGradeLevelTypeCharm,
    XZGradeLevelTypeRich
} XZGradeLevelType;

#endif 

