

#import "QYCLA_VoiceRoomBaseModel.h"

@implementation QYCLA_VoiceRoomBaseModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("fast_chat") : [YZEVoiceRoomBaseFastChatModel class],

             @"room_seat" : [YZEVoiceRoomBaseRoomSeatModel class],
             @"count_down_list" : [YZEVoiceRoomBaseCountDownListModel class],
             @"red_envelope" : [YZEVoiceRoomBaseRedEnvelopeModel class],
             @"room_hot_info" : [XZRoomHotInfoModel class],
             @"welcome_user" : [QYCLA_VoiceRoomBaseUserModel class],
             @"seat_config" : [YZELiveRoomSeatConfigModel class],
             @"naming_user":[YZERoomNamingModel class],
//             @"like_cp":[YZEVoiceRoomCPModel class],
             @"room_topic":[YZERoomTopicModel class],
             @"room_play_game":[YZEVoiceRoomGameModel class],
    };
}

+ (NSDictionary *)modelCustomPropertyMapper {
    return @{kHMD("wait_location") : kHMD("new_wait_location"),

             @"order_room_seat_wait_count" : @"new_room_seat_wait_count"
    };
}

- (void)setUser_role_flg:(NSString *)user_role_flg {
    _user_role_flg = user_role_flg;
    if ([user_role_flg isEqualToString:kHMD("super_admin")]) {

        _roleType = YZEUserRoleSuperAdmin;
    } else if ([user_role_flg isEqualToString:kHMD("owner")]) {

        _roleType = YZEUserRoleOwner;
    } else if ([user_role_flg isEqualToString:kHMD("admin")]) {

        _roleType = YZEUserRoleAdmin;
    } else {
        _roleType = YZEUserRoleNormal;
    }
}

- (void)setBattle_result:(NSString *)battle_result {
    _battle_result = battle_result;
    
    if ([battle_result isEqualToString:kHMD("draw")]) {

        _battleResult = YZEVoiceRoomBattleWinDraw;
    } else if ([battle_result isEqualToString:kHMD("red")]) {

        _battleResult = YZEVoiceRoomBattleWinRed;
    } else if ([battle_result isEqualToString:kHMD("blue")]) {

        _battleResult = YZEVoiceRoomBattleWinBlue;
    } else {
        _battleResult = YZEVoiceRoomBattleWinNone;
    }
    
}

- (void)setCollect_flg:(NSString *)collect_flg {
    _collect_flg = collect_flg;
    if ([collect_flg isEqualToString:@"Y"]) {


        _is_collect = YES;
    } else {
        _is_collect = NO;
    }
}

- (void)setRoom_id:(NSString *)room_id{
    _room_id = room_id;
    _is_MyLive = [room_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_own_live_room_id];
}

- (void)setRoom_seat:(NSArray<YZEVoiceRoomBaseRoomSeatModel *> *)room_seat{
    _room_seat = room_seat;
}

- (NSInteger)effectiveSeat{
    NSInteger i = 0;
    for (YZEVoiceRoomBaseRoomSeatModel *mode in self.room_seat) {
        if (![mode.room_seat_number isEqualToString:@"0"]) {


            if (![mode.user_id isEqualToString:@"0"]) {


                i ++;
            }
        }
    }
    _effectiveSeat = i;
    return _effectiveSeat;
}

- (void)setRoom_play_game:(YZEVoiceRoomGameModel *)room_play_game{
    _room_play_game = room_play_game;
    if (room_play_game.game_id.isNotBlank) {
        _isInGame = true;
    }else{
        _isInGame = false;
    }
}

@end

@implementation YZELiveRoomSeatConfigModel
@end

@implementation YZEVoiceRoomBaseRedEnvelopeDetailModel
@end
@implementation YZEVoiceRoomBaseRedEnvelopeModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"data" : [YZEVoiceRoomBaseRedEnvelopeDetailModel class]};


}
@end


@implementation YZEVoiceRoomBaseFastChatModel
@end

@implementation YZEVoiceRoomBaseRoomSeatModel

- (void)setRoom_seat_heart_value:(NSString *)room_seat_heart_value{
    _room_seat_heart_value = room_seat_heart_value;
}

- (void)setRoom_seat_count_down_duration:(NSInteger)room_seat_count_down_duration {
    _room_seat_count_down_duration = room_seat_count_down_duration;
    
    _needCountDown = room_seat_count_down_duration > 0;
   
}


- (void)setUser_gender:(NSString *)user_gender {
    _user_gender = user_gender;
    
    if ([user_gender isEqualToString:kHMD("unset")]) {


        _gender_type = YZEUserGenderUnset;
    } else if ([user_gender isEqualToString:kMale]) {


        _gender_type = YZEUserGenderMale;
    } else if ([user_gender isEqualToString:kFemale]) {


        _gender_type = YZEUserGenderFemale;
    } else {
        _gender_type = YZEUserGenderUnset;
    }
    
}

+ (nullable NSDictionary<NSString *, id> *)modelCustomPropertyMapper
{
     return @{
              @"room_seat_number" : @[@"seat_number",@"room_seat_number"],
             };
}




@end

@implementation YZEVoiceRoomBaseCountDownListModel



@end

@implementation YZEVoiceRoomBaseTeamBattleModel


@end



@implementation YZEVoiceRoomBaseGameStatus


@end



@implementation YZEVoiceRoomBaseDatingHatModel


@end

@implementation YZEVoiceRoomBaseUserMountModel



@end

@implementation YZERoomOrderDemandModel

+ (NSDictionary *)modelCustomPropertyMapper {
    return @{kHMD("orderId") : @"id"};


}


@end


@implementation XZRoomHotInfoModel



@end

@implementation YZELiveDetailModel



@end

@implementation YZELiveRecommendModel


@end
@implementation YZERoomNamingModel
@end
//@implementation YZEVoiceRoomCPModel
//@end

@implementation YZERoomTopicModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("user") : [YZERoomNamingModel class]  ,

             @"fuser" : [YZERoomNamingModel class],
             @"topic":[YZERoomTopicDetailModel class],
             @"single_topic":[YZERoomTopicDetailModel class]
    };
}
@end
@implementation YZERoomTopicDetailModel
@end





@implementation YZEVoiceRoomCardCellModel

+ (instancetype)qyFunc_modelWithImageNamed:(NSString *)imageNamed title:(NSString *)title qyParm_selectHandler:(void (^)(void))qyParm_selectHandler {
    
    YZEVoiceRoomCardCellModel *model = [[YZEVoiceRoomCardCellModel alloc] init];
    model.imageNamed = imageNamed;
    model.title = title;
    model.qyParm_selectHandler = qyParm_selectHandler;
    
    return model;
}

@end
@implementation YZEVoiceRoomCardTechnicianModel

@end

@implementation YZEVoiceRoomCardModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("user_technician"):[YZEVoiceRoomCardTechnicianModel class]};


}

- (void)setUser_role_flg:(NSString *)user_role_flg {
    _user_role_flg = user_role_flg;
    if ([user_role_flg isEqualToString:kHMD("super_admin")]) {


        _roleType = YZEUserRoleSuperAdmin;
    } else if ([user_role_flg isEqualToString:kHMD("owner")]) {


        _roleType = YZEUserRoleOwner;
    } else if ([user_role_flg isEqualToString:kHMD("admin")]) {


        _roleType = YZEUserRoleAdmin;
    } else {
        _roleType = YZEUserRoleNormal;
    }
}

@end


@implementation YZEVoiceRoomGameModel
@end


@implementation RoomPattedInfo

+ (NSDictionary<NSString *,id> *)modelContainerPropertyGenericClass{
    return @{@"intimacy_info" : [IntimacyInfoModel class]};
}
@end

@implementation IntimacyInfoModel
@end
@implementation YZEBidingSetModel
@end

