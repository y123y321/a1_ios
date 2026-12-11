



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PrivateChatListBaseModel : NSObject

@property (nonatomic, copy) NSString *is_last_month_super_user;

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, copy) NSString *unread;
@property (nonatomic, copy) NSString *update_time;
@property (nonatomic, copy) NSString *user_show_new;
@property (nonatomic, copy) NSString *user_agent_category;

@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *user_avatar_frame_svga;

@property (nonatomic, strong) YZEUserBubbleModel *user_bubble_info;

@property(nonatomic, assign) BOOL last_forbid;

@property (nonatomic, copy) NSString *user_chat_dialog_top_time;

@property (nonatomic, copy) NSString *user_group_flg;



@end

NS_ASSUME_NONNULL_END
