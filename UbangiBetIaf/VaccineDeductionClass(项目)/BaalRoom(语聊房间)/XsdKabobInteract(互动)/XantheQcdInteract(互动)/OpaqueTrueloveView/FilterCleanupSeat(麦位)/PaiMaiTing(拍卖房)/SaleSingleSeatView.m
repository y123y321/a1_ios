//
//  QYCLA_PatterSingleSeatView.m
//  QYPUCT
//
//  Created by panda on 13/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <YYText.h>

#import "SaleSingleSeatView.h"
#import "QYCLA_SeatBaseHoneyView.h"

@interface SaleSingleSeatView ()
@property (nonatomic, weak) QYCLA_SeatBaseHoneyView *qyParm_honeyView;

@property (nonatomic,strong) UIView *nameView;

@property (nonatomic,strong) UILabel *numLable;

@property (nonatomic,strong) UIImageView *defaultUserImg;

@property (nonatomic,strong) UIImageView * iconImg;

@property (nonatomic,strong) UIView *intimacyView;
@property (nonatomic,strong) UILabel *intimacy;

@property (nonatomic,strong) UIView *intimacyBossView;
@property (nonatomic,strong) UILabel *intimacyBoss;
@end

@implementation SaleSingleSeatView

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
    
    if (self.tag == 7) {
        self.qyParm_nicknameLabel.textColor = kWhiteColor;
        self.qyParm_nicknameLabel.font = kGlobelRegularFont(11);
        self.nameView.layer.borderColor = [UIColor clearColor].CGColor;
        self.nameView.backgroundColor = [UIColor clearColor];
        self.numLable.text = @"";
        
        self.intimacyView.hidden = true;
        self.intimacy.text = @"";
        
        if (qyParm_seatModel.room_step != YZEVoiceRoomStepThree) {
            //魅力值
            self.qyParm_honeyView.hidden = false;
            [self.qyParm_honeyView qyFunc_setHoney:qyParm_seatModel.room_seat_heart_value];
            
            self.iconImg.hidden = false;
            self.intimacyBossView.hidden = true;
            self.intimacyBoss.text = @"";
        }else{
            self.qyParm_honeyView.hidden = true;
            self.iconImg.hidden = true;
            self.intimacyBossView.hidden = false;
            self.intimacyBoss.text = [self qyFunc_setHoney:qyParm_seatModel.intimacy];
        }
    }else{
        self.qyParm_nicknameLabel.textColor = kColor(0x572900);
        self.qyParm_nicknameLabel.font = kGlobelRegularFont(9);
        self.nameView.layer.borderColor = kColor(0xAA6402).CGColor;
        self.nameView.backgroundColor = kRGBColor(0xFFFFFF, 0.64);
        self.numLable.text = [NSString stringWithFormat:@"%ld", self.tag];
        self.iconImg.hidden = true;
        
        
        if (qyParm_seatModel.room_step == YZEVoiceRoomStepThree) {
        
            self.qyParm_honeyView.hidden = true;
            
            //亲密值
            self.intimacyView.hidden = false;
            self.intimacy.text = [self qyFunc_setHoney:qyParm_seatModel.intimacy];
        }else{
            self.qyParm_honeyView.hidden = false;
            self.intimacyView.hidden = true;
            self.intimacy.text = @"";

            //魅力值
            [self.qyParm_honeyView qyFunc_setHoney:qyParm_seatModel.room_seat_heart_value];
        }
        
        if ([qyParm_seatModel.user_gender isEqualToString:kMale]){ //左边
            self.numLable.backgroundColor = kColor(0x40D8FF);
        }else if ([qyParm_seatModel.user_gender isEqualToString:kFemale]){
            self.numLable.backgroundColor = kColor(0xF43FB3);
        }else{
            self.numLable.backgroundColor = kColor(0x572900);
        }
        self.intimacyBossView.hidden = true;
        self.intimacyBoss.text = @"";
    }
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {
        self.qyParm_nicknameLabel.text = qyParm_seatModel.user_nickname;
        [self.qyParm_seatImageView qyFunc_setImageUserWithUrl:qyParm_seatModel.user_avatar];
    } else {
        self.qyParm_nicknameLabel.text = @"等待上麦";
        if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
            self.qyParm_seatImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_normal_lock")];
        } else {
            self.qyParm_seatImageView.image = [UIImage new];
        }
    }
    [self layoutSubviews];
}

- (NSString *)qyFunc_setHoney:(NSString *)honeyValue {
    CGFloat honey = [honeyValue floatValue];
    if(honey > 0){
        return [NSString stringWithFormat:@"%.0f",honey];
    }else{
        return @"0";
    }
}

- (NSString *)qyFunc_setBossHoney:(NSString *)honeyValue {
    CGFloat honey = [honeyValue intValue];
    if( honey >0 && honey <= 1000){
        return [NSString stringWithFormat:@"%.f",honey];
    }else if (honey > 1000){
        return [NSString stringWithFormat:@"%.2fk",honey/1000];;
    }
    else{
        return @"0";
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat avatarImageViewW = kScaleWidth(46);
    CGFloat avatarImageViewH = kScaleWidth(46);
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat decorationImageViewW = avatarImageViewW * scale;
    CGFloat decorationImageViewH = avatarImageViewH * scale;
    CGFloat decorationImageViewX = (self.width - decorationImageViewW) * 0.5;
    CGFloat decorationImageViewY = 0;
    self.qyParm_decorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
    
    self.defaultUserImg.size = CGSizeMake(kScaleWidth(46), kScaleWidth(46));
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
    
    CGFloat nameViewY = self.qyParm_decorationImageView.bottom-kScaleWidth(2);
    CGFloat nameViewH = kScaleWidth(18);
    
    CGSize size;
    if (self.tag == 7) {
        size = [self.qyParm_nicknameLabel.text boundingRectWithSize:CGSizeMake(self.width, nameViewH) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:kGlobelRegularFont(11)} context:nil].size;
    }else{
        size = [self.qyParm_nicknameLabel.text boundingRectWithSize:CGSizeMake(self.width, nameViewH) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:kGlobelRegularFont(9)} context:nil].size;
    }
    
    CGFloat nicknameLabelW = size.width;
    CGFloat numLableX = kScaleWidth(6);
    CGFloat numLableW = kScaleWidth(10);
    CGFloat numLableY = (nameViewH - numLableW)/2;
    
    if (self.tag == 7) {
        self.numLable.frame = CGRectMake(0, numLableY, 0, 0);
    }else{
        self.numLable.frame = CGRectMake(numLableX, numLableY, numLableW, numLableW);
    }
    
    CGFloat nicknameLabelX = self.numLable.right + kScaleWidth(3);
    CGFloat nameViewW = nicknameLabelX + nicknameLabelW + kScaleWidth(6);
    CGFloat nameViewX = (self.width - nameViewW) /2;
    
    if (nameViewW >= self.width){
        nameViewW = self.width;
        nameViewX = 0;
        nicknameLabelW = nameViewW - nicknameLabelX - kScaleWidth(3);
    }
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, 0, nicknameLabelW, nameViewH);
    self.nameView.frame = CGRectMake(nameViewX, nameViewY, nameViewW, nameViewH);
    
    self.qyParm_honeyView.origin = CGPointMake(self.qyParm_seatImageView.whc_maxX-kScaleWidth(6), self.qyParm_seatImageView.whc_y);
    
}

-(UIView *)nameView{
    if (!_nameView){
        _nameView = [[UIView alloc] init];
        _nameView.layer.borderWidth = kScaleWidth(0.5);
        _nameView.layer.borderColor = kColor(0xAA6402).CGColor;
        _nameView.backgroundColor = kRGBColor(0xFFFFFF, 0.64);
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



-(UIImageView *)defaultUserImg{
    if (!_defaultUserImg){
        _defaultUserImg = [[UIImageView alloc] init];
        _defaultUserImg.image = [UIImage imageNamed:@"sale_seat"];
        _defaultUserImg.frame = CGRectZero;
        [self addSubview:_defaultUserImg];

    }
    return _defaultUserImg;
}
-(UIImageView *)iconImg{
    if (!_iconImg){
        _iconImg = [[UIImageView alloc] init];
        _iconImg.image = [UIImage imageNamed:@"sale_paimai"];
        _iconImg.frame = CGRectZero;
        [self addSubview:_iconImg];
        [_iconImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.qyParm_decorationImageView);
            make.centerX.equalTo(self.qyParm_decorationImageView);
            make.height.offset(kScaleWidth(15));
            make.width.offset(kScaleWidth(29));
        }];
     }
    return _iconImg;
}


-(UIView *)intimacyView{
    if (!_intimacyView){
        _intimacyView = [[UIView alloc] init];
        [self addSubview:_intimacyView];
        [_intimacyView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self.defaultUserImg);
            make.height.offset(kScaleWidth(14));
            make.width.mas_greaterThanOrEqualTo(kScaleWidth(48));
            make.top.equalTo(self.defaultUserImg).offset(-kScaleWidth(7));
        }];
        
        UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"intimacy_bg"]];
        [_intimacyView addSubview:img];
        [img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(_intimacyView);
        }];
        
      
        
        [_intimacyView addSubview:self.intimacy];
        [self.intimacy mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.equalTo(_intimacyView);
            make.left.offset(kScaleWidth(6));
            make.right.offset(-kScaleWidth(6));
        }];
     }
    return _intimacyView;
}

-(UILabel *)intimacy{
    if (!_intimacy){
        _intimacy = [[UILabel alloc] init];
        _intimacy.textColor = [UIColor whiteColor];
        _intimacy.font = kGlobelMediumFont(8);
        _intimacy.textAlignment = NSTextAlignmentCenter;
    }
    return _intimacy;
}


-(UIView *)intimacyBossView{
    if (!_intimacyBossView){
        _intimacyBossView = [[UIView alloc] init];
        [self addSubview:_intimacyBossView];
        [_intimacyBossView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self.defaultUserImg);
            make.height.offset(kScaleWidth(14));
            make.width.mas_greaterThanOrEqualTo(kScaleWidth(48));
            make.bottom.equalTo(self.defaultUserImg).offset(4);
        }];
        
        UIImageView *img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"intimacy_boss_bg"]];
        [_intimacyBossView addSubview:img];
        [img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(_intimacyBossView);
        }];
        
        [_intimacyBossView addSubview:self.intimacyBoss];
        [self.intimacyBoss mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.equalTo(_intimacyBossView);
            make.left.offset(kScaleWidth(6));
            make.right.offset(-kScaleWidth(6));
        }];
     }
    return _intimacyBossView;
}

-(UILabel *)intimacyBoss{
    if (!_intimacyBoss){
        _intimacyBoss = [[UILabel alloc] init];
        _intimacyBoss.textColor = kColor(0x572900);
        _intimacyBoss.font = kGlobelMediumFont(12);
        _intimacyBoss.textAlignment = NSTextAlignmentCenter;
    }
    return _intimacyBoss;
}


@end

