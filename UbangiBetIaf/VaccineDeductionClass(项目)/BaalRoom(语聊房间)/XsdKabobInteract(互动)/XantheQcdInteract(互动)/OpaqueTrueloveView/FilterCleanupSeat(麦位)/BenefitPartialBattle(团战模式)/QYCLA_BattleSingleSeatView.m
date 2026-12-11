
#import "QYCLA_BattleSingleSeatView.h"
#import "QYCLA_SeatBaseHoneyView.h"

@interface QYCLA_BattleSingleSeatView ()

@property (nonatomic, weak) QYCLA_SeatBaseHoneyView *qyParm_honeyView;
@end

@implementation QYCLA_BattleSingleSeatView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    QYCLA_SeatBaseHoneyView *qyParm_honeyView = [[QYCLA_SeatBaseHoneyView alloc] init];
    [self addSubview:qyParm_honeyView];
    self.qyParm_honeyView = qyParm_honeyView;
    
    [qyParm_honeyView qyFunc_dSeticonImage:kHMD("room_seat_battle_honey")];

    
}


- (void)setTag:(NSInteger)tag {

    [super setTag:tag];
    
    NSInteger qyParm_num = tag % qyParm_MAX_LINE_COUNT;
    
    if (qyParm_num == 1 || qyParm_num == 2) {
        
        [self.qyParm_honeyView qyFunc_setViewColorWithGender:YZEUserGenderFemale];
        
    } else {
     
        [self.qyParm_honeyView qyFunc_setViewColorWithGender:YZEUserGenderMale];
    }
    
}

- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    [super qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    
    
    [self.qyParm_honeyView qyFunc_setHoney:qyParm_seatModel.room_seat_heart_value];
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {





        self.qyParm_nicknameLabel.text = qyParm_seatModel.user_nickname;

    } else {

        self.qyParm_nicknameLabel.text = [NSString stringWithFormat:@"%ld麦", self.tag];

    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_honeyView.origin = CGPointMake(self.qyParm_seatImageView.whc_maxX-kScaleWidth(14), self.qyParm_seatImageView.whc_y);

}
@end
