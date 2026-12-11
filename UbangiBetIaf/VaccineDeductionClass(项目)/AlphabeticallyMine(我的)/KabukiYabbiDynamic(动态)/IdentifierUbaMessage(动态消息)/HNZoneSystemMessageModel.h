

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class HNZoneMessageExtraModel;
@interface HNZoneSystemMessageModel : NSObject
@property (nonatomic, copy) NSString *message_id; 

@property (nonatomic, copy) NSString *send_user_id; 

@property (nonatomic, copy) NSString *send_user_nickname; 

@property (nonatomic, copy) NSString *send_user_avatar; 

@property (nonatomic, copy) NSString *send_user_level; 

@property (nonatomic, copy) NSString *send_user_gender; 

@property (nonatomic, copy) NSString *send_user_birth; 
@property (nonatomic, copy) NSString *send_charm_level;
@property (nonatomic, copy) NSString *send_rich_level;
@property (nonatomic, copy) NSString *send_user_age;

@property (nonatomic, copy) NSString *user_member_expire_time; 

@property (nonatomic, copy) NSString *user_is_read; 

@property (nonatomic, copy) NSString *send_user_is_member; 

@property (nonatomic, copy) NSString *short_posts_id; 

@property (nonatomic, copy) NSString *message_type; 

@property (nonatomic, copy) NSString *create_time; 

@property (nonatomic, copy) NSString *short_posts_video; 

@property (nonatomic, copy) NSString *update_time; 

@property (nonatomic, copy) NSString *user_id; 

@property (nonatomic, copy) NSString *message_content; 

@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, strong) HNZoneMessageExtraModel *message_target_extra;
@end

@interface HNZoneMessageExtraModel : NSObject

@property (nonatomic, copy) NSString *extra_content; 

@property (nonatomic, copy) NSString *extra_time; 

@property (nonatomic, copy) NSString *user_nickname; 

@property (nonatomic, copy) NSString *user_avatar; 

@property (nonatomic, copy) NSString *comment_id; 

@property (nonatomic, copy) NSString *gift_id; 

@property (nonatomic, copy) NSString *gift_num; 

@property (nonatomic, copy) NSString *gift_name; 

@property (nonatomic, copy) NSString *gift_logo; 
@end

NS_ASSUME_NONNULL_END
