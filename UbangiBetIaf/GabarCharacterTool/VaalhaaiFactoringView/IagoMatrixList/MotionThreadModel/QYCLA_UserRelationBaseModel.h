



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserRelationBaseModel : NSObject
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_number;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_online_flg;
@property (nonatomic, copy) NSString *user_follow_flg;


@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, copy) NSString *user_birth;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *user_role_flg;

@property (nonatomic, copy) NSString *user_title_source;

@property (nonatomic, copy) NSString *is_black;
@property (nonatomic, copy) NSString *is_admin;

@property (nonatomic, assign) YZEUserRoleType roleType;
@end

NS_ASSUME_NONNULL_END
