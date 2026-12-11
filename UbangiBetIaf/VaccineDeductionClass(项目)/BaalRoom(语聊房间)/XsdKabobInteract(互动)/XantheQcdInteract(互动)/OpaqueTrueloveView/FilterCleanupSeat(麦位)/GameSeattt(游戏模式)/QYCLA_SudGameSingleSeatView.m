//
//  QYCLA_SudGameSingleSeatView.m
//  QYPUCT
//
//  Created by wqw on 2022/5/25.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_SudGameSingleSeatView.h"
#import "QYCLA_SVGPas.h"

@implementation QYCLA_SudGameSingleSeatView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    UILabel *qyParm_seatNumberLabel = [[UILabel alloc] init];
    qyParm_seatNumberLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_seatNumberLabel.textColor = kColor(0xffffff);
    qyParm_seatNumberLabel.backgroundColor = kRGBColor(0xF0F0F0, 0.38);
    qyParm_seatNumberLabel.font = kGlobelMediumFont(8);
    [self addSubview:qyParm_seatNumberLabel];
    self.qyParm_seatNumberLabel = qyParm_seatNumberLabel;

    self.qyParm_seatImageView.layer.cornerRadius = kScaleWidth(33) * 0.5;

}



- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    [super qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    
    self.qyParm_decorationImageView.hidden = self.svgpaly.hidden = self.qyParm_boosLabel.hidden = true;

    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {

        self.qyParm_nicknameLabel.text = qyParm_seatModel.user_nickname;
        self.qyParm_seatNumberLabel.text = qyParm_seatModel.room_seat_number;
        self.qyParm_seatNumberLabel.backgroundColor = [qyParm_seatModel.user_gender qyFunc_returnSexAndAgeViewColorWithUserGender];

        self.qyParm_seatNumberLabel.hidden = false;
    } else {
        self.qyParm_seatNumberLabel.hidden = true;
        self.qyParm_nicknameLabel.text = @"";
    }
    
    if ([qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
        self.qyParm_seatNumberLabel.text = @"主";
        self.qyParm_seatNumberLabel.backgroundColor = kColor(0xFF865A);
    }
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
//    [super layoutSubviews];
    
    
    CGFloat avatarImageViewW = kScaleWidth(33);
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = kScaleWidth(12);
    self.qyParm_seatImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewW);
    
    self.qyParm_countDownLabel.frame = self.qyParm_seatImageView.bounds;
    
    
    CGFloat rippleViewW = kScaleWidth(47);
    CGFloat rippleViewX = avatarImageViewX + (avatarImageViewW - rippleViewW) * 0.5;
    CGFloat rippleViewY = avatarImageViewY + (avatarImageViewW - rippleViewW) * 0.5;
    self.qyParm_rippleView.frame = CGRectMake(rippleViewX, rippleViewY, rippleViewW, rippleViewW);
    
    
    CGFloat animatedImageViewW = self.qyParm_seatImageView.width * 1.1;
    CGFloat animatedImageViewH = self.qyParm_seatImageView.height * 1.1;
    CGFloat animatedImageViewX = self.qyParm_seatImageView.left + (self.qyParm_seatImageView.width - animatedImageViewW) * 0.5;
    CGFloat animatedImageViewY = self.qyParm_seatImageView.top + (self.qyParm_seatImageView.height - animatedImageViewH) * 0.5;
    self.animatedImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    self.qyParm_magicImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    
    
    
    CGFloat micClosedImageViewW = kScaleWidth(12);
    CGFloat micClosedImageViewH = kScaleWidth(12);
    CGFloat micClosedImageViewX = self.qyParm_seatImageView.right - micClosedImageViewW;
    CGFloat micClosedImageViewY = self.qyParm_seatImageView.mj_y;
    self.qyParm_micClosedImageView.frame = CGRectMake(micClosedImageViewX, micClosedImageViewY, micClosedImageViewW, micClosedImageViewH);
    
    
    
    
    CGFloat margin = kScaleWidth(1);
    CGFloat seatNumberLabelW = kScaleWidth(11);
    CGFloat seatNumberLabelH = kScaleWidth(11);

    CGFloat maxNicknameWidth = (self.width - margin - seatNumberLabelW);
    CGFloat nicknameLabelW = [self.qyParm_nicknameLabel.text qyFunc_sizeWithFont:self.qyParm_nicknameLabel.font maxW:maxNicknameWidth].width;
    
    
    CGFloat seatNumberLabelX = (self.width - margin - seatNumberLabelW - nicknameLabelW) * 0.5;
    CGFloat seatNumberLabelY = self.qyParm_seatImageView.bottom + kScaleWidth(4);
    self.qyParm_seatNumberLabel.frame = CGRectMake(seatNumberLabelX, seatNumberLabelY, seatNumberLabelW, seatNumberLabelH);
    [self.qyParm_seatNumberLabel qyFunc_cornerAllCornersWithCornerRadius:seatNumberLabelH * 0.5];
    
    
    CGFloat nicknameLabelX = self.qyParm_seatNumberLabel.right + margin;
    CGFloat nicknameLabelY = seatNumberLabelY;
    CGFloat nicknameLabelH = seatNumberLabelH;
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
}


@end
