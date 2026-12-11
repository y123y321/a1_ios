//
//  QYCLA_PatterSingleSeatView.m
//  QYPUCT
//
//  Created by panda on 13/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <YYText.h>

#import "QYCLA_PatterSingleSeatView.h"
#import "QYCLA_SeatBaseHoneyView.h"

@interface QYCLA_PatterSingleSeatView ()
@property (nonatomic, weak) QYCLA_SeatBaseHoneyView *qyParm_honeyView;

@property (nonatomic,strong) UIView *nameView;

@property (nonatomic,strong) UILabel *numLable;

@property (nonatomic,strong) UIImageView *helpImg;

@property (nonatomic,strong) UIImageView *defaultUserImg;

@end

@implementation QYCLA_PatterSingleSeatView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    QYCLA_SeatBaseHoneyView *qyParm_honeyView = [[QYCLA_SeatBaseHoneyView alloc] init];
    qyParm_honeyView.qyParm_honeyImageView.backgroundColor = [UIColor clearColor];
    qyParm_honeyView.backgroundColor = kRGBColor(0x000000, 0.4);
    [self addSubview:qyParm_honeyView];
    self.qyParm_honeyView = qyParm_honeyView;
    
    [self.nameView addSubview:self.qyParm_nicknameLabel];
    
    [self insertSubview:self.defaultUserImg belowSubview:self.qyParm_seatImageView];
    
   

}


- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    [super qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    
    self.qyParm_nicknameLabel.font = kGlobelRegularFont(9);
    if (self.tag == 1 || self.tag == 3 || self.tag == 5){ //左边
        self.defaultUserImg.image = [QYCLA_Image qyFunc_imageNamed:kHMD("patter_men")];
        self.numLable.backgroundColor = kColor(0x40D8FF);
    }else{
        self.defaultUserImg.image = [QYCLA_Image qyFunc_imageNamed:kHMD("patter_women")];
        self.numLable.backgroundColor = kColor(0xF43FB3);
    }
    
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
            self.helpImg.hidden = true;
            self.numLable.text = [NSString stringWithFormat:@"%ld", self.tag];
        }else{
            self.helpImg.hidden = false;
            self.numLable.text = @"";
        }
        self.qyParm_nicknameLabel.text = qyParm_seatModel.user_nickname;
        [self.qyParm_seatImageView qyFunc_setImageUserWithUrl:qyParm_seatModel.user_avatar];
    } else {
        self.helpImg.hidden = true;
        self.qyParm_nicknameLabel.text = @"等待上麦";
        self.numLable.text = [NSString stringWithFormat:@"%ld", self.tag];
        
        if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
            self.qyParm_seatImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_normal_lock")];
        } else {
            self.qyParm_seatImageView.image = [UIImage new];
        }
    }
    
    //魅力值
    if (qyParm_seatModel.room_step == YZEVoiceRoomStepOne){
        self.qyParm_honeyView.hidden = false;
        
        [self.qyParm_honeyView qyFunc_setHoney:qyParm_seatModel.room_seat_heart_value];
    }else{
        self.qyParm_honeyView.hidden = true;
    }
    
    [self layoutSubviews];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat avatarImageViewW = kScaleWidth(50);
    CGFloat avatarImageViewH = kScaleWidth(50);
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat decorationImageViewW = avatarImageViewW * scale;
    CGFloat decorationImageViewH = avatarImageViewH * scale;
    CGFloat decorationImageViewX = (self.width - decorationImageViewW) * 0.5;
    CGFloat decorationImageViewY = 0;
    self.qyParm_decorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
    
    self.defaultUserImg.size = CGSizeMake(kScaleWidth(64), kScaleWidth(64));
    self.defaultUserImg.center = self.qyParm_decorationImageView.center;
    
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = decorationImageViewY + (decorationImageViewH - avatarImageViewH) * 0.5;
    self.qyParm_seatImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_seatImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewW * 0.5];

    
    self.qyParm_countDownLabel.frame = self.qyParm_seatImageView.bounds;
    
    
    CGFloat animatedImageViewW = self.qyParm_seatImageView.width * 1.1;
    CGFloat animatedImageViewH = self.qyParm_seatImageView.height * 1.1;
    CGFloat animatedImageViewX = self.qyParm_seatImageView.left + (self.qyParm_seatImageView.width - animatedImageViewW) * 0.5;
    CGFloat animatedImageViewY = self.qyParm_seatImageView.top + (self.qyParm_seatImageView.height - animatedImageViewH) * 0.5;
    self.animatedImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    self.qyParm_magicImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    CGFloat boosLabelW = kScaleWidth(37);
    CGFloat boosLabelH = kScaleWidth(14);
    self.qyParm_boosLabel.frame = CGRectMake(self.qyParm_seatImageView.left+(self.qyParm_seatImageView.width - boosLabelW) * 0.5, CGRectGetMaxY(self.qyParm_seatImageView.frame)-kScaleWidth(8), boosLabelW, boosLabelH);
    
    
    CGFloat micClosedImageViewW = kScaleWidth(15);
    CGFloat micClosedImageViewH = kScaleWidth(15);
    CGFloat micClosedImageViewX = self.qyParm_seatImageView.right - micClosedImageViewW;
    CGFloat micClosedImageViewY = self.qyParm_seatImageView.whc_maxY - micClosedImageViewH;
    self.qyParm_micClosedImageView.frame = CGRectMake(micClosedImageViewX, micClosedImageViewY, micClosedImageViewW, micClosedImageViewH);
    
    CGFloat nameViewY = self.qyParm_decorationImageView.bottom;
    CGFloat nameViewH = kScaleWidth(18);
    
    CGSize size = [self.qyParm_nicknameLabel.text boundingRectWithSize:CGSizeMake(self.width, nameViewH) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:kGlobelRegularFont(9)} context:nil].size;
    
    CGFloat nicknameLabelW = size.width;
    
    
    if (![self.qyParm_seatModel.user_id isEqualToString:@"0"] && self.qyParm_seatModel.user_id.isNotBlank) {
        
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
            CGFloat numLableX = kScaleWidth(6);
            CGFloat numLableW = kScaleWidth(10);
            CGFloat numLableY = (nameViewH - numLableW)/2;
            self.numLable.frame = CGRectMake(numLableX, numLableY, numLableW, numLableW);
            self.helpImg.frame = CGRectZero;
            
            
            CGFloat nicknameLabelX = self.numLable.right + kScaleWidth(3);
            CGFloat nameViewW =  nicknameLabelX + nicknameLabelW + kScaleWidth(6);
            CGFloat nameViewX = (self.width -nameViewW) /2;
            
            if (nameViewW >= self.width){
                nameViewW = self.width;
                nameViewX = 0;
                nicknameLabelW = nameViewW - nicknameLabelX - kScaleWidth(3);
            }
            
            self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, 0, nicknameLabelW, nameViewH);
            self.nameView.frame = CGRectMake(nameViewX, nameViewY, nameViewW, nameViewH);
        }else{
            
            self.numLable.frame = CGRectZero;
            CGFloat helpImgW = kScaleWidth(41.5);
            self.helpImg.frame = CGRectMake(-1, -1, helpImgW, nameViewH + kScaleWidth(2));
            CGFloat nameViewW = self.helpImg.right + nicknameLabelW + kScaleWidth(4) *2;
            CGFloat nameViewX = (self.width -nameViewW) /2;
            
            if (nameViewW >= self.width){
                nameViewW = self.width;
                nameViewX = 0;
                nicknameLabelW = nameViewW - self.helpImg.right - kScaleWidth(4);
            }
            CGFloat nicknameLabelX = self.helpImg.right;
            self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, 0, nicknameLabelW, nameViewH);
            self.nameView.frame = CGRectMake(nameViewX, nameViewY, nameViewW, nameViewH);
        }
        
    } else {
        CGFloat numLableX = kScaleWidth(6);
        CGFloat numLableW = kScaleWidth(10);
        CGFloat numLableY = (nameViewH - numLableW)/2;
        self.numLable.frame = CGRectMake(numLableX, numLableY, numLableW, numLableW);
        self.helpImg.frame = CGRectZero;
        
        CGFloat nicknameLabelX = self.numLable.right + kScaleWidth(3);
        CGFloat nameViewW = nicknameLabelX + nicknameLabelW + kScaleWidth(6);
        CGFloat nameViewX = (self.width - nameViewW) /2;
        
        self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, 0, nicknameLabelW, nameViewH);
        self.nameView.frame = CGRectMake(nameViewX, nameViewY, nameViewW, nameViewH);
    }
    
  

    self.qyParm_honeyView.origin = CGPointMake(self.qyParm_seatImageView.whc_maxX-kScaleWidth(4), self.qyParm_seatImageView.whc_y);
    
}

-(UIView *)nameView{
    if (!_nameView){
        _nameView = [[UIView alloc] init];
        _nameView.layer.borderColor = kColor(0xF95DA3).CGColor;
        _nameView.layer.borderWidth = kScaleWidth(0.5);
        _nameView.backgroundColor = kColor(0x64197A);
        _nameView.layer.cornerRadius = kScaleWidth(9);
        _nameView.layer.masksToBounds = true;
        [self addSubview:_nameView];
    }
    return _nameView;
}

-(UILabel *)numLable{
    if (!_numLable){
        _numLable = [[UILabel alloc] init];
        _numLable.textColor = [UIColor whiteColor];
        _numLable.font = kGlobelMediumFont(8);
        _numLable.textAlignment = NSTextAlignmentCenter;
        _numLable.layer.cornerRadius = kScaleWidth(5);
        _numLable.layer.masksToBounds = true;
        [self.nameView addSubview:_numLable];
    }
    return _numLable;
}
-(UIImageView *)helpImg{
    if (!_helpImg){
        _helpImg = [[UIImageView alloc] init];
        _helpImg.image = [UIImage imageNamed:@"patter_help"];
        [self.nameView addSubview:_helpImg];
    }
    return _helpImg;
}

-(UIImageView *)defaultUserImg{
    if (!_defaultUserImg){
        _defaultUserImg = [[UIImageView alloc] init];
        _defaultUserImg.image = [UIImage imageNamed:@"patter_men"];
        _defaultUserImg.frame = CGRectZero;
        [self addSubview:_defaultUserImg];

    }
    return _defaultUserImg;
}

@end
