#define SEATVIEW_WIDTH kScaleWidth(85)
#define SEATVIEW_HEIGHT kScaleWidth(101)
#define NO_HONEY_SEATVIEW_HEIGHT kScaleWidth(87)
#define INSET_LEFT_RIGHT kScaleWidth(10)
#define INSET_TOP kScaleWidth(3)
#define ITEM_LINE_SPACE kScaleWidth(0)

#import "QYCLA_VoiceRoomNormalSeatView.h"

#import "QYCLA_NormalSingleSeatView.h"
#import "QYCLA_NormalBossSingeSeatView.h"


@interface QYCLA_VoiceRoomNormalSeatView ()<YZESingleSeatBaseViewDelegate>

@end

@implementation QYCLA_VoiceRoomNormalSeatView




- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    if (self.seatCount == 0) {
        self.seatCount = qyParm_MAX_SEAT_COUNT;
    }
    for (NSInteger i = 0; i < self.seatCount; i++) {
        
        QYCLA_SingleSeatBaseView *qyParm_seatView;
        
        if (i == self.seatCount - 1 && self.seatCount == qyParm_MAX_SEAT_COUNT) {
            qyParm_seatView = [[QYCLA_NormalBossSingeSeatView alloc] init];
        } else {
            qyParm_seatView = [[QYCLA_NormalSingleSeatView alloc] init];
        }
        qyParm_seatView.tag = i + 1;
        qyParm_seatView.delegate = self;
        [self addSubview:qyParm_seatView];
        [self.qyParm_seatArray addObject:qyParm_seatView];
    }
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    NSArray *seat = qyParm_baseModel.room_seat;

    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        
        
            YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = [seat ls_objectAtIndex:i+1];
            qyParm_seatModel.room_step = qyParm_baseModel.room_step;
            qyParm_seatModel.is_onHost = qyParm_baseModel.is_onHost;
            qyParm_seatModel.is_onSeat = qyParm_baseModel.is_onSeat;
        
            QYCLA_NormalSingleSeatView *qyParm_seatView = [self.qyParm_seatArray ls_objectAtIndex:i];
            
            qyParm_seatView.qyParm_room_heart_stat_open_flg = qyParm_baseModel.room_heart_stat_open_flg;
            
            [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
        
    }
}



- (void)qyFunc_didTouchSeatWithSingleSeatView:(QYCLA_SingleSeatBaseView *)singleSeatView {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = singleSeatView.qyParm_seatModel;
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"]) {




        
//        if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
//            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
//                [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
//            }
//        } else {
            [self touchCardDelegate:qyParm_seatModel.user_id];

//        }
        
        return;
    }
    
    if ([qyParm_hostModel.user_id isEqualToString:@"0"]) {



        
        if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {


            
            if (self.qyParm_baseModel.is_onSeat == YES) {
                
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {



                    
                }
                
            } else {
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {



                    
                    if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {



                        [Toast showTipsViewWithString:@"该位置不允许上麦"];
                    } else {
                        
                        if([self.qyParm_baseModel.room_category isEqualToString:@"normal"] && (self.qyParm_baseModel.roleType == YZEUserRoleAdmin || self.qyParm_baseModel.roleType == YZEUserRoleOwner)){
                            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                                [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:qyParm_seatModel.room_seat_number];
                            }
                        }else{
                            [Toast showTipsViewWithString:@"主持不在哦~"];
                        }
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



- (void)layoutSubviews {
    [super layoutSubviews];
    

    CGFloat margin = (self.width - (SEATVIEW_WIDTH * qyParm_MAX_LINE_COUNT + INSET_LEFT_RIGHT * 2)) / (qyParm_MAX_LINE_COUNT - 1);
    
    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        
        QYCLA_NormalSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        
        NSInteger currentLine = i % qyParm_MAX_LINE_COUNT;
        NSInteger currentColumn = i / qyParm_MAX_LINE_COUNT;
        
        
        
        CGFloat seatViewX = INSET_LEFT_RIGHT + (SEATVIEW_WIDTH + margin) * currentLine;
        CGFloat seatViewH = SEATVIEW_HEIGHT;
        if ([self.qyParm_baseModel.room_heart_stat_open_flg isEqualToString:@"N"]) {




            seatViewH = NO_HONEY_SEATVIEW_HEIGHT;
        }
        CGFloat seatViewY = INSET_TOP + (seatViewH + ITEM_LINE_SPACE) * currentColumn;
        CGFloat seatViewW = SEATVIEW_WIDTH;
        
        qyParm_seatView.frame = CGRectMake(seatViewX, seatViewY, seatViewW, seatViewH);
    }
    
    
}





@end

 








