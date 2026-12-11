
#import "QYCLA_XZDispatchNormalSeatView.h"


@interface QYCLA_XZDispatchNormalSeatView ()

@property(nonatomic, weak) UILabel *honeyLab;

@end


@implementation QYCLA_XZDispatchNormalSeatView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    UILabel *qyParm_seatNumberLabel = [UILabel newLabByColor:kColor(0xffffff) font:kGlobelMediumFont(8)];
    qyParm_seatNumberLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_seatNumberLabel.backgroundColor = kRGBColor(0x000000, 0.2);
    [self addSubview:qyParm_seatNumberLabel];
    self.qyParm_seatNumberLabel = qyParm_seatNumberLabel;
    self.qyParm_nicknameLabel.textAlignment = NSTextAlignmentCenter;
    
    self.qyParm_seatImageView.layer.cornerRadius = kScaleWidth(18);
    self.qyParm_decorationImageView.hidden = true;
    self.qyParm_nicknameLabel.hidden = true;
    
    UILabel *honelab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(6)];
    [self addSubview:honelab];
    honelab.text = @"  0  ";
    honelab.hidden = true;
    honelab.whc_TopSpaceToView(4, qyParm_seatNumberLabel).whc_CenterX(0).whc_WidthAuto().whc_Width(kScaleWidth(36)).whc_LessOrEqual().whc_Height(kScaleWidth(10));
    honelab.backgroundColor = kRGBColor(0x000000, 0.4);
    self.honeyLab = honelab;
    honelab.layer.cornerRadius = kScaleWidth(5);
    honelab.layer.masksToBounds = true;
}

- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    [super qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {




        
        [self.qyParm_seatImageView qyFunc_setImageWithUrl:qyParm_seatModel.user_avatar placeholder:[QYCLA_Image qyFunc_imageNamed:kHMD("icon_vacancy")]];

        
        self.qyParm_nicknameLabel.text = qyParm_seatModel.user_nickname;
        
        self.qyParm_seatNumberLabel.text = qyParm_seatModel.room_seat_number;
        
        self.qyParm_seatNumberLabel.backgroundColor = [qyParm_seatModel.user_gender qyFunc_returnSexAndAgeViewColorWithUserGender];
        
    } else {
        
        if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {




            self.qyParm_seatImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_normal_lock")];

        } else {
            self.qyParm_seatImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_normal")];

        }
        
        self.qyParm_seatNumberLabel.text = @(self.tag).stringValue;
        self.qyParm_nicknameLabel.text = @"";

        self.qyParm_seatNumberLabel.backgroundColor = kRGBColor(0x000000, 0.2);

    }

    self.honeyLab.hidden = ![self.qyParm_room_heart_stat_open_flg isEqualToString:@"Y"];

    self.honeyLab.text = [NSString stringWithFormat:@"  %@  ",qyParm_seatModel.room_seat_heart_value];

}





- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat avatarImageViewW = kScaleWidth(36);
    
    
    self.qyParm_decorationImageView.frame = CGRectZero;
    
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = kScaleWidth(7);
    self.qyParm_seatImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewW);
    
    self.qyParm_countDownLabel.frame = self.qyParm_seatImageView.bounds;

    
    CGFloat rippleViewW = kScaleWidth(42);
    CGFloat rippleViewX = avatarImageViewX + (avatarImageViewW - rippleViewW) * 0.5;
    CGFloat rippleViewY = avatarImageViewY + (avatarImageViewW - rippleViewW) * 0.5;
    self.qyParm_rippleView.frame = CGRectMake(rippleViewX, rippleViewY, rippleViewW, rippleViewW);
    
    CGFloat animatedImageViewW = self.qyParm_seatImageView.width * 1.1;
    CGFloat animatedImageViewH = self.qyParm_seatImageView.height * 1.1;
    CGFloat animatedImageViewX = self.qyParm_seatImageView.left + (self.qyParm_seatImageView.width - animatedImageViewW) * 0.5;
    CGFloat animatedImageViewY = self.qyParm_seatImageView.top + (self.qyParm_seatImageView.height - animatedImageViewH) * 0.5;
    self.animatedImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    self.qyParm_magicImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    
    CGFloat micClosedImageViewW = kScaleWidth(10);
    CGFloat micClosedImageViewX = self.qyParm_seatImageView.right - micClosedImageViewW;
    CGFloat micClosedImageViewY = self.qyParm_seatImageView.mj_y;
    self.qyParm_micClosedImageView.frame = CGRectMake(micClosedImageViewX, micClosedImageViewY, micClosedImageViewW, micClosedImageViewW);

    
    
    
    
    CGFloat seatNumberLabelH = kScaleWidth(12);
    CGFloat seatNumberLabelX = (self.width - seatNumberLabelH) * 0.5;
    CGFloat seatNumberLabelY = self.qyParm_seatImageView.bottom - kScaleWidth(8);
    self.qyParm_seatNumberLabel.frame = CGRectMake(seatNumberLabelX, seatNumberLabelY, seatNumberLabelH, seatNumberLabelH);
    [self.qyParm_seatNumberLabel qyFunc_cornerAllCornersWithCornerRadius:seatNumberLabelH * 0.5];   
     
    
    CGFloat nicknameLabelY = self.qyParm_rippleView.bottom + kScaleWidth(1);
    CGFloat nicknameLabelH = seatNumberLabelH;
    self.qyParm_nicknameLabel.frame = CGRectMake(0, nicknameLabelY, self.width, nicknameLabelH);
}


@end
