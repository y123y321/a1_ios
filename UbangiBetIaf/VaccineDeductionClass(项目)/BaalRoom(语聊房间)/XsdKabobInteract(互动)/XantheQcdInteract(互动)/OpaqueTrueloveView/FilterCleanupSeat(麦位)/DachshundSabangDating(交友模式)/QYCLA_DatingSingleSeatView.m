
#import "QYCLA_DatingSingleSeatView.h"
#import "QYCLA_SeatBaseHoneyView.h"
@interface QYCLA_DatingSingleSeatView ()
@property (nonatomic, weak) QYCLA_SeatBaseHoneyView *qyParm_honeyView;
@end

@implementation QYCLA_DatingSingleSeatView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    
    QYCLA_SeatBaseHoneyView *qyParm_honeyView = [[QYCLA_SeatBaseHoneyView alloc] init];
    [self addSubview:qyParm_honeyView];
    self.qyParm_honeyView = qyParm_honeyView;
    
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




        
        if (qyParm_seatModel.room_step == YZEVoiceRoomStepOne) {
            self.qyParm_nicknameLabel.text = qyParm_seatModel.user_nickname;
        } else if (qyParm_seatModel.room_step == YZEVoiceRoomStepTwo) {
            
            if (![qyParm_seatModel.room_seat_like_number isEqualToString:@"0"] &&  qyParm_seatModel.room_seat_like_number.isNotBlank) {



                
                
                if (qyParm_seatModel.is_onHost == YES) {
                    
                    self.qyParm_nicknameLabel.text = [NSString stringWithFormat:@"选择%@号", qyParm_seatModel.room_seat_like_number];;
                    
                } else if (qyParm_seatModel.is_onSeat == YES) {
                    
                    if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                        
                        self.qyParm_nicknameLabel.text = [NSString stringWithFormat:@"选择%@号", qyParm_seatModel.room_seat_like_number];;
                        
                    } else {
                        self.qyParm_nicknameLabel.text = @"已选";
                    }
                } else {
                    self.qyParm_nicknameLabel.text = @"已选";
                }
                
            } else {
                self.qyParm_nicknameLabel.text = @"选择中";
            }
            
        } else if (qyParm_seatModel.room_step == YZEVoiceRoomStepThree) {
                   
              if (![qyParm_seatModel.room_seat_like_number isEqualToString:@"0"] &&  qyParm_seatModel.room_seat_like_number.isNotBlank) {



                  
                  
                 self.qyParm_nicknameLabel.text = [NSString stringWithFormat:@"选择%@号", qyParm_seatModel.room_seat_like_number];;
                  
              } else {
                  self.qyParm_nicknameLabel.text = @"未选";
              }      
        }
        
    
        
        
        if (qyParm_seatModel.room_friend_hat_info != nil) {
            
            
            NSInteger qyParm_num = self.tag % qyParm_MAX_LINE_COUNT;
            
            if (qyParm_num == 1 || qyParm_num == 2) {
         
                if ([qyParm_seatModel.room_friend_hat_info.female_hat_seat_number isEqualToString:qyParm_seatModel.room_seat_number]) {
                    
                    UIImage *image = [QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:@"dating_female_decoration_%@", qyParm_seatModel.room_friend_hat_info.female_hat_flg]];
                    
                    if (image) {
                        self.qyParm_decorationImageView.image = image;
                        self.qyParm_decorationImageView.hidden = NO;
                    } else {
                        self.qyParm_decorationImageView.hidden = [qyParm_seatModel.user_avatar_frame integerValue] <= 0;
                        
                        if ([qyParm_seatModel.user_avatar_frame integerValue] > 0) {
                            [self.qyParm_decorationImageView qyFunc_setImageWithUrl:qyParm_seatModel.user_frame_source];
                            
                        }
                    }
                    
                    
                } else {
                    
                    self.qyParm_decorationImageView.hidden = [qyParm_seatModel.user_avatar_frame integerValue] <= 0;
                    
                    if ([qyParm_seatModel.user_avatar_frame integerValue] > 0) {
                        [self.qyParm_decorationImageView qyFunc_setImageWithUrl:qyParm_seatModel.user_frame_source];
                    }
                    
                }
            } else {
              
                if ([qyParm_seatModel.room_friend_hat_info.male_hat_seat_number isEqualToString:qyParm_seatModel.room_seat_number]) {
                    
                    UIImage *image = [QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:@"dating_male_decoration_%@", qyParm_seatModel.room_friend_hat_info.male_hat_flg]];
                    
                    if (image) {
                        self.qyParm_decorationImageView.image = image;
                        self.qyParm_decorationImageView.hidden = NO;
                    } else {
                        self.qyParm_decorationImageView.hidden = [qyParm_seatModel.user_avatar_frame integerValue] <= 0;
                        
                        if ([qyParm_seatModel.user_avatar_frame integerValue] > 0) {
                            [self.qyParm_decorationImageView qyFunc_setImageWithUrl:qyParm_seatModel.user_frame_source];
                        }
                    }
                    
                    
                } else {
                    
                    self.qyParm_decorationImageView.hidden = [qyParm_seatModel.user_avatar_frame integerValue] <= 0;
                    
                    if ([qyParm_seatModel.user_avatar_frame integerValue] > 0) {
                        [self.qyParm_decorationImageView qyFunc_setImageWithUrl:qyParm_seatModel.user_frame_source];
                    }
                    
                }
            }
            
        } else {
            
            self.qyParm_decorationImageView.hidden = [qyParm_seatModel.user_avatar_frame integerValue] <= 0;
            
            if ([qyParm_seatModel.user_avatar_frame integerValue] > 0) {
                [self.qyParm_decorationImageView qyFunc_setImageWithUrl:qyParm_seatModel.user_frame_source];
            }
            
        }
    } else {
        
        
        self.qyParm_decorationImageView.hidden = YES;
        
        self.qyParm_nicknameLabel.text = [NSString stringWithFormat:@"%ld麦", self.tag];

        
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    self.qyParm_honeyView.origin = CGPointMake(self.qyParm_seatImageView.whc_maxX-kScaleWidth(14), self.qyParm_seatImageView.whc_y);

}

@end
