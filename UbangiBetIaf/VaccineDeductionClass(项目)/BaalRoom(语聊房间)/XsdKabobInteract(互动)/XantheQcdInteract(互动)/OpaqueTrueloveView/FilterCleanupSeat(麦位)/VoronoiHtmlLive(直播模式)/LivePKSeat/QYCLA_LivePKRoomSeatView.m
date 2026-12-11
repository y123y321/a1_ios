//
//  QYCLA_LivePKRoomSeatView.m
//  QYPUCT
//
//  Created by wqw on 2022/5/30.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_LivePKRoomSeatView.h"
#import "QYCLA_LivePKSingleSeatView.h"


@interface QYCLA_LivePKRoomSeatView ()<YZESingleSeatBaseViewDelegate>


@property (nonatomic, strong) NSMutableArray *qyParm_seatArray2;

@end


@implementation QYCLA_LivePKRoomSeatView

- (NSMutableArray *)qyParm_seatArray2 {
    if (!_qyParm_seatArray2) {
        _qyParm_seatArray2 = [NSMutableArray array];
    }
    return _qyParm_seatArray2;
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_showRipple2:) name:qyParm_MCOSeatRippleNotification object:nil];

    
    CGFloat seatViewX = kScaleWidth(13);
    CGFloat seatViewW = kScaleWidth(38);
    CGFloat seatViewH = kScaleWidth(50);
    CGFloat seatViewY = 0;

    for (NSInteger i = 0; i < 4; i++) {
        QYCLA_LivePKSingleSeatView *qyParm_seatView = [[QYCLA_LivePKSingleSeatView alloc] init];
        qyParm_seatView.tag = i + 1;
        qyParm_seatView.delegate = self;
        [self addSubview:qyParm_seatView];
        [self.qyParm_seatArray addObject:qyParm_seatView];
        
        qyParm_seatView.frame = CGRectMake(seatViewX, seatViewY, seatViewW, seatViewH);
        seatViewX += seatViewW;
    }

    seatViewX = kWidth - seatViewW - kScaleWidth(13);
    for (NSInteger i = 0; i < 4; i++) {
        
        QYCLA_LivePKSingleSeatView *qyParm_seatView = [[QYCLA_LivePKSingleSeatView alloc] init];
        qyParm_seatView.tag = i + 1 +10;
        qyParm_seatView.delegate = self;
        [self addSubview:qyParm_seatView];
        [self.qyParm_seatArray2 addObject:qyParm_seatView];
        
        qyParm_seatView.frame = CGRectMake(seatViewX, seatViewY, seatViewW, seatViewH);
        seatViewX -= seatViewW;
    }

}



- (void)qyFunc_showRipple2:(NSNotification *)noti {
    
//    NSDictionary *data = noti.object;
//    NSString *seat_number = [data valueForKey:@"seat_number"];
//    NSInteger number = [seat_number integerValue];
//
//    if (!self.qyParm_baseModel.isInGame) {
//        if (number <= 0) {
//            return ;
//        }
//        number -= 1;
//    }
//
//    if (number < self.qyParm_seatArray.count) {
//        QYCLA_SingleSeatBaseView *qyParm_seatView = self.qyParm_seatArray[number];
//        [qyParm_seatView qyFunc_showRippleWithEffUrl:[data valueForKey:kHMD("user_sound_wave_source")]];
//    }
}


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    NSArray *seat = qyParm_baseModel.room_seat;

    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = seat[i+1];
        qyParm_seatModel.room_step = qyParm_baseModel.room_step;
        qyParm_seatModel.is_onHost = qyParm_baseModel.is_onHost;
        qyParm_seatModel.is_onSeat = qyParm_baseModel.is_onSeat;
        qyParm_seatModel.room_seat_open_flg = @"Y";



        QYCLA_LivePKSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        qyParm_seatView.hidden = false;
        
        if (!qyParm_baseModel.is_MyLive) {
            if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                qyParm_seatView.hidden = true;
            }
        }else{
            if (i >= [qyParm_baseModel.can_use_seat_count integerValue]) {
                qyParm_seatModel.room_seat_open_flg = @"N";
                if (i == 4) {
                    qyParm_seatView.hidden = true;
                }
            }
            if (i > [qyParm_baseModel.can_use_seat_count integerValue]) {
                qyParm_seatView.hidden = true;
            }
        }

        [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    }


}



- (void)qyFunc_didTouchSeatWithSingleSeatView:(QYCLA_SingleSeatBaseView *)singleSeatView {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = singleSeatView.qyParm_seatModel;
    
    
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"]) {
        if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
                [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
            }
        } else {
            [self touchCardDelegate:qyParm_seatModel.user_id];
        }
        return;
    }
    
    if ([qyParm_hostModel.user_id isEqualToString:@"0"]) {
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {
            if (self.qyParm_baseModel.is_onSeat == YES) {
             
            } else {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        [Toast showTipsViewWithString:@"主持不在哦~"];
                    }
                }
            }
        } else {
            if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_seatView:didTouchToChangeSeatWithSeat_number:)]) {
                            [self.delegate qyParm_seatView:self didTouchToChangeSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            } else {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            }
        }
    } else {
        
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {


            
            if (self.qyParm_baseModel.is_onSeat == NO && self.qyParm_baseModel.is_onHost == NO) {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {



                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                        [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:@""];




                    }
                }
                
            } else if (self.qyParm_baseModel.is_onHost == YES) {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {




                    
                    
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
                        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:@(singleSeatView.tag).stringValue];
                    }
                }
            }
        } else {////自由麦



            
            if (self.qyParm_baseModel.is_onSeat == NO && self.qyParm_baseModel.is_onHost == NO) {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {



                    
                    
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {



                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                            [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
                
            } else if (self.qyParm_baseModel.is_onHost == YES) {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {




                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
                        [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:@(singleSeatView.tag).stringValue];
                    }
                }
            } else if (self.qyParm_baseModel.is_onSeat == YES) {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {



                    
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {



                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_seatView:didTouchToChangeSeatWithSeat_number:)]) {
                            [self.delegate qyParm_seatView:self didTouchToChangeSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                        }
                    }
                }
            }
        }
    }
    
}



@end
