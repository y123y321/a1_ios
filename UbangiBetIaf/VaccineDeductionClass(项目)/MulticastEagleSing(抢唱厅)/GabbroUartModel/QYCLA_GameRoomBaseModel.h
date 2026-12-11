

#import <Foundation/Foundation.h>
#import "XZEnumHeader.h"

@class XZRoomUserInfoModel;
@class XZMusicQuestionListModel;
@class XZMusicGameInfoModel;
@class YZEVoiceRoomBaseFastChatModel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GameRoomBaseModel : NSObject

@property (nonatomic, copy) NSArray <YZEVoiceRoomBaseFastChatModel *>*fast_chat;





@property (nonatomic, strong) XZRoomUserInfoModel *user_info;

@property (nonatomic, strong) XZRoomUserInfoModel *myInfo;



@property (nonatomic, strong) NSArray <XZRoomUserInfoModel *> *room_user_info;

@property (nonatomic, copy) NSString *team_id;
@property (nonatomic, copy) NSString *room_type;
@property (nonatomic, copy) NSString *room_back;
@property (nonatomic, copy) NSString *bulletin;
@property (nonatomic, assign) BOOL isSelfHomeowner;


@property (nonatomic, copy) NSString *game_id;




@property (nonatomic, strong) NSArray <XZMusicQuestionListModel *> *music_question_list;



@property (nonatomic, strong) XZMusicQuestionListModel *music_game_question;

@property (nonatomic, strong) NSArray <XZRoomUserInfoModel *> *game_user;



@property (nonatomic, strong) XZMusicGameInfoModel *music_game_info;




@property (nonatomic, copy) NSString *room_user_type;



@property (nonatomic, copy) NSString *music_game_room_number;



@property (nonatomic, copy) NSString *grab_countdown;

@property (nonatomic, assign) BOOL isCloseRemoteVoice;




@property (nonatomic, assign) NSInteger mySeatNum;

@end

@interface XZRoomUserInfoModel : NSObject




@property (nonatomic, copy) NSString *user_avatar;



@property (nonatomic, copy) NSString *user_nickname;



@property (nonatomic, copy) NSString *user_avatar_frame_source;



@property (nonatomic, copy) NSString *user_sound_wave;



@property (nonatomic, copy) NSString *music_team_user_in_team_flg;

@property (nonatomic, copy) NSString *user_ready_status;



@property (nonatomic, copy) NSString *user_id;



@property (nonatomic, assign) NSInteger seat_number;



@property (nonatomic, assign) NSInteger energy_value;



@property (nonatomic, assign) NSInteger rank;



@property (nonatomic, copy) NSString *user_gender;



@property (nonatomic, copy) NSString *music_team_user_lock_sound;



@property (nonatomic, copy) NSString *music_game_user_status;



@property (nonatomic, assign) XZSeatType seatType;

@property (nonatomic, copy) NSString *success_rate;
@property (nonatomic, copy) NSString *music_game_user_success_number;
@property (nonatomic, copy) NSString *music_game_user_get_number;
@property (nonatomic, copy) NSString *score;

@property (nonatomic, strong) NSDictionary *share;

@property (nonatomic, assign) BOOL isNext;

@end

@interface XZMusicQuestionListModel : NSObject

@property (nonatomic, copy) NSString *tt_singer_avatar;



@property (nonatomic, copy) NSString *music_question_id;



@property (nonatomic, copy) NSString *music_original_singer;



@property (nonatomic, copy) NSString *music_lead_user_id;
@property (nonatomic, copy) NSString *music_question_lead_singer_user_id;



@property (nonatomic, strong) NSArray <NSString *> *music_question_lyric1;



@property (nonatomic, copy) NSString *music_question_lyric;



@property (nonatomic, copy) NSString *tt_singer;



@property (nonatomic, copy) NSString *music_question_lead_source;



@property (nonatomic, strong) NSArray <NSString *> *music_question_lyric2;



@property (nonatomic, copy) NSString *music_name;



@property (nonatomic, copy) NSString *singer_name;



@property (nonatomic, assign) NSInteger music_Index;

@end

@interface XZMusicGameInfoModel : NSObject




@property (nonatomic, copy) NSString *music_game_grab_sing_user_id;



@property (nonatomic, copy) NSString *music_game_grab_sing_status;



@property (nonatomic, assign) NSInteger countdown;

@end

NS_ASSUME_NONNULL_END
