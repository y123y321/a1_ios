

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface HNZoneLikedModel : NSObject

@property (nonatomic, copy) NSString *like_id;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_is_member;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *create_time;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_member_expire_time;

@property (nonatomic, copy) NSString *user_nobility_source;
@end

NS_ASSUME_NONNULL_END
