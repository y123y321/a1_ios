
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceCardModel : NSObject
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_profession;
@property (nonatomic, copy) NSString *user_constellation;
@property (nonatomic, copy) NSString *user_online_flg;
@property (nonatomic, copy) NSString *user_enter_room_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *short_posts_id;
@property (nonatomic, copy) NSString *user_birth;
@property (nonatomic, copy) NSString *user_age;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *user_city;
@property (nonatomic, copy) NSString *short_posts_word;
@property (nonatomic, copy) NSString *short_posts_media_duration;
@property (nonatomic, copy) NSString *short_posts_voice_url;
@property (nonatomic, strong) YZEUserBubbleModel *user_bubble_info;
@property (nonatomic, copy) NSString *user_frame_source;
@end

NS_ASSUME_NONNULL_END
