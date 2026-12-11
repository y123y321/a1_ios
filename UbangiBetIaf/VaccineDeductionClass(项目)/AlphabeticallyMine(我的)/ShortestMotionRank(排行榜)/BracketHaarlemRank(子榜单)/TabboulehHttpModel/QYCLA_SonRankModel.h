



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SonRankModel : NSObject
@property (nonatomic, copy) NSString *room_id;

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar_frame;
@property (nonatomic, copy) NSString *user_avatar_frame_svga;

@property (nonatomic, copy) NSString *rank_score;
@property (nonatomic, assign) NSInteger rankIndex;
@property (nonatomic, assign) NSInteger last_rank_score;
@property (nonatomic, copy) NSString *user_rank_show_flg;



@property (nonatomic, copy) NSString *user_nobility_level;
@property (nonatomic, copy) NSString *user_rich_level;
@property (nonatomic, copy) NSString *user_charm_level;

@property (nonatomic, copy) NSString *user_number;
@property (nonatomic, copy) NSString *user_nobility_source;

@property (nonatomic, copy) NSString *total_success_number;
@property (nonatomic, copy) NSString *total_get_number;
@property (nonatomic, copy) NSString *music_game_user_user_id;
@property (nonatomic, copy) NSString *user_rank_show;


@end

NS_ASSUME_NONNULL_END
