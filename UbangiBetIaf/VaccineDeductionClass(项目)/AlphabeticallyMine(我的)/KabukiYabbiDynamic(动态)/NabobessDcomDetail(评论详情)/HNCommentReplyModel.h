

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface HNCommentReplyModel : NSObject
@property (nonatomic, copy) NSString *user_avatar;

@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *reply_content;
@property (nonatomic, copy) NSString *reply_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *at_user_id;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *create_time;
@property (nonatomic, copy) NSString *at_user_nickname;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *user_member_expire_time;
@property (nonatomic, copy) NSString *user_birth;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_age;
@end

NS_ASSUME_NONNULL_END
