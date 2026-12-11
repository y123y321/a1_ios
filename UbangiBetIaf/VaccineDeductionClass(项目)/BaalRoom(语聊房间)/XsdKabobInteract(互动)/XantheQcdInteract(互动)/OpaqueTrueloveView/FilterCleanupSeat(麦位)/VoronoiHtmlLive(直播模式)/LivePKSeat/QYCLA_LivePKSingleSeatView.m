//
//  QYCLA_LivePKSingleSeatView.m
//  QYPUCT
//
//  Created by wqw on 2022/5/30.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_LivePKSingleSeatView.h"
#import "QYCLA_SVGPas.h"

@implementation QYCLA_LivePKSingleSeatView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];

    
    self.qyParm_nicknameLabel.hidden = true;
    self.qyParm_seatImageView.layer.cornerRadius = kScaleWidth(32) * 0.5;
}



- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    [super qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    
    self.qyParm_decorationImageView.hidden = self.svgpaly.hidden = self.qyParm_boosLabel.hidden = true;

    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {

//        self.qyParm_seatNumberLabel.backgroundColor = [qyParm_seatModel.user_gender qyFunc_returnSexAndAgeViewColorWithUserGender];

    } else {
    }
    

    self.qyParm_nicknameLabel.text = @"";

    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
//    [super layoutSubviews];
    
    
    CGFloat avatarImageViewW = kScaleWidth(32);
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = kScaleWidth(12);
    self.qyParm_seatImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewW);
    
    self.qyParm_countDownLabel.frame = self.qyParm_seatImageView.bounds;
    
    
    CGFloat rippleViewW = kScaleWidth(46);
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
    
    
    
}


@end
