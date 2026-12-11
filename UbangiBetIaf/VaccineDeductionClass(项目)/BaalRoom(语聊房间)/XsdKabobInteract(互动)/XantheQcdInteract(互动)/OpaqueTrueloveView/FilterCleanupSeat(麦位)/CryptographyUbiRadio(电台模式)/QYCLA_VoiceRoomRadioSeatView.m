
#define SEATVIEW_WIDTH kScaleWidth(88)
#define SEATVIEW_HEIGHT kScaleWidth(124)
#define NO_HONEY_SEATVIEW_HEIGHT kScaleWidth(106)
#define INSET_LEFT_RIGHT kScaleWidth(20)
#define INSET_TOP kScaleWidth(3)
#define ITEM_LINE_SPACE kScaleWidth(0)

#import "QYCLA_VoiceRoomRadioSeatView.h"
#import "QYCLA_RadioSingleSeatView.h"

@interface QYCLA_VoiceRoomRadioSeatView ()<YZESingleSeatBaseViewDelegate>

@end

@implementation QYCLA_VoiceRoomRadioSeatView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    for (NSInteger i = 0; i < qyParm_RADIO_MAX_SEAT_COUNT; i++) {
        
        
        QYCLA_RadioSingleSeatView *qyParm_seatView = [[QYCLA_RadioSingleSeatView alloc] init];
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
        
        
            YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = seat[i+1];
            qyParm_seatModel.isBossSeat = NO;
           qyParm_seatModel.room_step = qyParm_baseModel.room_step;
            qyParm_seatModel.is_onHost = qyParm_baseModel.is_onHost;
            qyParm_seatModel.is_onSeat = qyParm_baseModel.is_onSeat;
        
            QYCLA_RadioSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
            
            qyParm_seatView.qyParm_room_heart_stat_open_flg = qyParm_baseModel.room_heart_stat_open_flg;
            
            [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
        
    }
}

- (void)qyFunc_didTouchSeatWithSingleSeatView:(QYCLA_SingleSeatBaseView *)singleSeatView {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = singleSeatView.qyParm_seatModel;
    
    QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
    
     if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {



         
         if ([qyParm_seatModel.user_id isEqualToString:userInfo.user_id]) {
             if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
                 [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
             }
         } else {
             
             [self touchCardDelegate:qyParm_seatModel.user_id];
         }
         return;
     }
    if (self.qyParm_baseModel.is_onHost == NO && self.qyParm_baseModel.is_onSeat == NO) {
        if (![qyParm_hostModel.user_id isEqualToString:@"0"] && qyParm_hostModel.user_id.isNotBlank) {



        
           if (self.qyParm_baseModel.is_applySeat == YES) {
               if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToCheckQuqueWithSeatView:)]) {
                   [self.delegate qyFunc_didTouchToCheckQuqueWithSeatView:self];
               }
           } else {
               if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToChooseGuardTypeWithSeatView:)]) {
                   [self.delegate qyFunc_didTouchToChooseGuardTypeWithSeatView:self];

               }
           }
               
               
        } else {
               [Toast showTipsViewWithString:@"主持不在哦~"];
        }
        return;
    } else  if (self.qyParm_baseModel.is_onHost == YES && self.qyParm_baseModel.is_onSeat == NO) {
         if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToInviteSeatWithSeatView:seat_number:)]) {
             [self.delegate qyFunc_didTouchToInviteSeatWithSeatView:self seat_number:@(singleSeatView.tag).stringValue];
         }
         return;
    }
    
    
    
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    CGFloat margin = (self.width - (SEATVIEW_WIDTH * qyParm_MAX_LINE_COUNT + INSET_LEFT_RIGHT * 2)) / (qyParm_MAX_LINE_COUNT - 1);
    
    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        
        QYCLA_RadioSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        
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
