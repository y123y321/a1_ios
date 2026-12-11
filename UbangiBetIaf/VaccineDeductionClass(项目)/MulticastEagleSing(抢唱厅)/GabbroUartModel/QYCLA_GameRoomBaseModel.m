

#import "QYCLA_GameRoomBaseModel.h"
#import "QYCLA_VoiceRoomBaseModel.h"

@implementation QYCLA_GameRoomBaseModel

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass
{
     return @{kHMD("fast_chat") : [YZEVoiceRoomBaseFastChatModel class],

              @"user_info" : XZRoomUserInfoModel.class,
              @"room_user_info" : XZRoomUserInfoModel.class,
              @"music_question_list" : XZMusicQuestionListModel.class,
              @"music_game_question" : XZMusicQuestionListModel.class,
              @"game_user" : XZRoomUserInfoModel.class,
              @"music_game_info" : XZMusicGameInfoModel.class
             };
}

- (NSInteger)mySeatNum{
    if (!_mySeatNum) {
        _mySeatNum = -1;
    }
    return _mySeatNum;
}

@end



@implementation XZRoomUserInfoModel

+ (nullable NSDictionary<NSString *, id> *)modelCustomPropertyMapper
{
    return @{
         @"energy_value" : @[@"user_energy_value",@"energy_value"],
         @"music_game_user_status" : @[@"exit_type",@"music_game_user_status"]
     };
}

- (void)setMusic_game_user_status:(NSString *)music_game_user_status {
    _music_game_user_status = music_game_user_status;
    if ([music_game_user_status isEqualToString:kHMD("normal")]) {

        _seatType = XZSeatTypeNormel;
    } else if ([music_game_user_status isEqualToString:kHMD("out")]) {

        _seatType = XZSeatTypeEliminated;
    } else if ([music_game_user_status isEqualToString:kHMD("offline")]) {

        _seatType = XZSeatTypeOut;
    } else if ([music_game_user_status isEqualToString:kHMD("exit")]) {

        _seatType = XZSeatTypeExit;
    } else {
        _seatType = XZSeatTypeNormel;
    }
    
}

- (void)setMusic_team_user_lock_sound:(NSString *)music_team_user_lock_sound {
    _music_team_user_lock_sound = music_team_user_lock_sound;
    if ([music_team_user_lock_sound isEqualToString:@"Y"]) {


        _seatType = XZSeatTypeNotOpenMic;
    } else {
        _seatType = XZSeatTypeNormel;
    }
}

@end

@implementation XZMusicQuestionListModel



@end


@implementation XZMusicGameInfoModel

@end
