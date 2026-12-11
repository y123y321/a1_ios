
#import "QYCLA_NormalSingleSeatView.h"
@interface QYCLA_NormalSingleSeatView ()
@end

@implementation QYCLA_NormalSingleSeatView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    QYCLA_SeatBaseHoneyView *qyParm_honeyView = [[QYCLA_SeatBaseHoneyView alloc] init];
    qyParm_honeyView.qyParm_honeyImageView.backgroundColor = [UIColor clearColor];
    qyParm_honeyView.backgroundColor = kRGBColor(0x000000, 0.4);
    [self addSubview:qyParm_honeyView];
    self.qyParm_honeyView = qyParm_honeyView;
    
    UILabel *qyParm_seatNumberLabel = [[UILabel alloc] init];
    qyParm_seatNumberLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_seatNumberLabel.textColor = kColor(0xffffff);
    qyParm_seatNumberLabel.backgroundColor = kRGBColor(0xF0F0F0, 0.38);
    qyParm_seatNumberLabel.font = kGlobelRegularFont(10);
    [self addSubview:qyParm_seatNumberLabel];
    self.qyParm_seatNumberLabel = qyParm_seatNumberLabel;
}


- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    [super qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {




        
        
        self.qyParm_nicknameLabel.text = qyParm_seatModel.user_nickname;
        
        self.qyParm_seatNumberLabel.text = qyParm_seatModel.room_seat_number;
        self.qyParm_seatNumberLabel.backgroundColor = [qyParm_seatModel.user_gender qyFunc_returnSexAndAgeViewColorWithUserGender];
        
    } else {
        
        self.qyParm_seatNumberLabel.text = @(self.tag).stringValue;
        self.qyParm_nicknameLabel.text = @"等待上麦";
        self.qyParm_seatNumberLabel.backgroundColor = kRGBColor(0xF0F0F0, 0.38);
        
    }
    
    
    self.qyParm_honeyView.hidden = ![self.qyParm_room_heart_stat_open_flg isEqualToString:@"Y"];




    
    [self.qyParm_honeyView qyFunc_setHoney:qyParm_seatModel.room_seat_heart_value];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    self.qyParm_honeyView.origin = CGPointMake(self.qyParm_seatImageView.whc_maxX-kScaleWidth(14), self.qyParm_seatImageView.whc_y);

    
    CGFloat margin = kScaleWidth(7);
    CGFloat seatNumberLabelW = kScaleWidth(12);
    
    CGFloat maxNicknameWidth = (self.width - margin - seatNumberLabelW);
    
    
    CGFloat nicknameLabelW = [self.qyParm_nicknameLabel.text qyFunc_sizeWithFont:self.qyParm_nicknameLabel.font maxW:maxNicknameWidth].width;
    
    
    
    CGFloat seatNumberLabelX = (self.width - margin - seatNumberLabelW - nicknameLabelW) * 0.5;
    CGFloat seatNumberLabelY = self.qyParm_seatImageView.bottom + kScaleWidth(8);
    CGFloat seatNumberLabelH = kScaleWidth(12);
    self.qyParm_seatNumberLabel.frame = CGRectMake(seatNumberLabelX, seatNumberLabelY, seatNumberLabelW, seatNumberLabelH);
    [self.qyParm_seatNumberLabel qyFunc_cornerAllCornersWithCornerRadius:seatNumberLabelH * 0.5];
    
    
    CGFloat nicknameLabelX = self.qyParm_seatNumberLabel.right + margin;
    CGFloat nicknameLabelY = seatNumberLabelY;
    CGFloat nicknameLabelH = seatNumberLabelH;
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    
    
    
    
}


@end
