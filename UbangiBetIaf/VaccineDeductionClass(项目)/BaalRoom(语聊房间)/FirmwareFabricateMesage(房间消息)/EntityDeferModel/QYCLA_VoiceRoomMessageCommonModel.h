



typedef NS_ENUM(NSInteger, YZEVoiceRoomMessageType) {
    
    YZEVoiceRoomMessageNormal,
    YZEVoiceRoomMessageSort,
    YZEVoiceRoomMessageSystemNotice,
    YZEVoiceRoomMessageNowLiveNotice,
    YZEVoiceRoomMessageAllNotice,
    YZEVoiceRoomMessageEnter,
    YZEVoiceRoomMessageRedBag,
    YZEVoiceRoomMessageOpenTreasure,
    YZEVoiceRoomMessageCollection,
    YZEVoiceRoomMessageGift,
    YZEVoiceRoomMessageSuperGift,
    YZEVoiceRoomMessageWelcome,
    YZEVoiceRoomMessageChat,
    YZEVoiceRoomMessageBuyGuard,
    YZEVoiceRoomMessageSystemJwNotice,
    YZEVoiceRoomMessageFreePop,
    YZEVoiceRoomMessagePKInvite,
    YZEVoiceRoomMessageGameInfoMessage

};

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomMessageCommonModel : NSObject
@property (nonatomic, copy) NSString *color_word;
@property (nonatomic, copy) NSString *word_color;

@property (nonatomic, assign) YZEVoiceRoomMessageType messageType;
@property (nonatomic, copy) NSString *user_show_new;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *invite_user_id;
@property (nonatomic, copy) NSString *invite_user_nickname;

@property (nonatomic, copy) NSString *is_all_notice;

@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *invite_user_gender;


@property (nonatomic, copy) NSString *treasure_icon;
@property (nonatomic, copy) NSString *treasure_name;
@property (nonatomic, copy) NSString *treasure_number;
@property (nonatomic, copy) NSString *gift_number;
@property (nonatomic, copy) NSString *gift_name;


@property (nonatomic, copy) NSString *enter_room_day_number;

@property (nonatomic, copy) NSString *join_fansteam;
@property (nonatomic, copy) NSString *chat_type;
@property (nonatomic, copy) NSString *user_agent_category;

@property(nonatomic, copy) NSAttributedString *content_attr;
@end

NS_ASSUME_NONNULL_END
