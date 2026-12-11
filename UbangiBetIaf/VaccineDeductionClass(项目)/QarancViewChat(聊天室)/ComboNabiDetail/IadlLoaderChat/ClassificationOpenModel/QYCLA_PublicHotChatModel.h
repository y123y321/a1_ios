



typedef NS_ENUM(NSInteger, YZEPublicHotChatMessageType) {
    
    YZEPublicHotChatMessageWord,
    
    YZEPublicHotChatMessageGift,
    
    YZEPublicHotChatMessageRedBag
};

#import <Foundation/Foundation.h>
#import "QYCLA_BubbleGifModel.h"
NS_ASSUME_NONNULL_BEGIN
@class YZEPublicHotChatUserModel, YZEPublicHotChatGiftModel;
@interface QYCLA_PublicHotChatModel : NSObject
@property (nonatomic, strong) YZEPublicHotChatUserModel *fromUser;
@property (nonatomic, strong) YZEPublicHotChatUserModel *toUser;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, copy) NSString *readType;
@property (nonatomic, copy) NSString *msgType;
@property (nonatomic, assign) YZEPublicHotChatMessageType messageType;
@property (nonatomic, copy) NSString *original_content;
@property (nonatomic, strong) YZEPublicHotChatGiftModel *gift;
@property (nonatomic, copy) NSString *show_flg;

@property (nonatomic, copy) NSString *intervalSecond;

@property (nonatomic, copy) NSString *room_name;
@property (nonatomic, copy) NSString *room_id;


@end

@interface YZEPublicHotChatUserModel : NSObject
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *user_show_new;
@property (nonatomic, copy) NSString *user_agent_category;

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *user_bubble;

@property (nonatomic, copy) NSString *user_number;

@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, strong) YZEUserBubbleModel *user_bubble_info;

@property (nonatomic, copy) NSString *user_title_source;
@end

@interface YZEPublicHotChatGiftModel : NSObject
@property (nonatomic, copy) NSString *giftLogo;
@property (nonatomic, copy) NSString *giftName;
@property (nonatomic, copy) NSString *giftNum;
@property (nonatomic, copy) NSString *giftId;
@property (nonatomic, copy) NSString *charmAddNum;
@property (nonatomic, copy) NSString *richAddNum;
@property (nonatomic, copy) NSString *send_user_id;
@property (nonatomic, copy) NSString *send_user_nickname;
@property (nonatomic, copy) NSString *send_user_avatar;
@property (nonatomic, copy) NSString *get_user_id;
@property (nonatomic, copy) NSString *get_user_nickname;
@property (nonatomic, copy) NSString *get_user_avatar;
@end

NS_ASSUME_NONNULL_END
