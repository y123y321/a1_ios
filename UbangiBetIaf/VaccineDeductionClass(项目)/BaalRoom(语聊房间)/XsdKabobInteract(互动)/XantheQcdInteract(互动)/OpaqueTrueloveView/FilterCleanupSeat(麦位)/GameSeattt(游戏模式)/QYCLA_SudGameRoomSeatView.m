//
//  QYCLA_SudGameRoomSeatView.m
//  QYPUCT
//
//  Created by wqw on 2022/5/25.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_SudGameRoomSeatView.h"

#import "QYCLA_SudGameSingleSeatView.h"


@interface QYCLA_SudGameRoomSeatView ()<YZESingleSeatBaseViewDelegate>



@end

@implementation QYCLA_SudGameRoomSeatView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    UIScrollView *scrview = [UIScrollView new];
    scrview.showsHorizontalScrollIndicator = false;
    scrview.bounces = false;
    [self addSubview:scrview];
    [scrview whc_AutoSize:0 top:0 right:0 bottom:0];
    
    if (self.seatCount == 0) {
        self.seatCount = qyParm_MAX_SEAT_COUNT;
    }
    
    CGFloat seatViewX = kScaleWidth(8);

    for (NSInteger i = 0; i < self.seatCount; i++) {
        
        QYCLA_SudGameSingleSeatView *qyParm_seatView = [[QYCLA_SudGameSingleSeatView alloc] init];;
        
        qyParm_seatView.tag = i;
        qyParm_seatView.delegate = self;
        [scrview addSubview:qyParm_seatView];
        
        [self.qyParm_seatArray addObject:qyParm_seatView];
        
        CGFloat seatViewW = kScaleWidth(48);
        CGFloat seatViewH = kScaleWidth(60);
        CGFloat seatViewY = 0;
        qyParm_seatView.frame = CGRectMake(seatViewX, seatViewY, seatViewW, seatViewH);
        seatViewX += seatViewW;
    }
    scrview.contentSize = CGSizeMake(seatViewX, kScaleWidth(60));

}







- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    NSArray *seat = qyParm_baseModel.room_seat;

    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        
            YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = seat[i];
            qyParm_seatModel.room_step = qyParm_baseModel.room_step;
            qyParm_seatModel.is_onHost = qyParm_baseModel.is_onHost;
            qyParm_seatModel.is_onSeat = qyParm_baseModel.is_onSeat;
        
        QYCLA_SudGameSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
            [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
        
    }


    
    if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        CGFloat seatViewX = -kScaleWidth(60);

        for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
            
            QYCLA_SudGameSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
            
            CGFloat seatViewW = kScaleWidth(48);
            CGFloat seatViewH = kScaleWidth(60);
            CGFloat seatViewY = 0;
            qyParm_seatView.frame = CGRectMake(seatViewX, seatViewY, seatViewW, seatViewH);
            seatViewX += seatViewW;
            
            if (i == 0) {
                seatViewX += kScaleWidth(8 + 12);
            }
        }
    }
}








- (void)qyFunc_didTouchSeatWithSingleSeatView:(QYCLA_SingleSeatBaseView *)singleSeatView {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = singleSeatView.qyParm_seatModel;
    
    
    if ([qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
        [self qyFunc_tapHost :qyParm_seatModel];
        return;;
    }

    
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
                if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {
                }
                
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



- (void)qyFunc_tapHost:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel{
    

    if (self.qyParm_baseModel.roleType != YZEUserRoleNormal) {
        if ([qyParm_seatModel.user_id isEqualToString:@"0"]) {

            if (self.qyParm_baseModel.is_onSeat == YES) {
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否要上主持位？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
                    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToNormalSwitchToHostSeatWithHostView)]) {
                        [self.delegate qyFunc_didTouchToNormalSwitchToHostSeatWithHostView];
                    }
                }];
            } else {
                if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToEnterHostSeatWithHostView)]) {
                    [self.delegate qyFunc_didTouchToEnterHostSeatWithHostView];
                }
            }
        } else {
            [self touchCardDelegate:qyParm_seatModel.user_id];
        }
    } else {
        if (![qyParm_seatModel.user_id isEqualToString:@"0"]) {
            [self touchCardDelegate:qyParm_seatModel.user_id];
        } else {
            [Toast showTipsViewWithString:@"普通用户不能上主持位!"];
        }
    }
    
}







@end
