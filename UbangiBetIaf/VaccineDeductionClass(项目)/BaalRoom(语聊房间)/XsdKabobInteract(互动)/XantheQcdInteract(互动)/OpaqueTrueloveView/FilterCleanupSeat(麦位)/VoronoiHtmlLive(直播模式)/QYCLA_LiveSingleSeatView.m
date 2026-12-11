
#import "QYCLA_LiveSingleSeatView.h"

@implementation QYCLA_LiveSingleSeatView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    UILabel *qyParm_seatNumberLabel = [[UILabel alloc] init];
    qyParm_seatNumberLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_seatNumberLabel.textColor = kColor(0xffffff);
    qyParm_seatNumberLabel.backgroundColor = kRGBColor(0xF0F0F0, 0.38);
    qyParm_seatNumberLabel.font = kGlobelRegularFont(10);
    [self addSubview:qyParm_seatNumberLabel];
    self.qyParm_seatNumberLabel = qyParm_seatNumberLabel;
    
//    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("cp_seat_bottom"))];

//    [self addSubview:qyParm_img];
//    self.qyParm_cpDownImg = qyParm_img;
//    qyParm_img.hidden = true;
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
//    self.qyParm_cpDownImg.hidden = !qyParm_seatModel.is_CP;
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
        
    CGFloat margin = kScaleWidth(7);
    CGFloat seatNumberLabelW = kScaleWidth(12);
    
    CGFloat maxNicknameWidth = (self.width - margin - seatNumberLabelW);
    CGFloat nicknameLabelW = [self.qyParm_nicknameLabel.text qyFunc_sizeWithFont:self.qyParm_nicknameLabel.font maxW:maxNicknameWidth].width;
    
    
//    self.qyParm_cpDownImg.frame = CGRectMake(0, self.qyParm_seatImageView.top + kScaleWidth(36), kScaleWidth(45), kScaleWidth(19));
//    self.qyParm_cpDownImg.centerX = self.qyParm_seatImageView.centerX;

    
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
