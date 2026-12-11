
#import "QYCLA_VoiceRoomSeatBaseView.h"
#import "QYCLA_SingleSeatBaseView.h"
#import "QYCLA_GifFaceTool.h"

@interface QYCLA_VoiceRoomSeatBaseView ()

@end

@implementation QYCLA_VoiceRoomSeatBaseView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        [self qyFunc_addObservse];
    }
    return self;
}

- (instancetype)initWithSeatCount:(NSInteger)count{
    if (self = [super init]) {
        self.seatCount = count;
        [self qyFunc_setUpView];
        [self qyFunc_addObservse];
    }
    return self;
}

- (void)qyFunc_addObservse {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_showRipple:) name:qyParm_MCOSeatRippleNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(PlayMagic:) name:kHMD("PlayMagic") object:nil];

    
}

- (void)qyFunc_setUpView {
    
    
}


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    
}


- (void)qyFunc_showRipple:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *seat_number = [data valueForKey:@"seat_number"];

    NSInteger number = [seat_number integerValue];
    
    if (!self.qyParm_baseModel.isInGame) {
        if (number <= 0) {
            return ;
        }
        number -= 1;
    }

    if (number < self.qyParm_seatArray.count) {
        QYCLA_SingleSeatBaseView *qyParm_seatView = self.qyParm_seatArray[number];
        
        [qyParm_seatView qyFunc_showRippleWithEffUrl:[data valueForKey:kHMD("user_sound_wave_source")]];

    }
}


- (void)PlayMagic:(NSNotification *)noti {
    NSDictionary *data = [noti.object objectForKey:@"data"];

    NSArray *qyParm_user_list = [data objectForKey:@"user_list"];

    NSString *gift_magical_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_magical_source"]];
    
    NSArray *user_listModels = [NSArray yy_modelArrayWithClass:[YZEVoiceRoomBaseRoomSeatModel class] json:qyParm_user_list.yy_modelToJSONString];
    
    if (user_listModels.count > 0) {
        [user_listModels enumerateObjectsUsingBlock:^(YZEVoiceRoomBaseRoomSeatModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            
            NSInteger index = 0;
            
            if (!self.qyParm_baseModel.isInGame) {
                if (obj.room_seat_number.intValue <= 0) {
                    *stop = true;
                    return;
                }
                index = obj.room_seat_number.intValue - 1;
            }
            
            if (index < self.qyParm_seatArray.count) {
                QYCLA_SingleSeatBaseView *qyParm_seatView = self.qyParm_seatArray[index];
                [qyParm_seatView qyFunc_showMagiGiftWithGifSource:gift_magical_source];
            }
        }];
    }
    

}


- (void)qyFunc_updateSeatUserInfoWithSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    
    NSInteger number = [qyParm_seatModel.room_seat_number integerValue];
    
    if (!self.qyParm_baseModel.isInGame) {
        if (number <= 0) {
            return ;
        }
        number -= 1;
    }
    
    if (number < self.qyParm_seatArray.count) {
        QYCLA_SingleSeatBaseView *qyParm_seatView = self.qyParm_seatArray[number];
        [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    }
    
}


- (void)qyFunc_showEmoticonWithSeatNumber:(NSString *)seatNumber emoticon_id:(NSString *)emoticon_id emoticon_name:(NSString *)emoticon_name emoticon_gift:(NSString *)emoticon_gift {
    
    NSInteger number = [seatNumber integerValue];
    
    if (!self.qyParm_baseModel.isInGame) {
        if (number <= 0) {
            return ;
        }
        number -= 1;
    }


    
    if (number < self.qyParm_seatArray.count) {
        QYCLA_SingleSeatBaseView *qyParm_seatView = self.qyParm_seatArray[number];
        [qyParm_seatView qyFunc_showEmoticonWithGifImage:[[QYCLA_GifFaceTool shareInstance] qyFunc_getGifFaceImageWithEmoticon_id:emoticon_id emoticon_name:emoticon_name emoticon_gift:emoticon_gift] :emoticon_gift];
    }
}


- (CGRect)qyFunc_getSeatFrameWithSeatNumber:(NSString *)seatNumber{
    
    
    NSInteger number = [seatNumber integerValue];
    
    if (!self.qyParm_baseModel.isInGame) {
        if (number <= 0) {
            return CGRectZero;
        }
        number -= 1;
    }

    
    if (number < self.qyParm_seatArray.count) {
        QYCLA_SingleSeatBaseView *qyParm_seatView = self.qyParm_seatArray[number];
        return [qyParm_seatView convertRect:qyParm_seatView.qyParm_seatImageView.frame toView:self.superview.superview];
    }
    
    return CGRectZero;
}

- (UIView *)qyFunc_getSeatViewWithSeatNumber:(NSString *)seatNumber{
    NSInteger number = [seatNumber integerValue];
    
    if (!self.qyParm_baseModel.isInGame) {
        if (number <= 0) {
            return nil;
        }
        number -= 1;
    }

    if (number < self.qyParm_seatArray.count) {
        QYCLA_SingleSeatBaseView *qyParm_seatView = self.qyParm_seatArray[number];
        return qyParm_seatView.qyParm_nicknameLabel;
    }
    return nil;
}

- (UIView *)qyFunc_getSeatAvatarWithSeatNumber:(NSString *)seatNumber {
    
    NSInteger number = [seatNumber integerValue];
    
    if (!self.qyParm_baseModel.isInGame) {
        if (number <= 0) {
            return nil;
        }
        number -= 1;
    }
    
    if (number < self.qyParm_seatArray.count) {
        QYCLA_SingleSeatBaseView *qyParm_seatView = self.qyParm_seatArray[number];
        return qyParm_seatView;
    }
    return nil;
    
}




- (void)qyFunc_muteStatus:(BOOL)isMuted {
    for (QYCLA_SingleSeatBaseView *qyParm_seatView in self.qyParm_seatArray) {
        YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = qyParm_seatView.qyParm_seatModel;
        if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            qyParm_seatModel.isMuteBySelf = isMuted;
            [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
        }
    }
}


- (void)touchCardDelegate:(NSString *)userid {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = userid;
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToViewCardWithParameters:)]) {
        [self.delegate qyFunc_seatViewDidTouchToViewCardWithParameters:parameters];
    }

}


- (NSMutableArray *)qyParm_seatArray {
    if (!_qyParm_seatArray) {
        _qyParm_seatArray = [NSMutableArray array];
    }
    return _qyParm_seatArray;
}


- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
