

#define IMAGE_WIDTH_HEIGHT kScaleWidth(100)
#define IMAGE_MARGIN kScaleWidth(5)

#import <Foundation/Foundation.h>
#import "QYCLA_BubbleGifModel.h"
typedef NS_ENUM(NSInteger, TTZZoneType) {
    
    TTZZoneTypeWord,
    
    TTZZoneTypeImage,
    
    TTZZoneTypeVideo,
    
    TTZZoneTypeVoice
};
NS_ASSUME_NONNULL_BEGIN
@interface HNZoneModel : NSObject

@property (nonatomic, copy) NSString *is_last_month_super_user;
@property (nonatomic, copy) NSString *user_rich_level;

@property (nonatomic, copy) NSString *user_nobility_source;
@property (nonatomic, copy) NSString *user_charm_level;
@property (nonatomic, copy) NSString *short_posts_id;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_birth;
@property (nonatomic, copy) NSString *user_age;
@property (nonatomic, copy) NSString *user_is_superadmin;
@property (nonatomic, copy) NSString *user_gender;
@property (nonatomic, copy) NSString *short_posts_position;
@property (nonatomic, copy) NSString *short_posts_word;
@property (nonatomic, copy) NSString *short_posts_images;
@property (nonatomic, strong) NSArray *imageArray;
@property (nonatomic, copy) NSString *short_posts_video;
@property (nonatomic, copy) NSString *short_posts_type;
@property (nonatomic, assign) TTZZoneType zoneType;
@property (nonatomic, copy) NSString *short_posts_watch_num;
@property (nonatomic, copy) NSString *short_posts_comment_num;
@property (nonatomic, copy) NSString *short_posts_like_num;
@property (nonatomic, copy) NSString *short_posts_collect_num;
@property (nonatomic, copy) NSString *short_posts_gift_num;
@property (nonatomic, assign) BOOL posts_like_id;
@property (nonatomic, copy) NSString *short_posts_status;
@property (nonatomic, copy) NSString *short_posts_is_top;
@property (nonatomic, copy) NSString *create_time;
@property (nonatomic, assign) BOOL isDetail;
@property (nonatomic, assign) BOOL showAllText;
@property (nonatomic, copy) NSString *user_enter_room_id;
@property (nonatomic, copy) NSString *short_posts_media_duration;

@property (nonatomic, copy) NSString *short_posts_recommend_time;

@property (nonatomic, copy) NSString *short_posts_selection_time;

@property (nonatomic, copy) NSString *short_posts_update_time;
@property (nonatomic, assign) BOOL isPlaying;
@property (nonatomic, copy) NSString *short_posts_voice_url;
@property (nonatomic, strong) YZEUserBubbleModel *user_bubble_info;
@property (nonatomic, copy) NSString *user_frame_source;
@property (nonatomic, copy) NSString *user_avatar_frame_svga;

@property (nonatomic, copy) NSString *user_online_flg;

@property (nonatomic, copy) NSString *short_posts_is_selection;

@property (nonatomic, copy) NSString *short_posts_mood_word;
@property (nonatomic, copy) NSString *short_posts_mood_icon;


@property (nonatomic, copy) NSArray *tag;

@end



NS_ASSUME_NONNULL_END
