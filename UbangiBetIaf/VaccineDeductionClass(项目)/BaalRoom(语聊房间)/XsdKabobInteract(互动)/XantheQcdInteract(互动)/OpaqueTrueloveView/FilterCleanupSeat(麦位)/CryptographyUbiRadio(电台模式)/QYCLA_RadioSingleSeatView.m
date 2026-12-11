


#import "QYCLA_RadioSingleSeatView.h"
#import "QYCLA_SeatBaseHoneyView.h"

@interface QYCLA_RadioSingleSeatView ()
@property (nonatomic, weak) QYCLA_SeatBaseHoneyView *qyParm_honeyView;
@property (nonatomic, weak) UIImageView *qyParm_seatLevelImageView;
@end


@implementation QYCLA_RadioSingleSeatView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];

    self.qyParm_seatImageView.layer.cornerRadius = kScaleWidth(31);
    
    UIImageView *qyParm_seatLevelImageView = [[UIImageView alloc] init];
    [self insertSubview:qyParm_seatLevelImageView belowSubview:self.qyParm_decorationImageView];
    self.qyParm_seatLevelImageView = qyParm_seatLevelImageView;

    
    QYCLA_SeatBaseHoneyView *qyParm_honeyView = [[QYCLA_SeatBaseHoneyView alloc] init];
    qyParm_honeyView.qyParm_honeyImageView.backgroundColor = [UIColor clearColor];
    qyParm_honeyView.backgroundColor = kRGBColor(0x000000, 0.4);
    [self addSubview:qyParm_honeyView];
    self.qyParm_honeyView = qyParm_honeyView;
    
}

- (void)setTag:(NSInteger)tag {

    [super setTag:tag];
    
    NSInteger qyParm_num = tag % qyParm_MAX_LINE_COUNT;
    
    if (qyParm_num == 1) {
        
        self.qyParm_seatLevelImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("radio_seat_level_gold")];

        
    } else if (qyParm_num == 2) {
        
        self.qyParm_seatLevelImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("radio_seat_level_silver")];

        
    } else {
        
        self.qyParm_seatLevelImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("radio_seat_level_bronze")];

        
    }
    
}

- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    [super qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
   

    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {




        
        self.qyParm_nicknameLabel.text = qyParm_seatModel.user_nickname;

    } else {
      
        NSInteger qyParm_num = self.tag % qyParm_MAX_LINE_COUNT;
        
        if (qyParm_num == 1) {
            self.qyParm_nicknameLabel.text = @"黄金守护";
        } else if (qyParm_num == 2) {
            self.qyParm_nicknameLabel.text = @"白银守护";
        } else {
            self.qyParm_nicknameLabel.text = @"青铜守护";
        }
    }
    

    self.qyParm_honeyView.hidden = ![self.qyParm_room_heart_stat_open_flg isEqualToString:@"Y"];




    
    [self.qyParm_honeyView qyFunc_setHoney:qyParm_seatModel.room_seat_heart_value];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}



- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat seatLevelImageViewW = kScaleWidth(88);
    CGFloat seatLevelImageViewH = kScaleWidth(88);
    CGFloat seatLevelImageViewX = (self.width - seatLevelImageViewW) * 0.5;
    CGFloat seatLevelImageViewY = 0;
    self.qyParm_seatLevelImageView.frame = CGRectMake(seatLevelImageViewX, seatLevelImageViewY, seatLevelImageViewW, seatLevelImageViewH);
    
    CGFloat seatImageViewW = kScaleWidth(62);
    CGFloat seatImageViewH = kScaleWidth(62);
    CGFloat seatImageViewX = (seatLevelImageViewW - seatImageViewW) * 0.5;
    CGFloat seatImageViewY = (seatLevelImageViewH - seatImageViewH) * 0.5;
    self.qyParm_seatImageView.frame = CGRectMake(seatImageViewX, seatImageViewY, seatImageViewW, seatImageViewH);
    
    self.qyParm_countDownLabel.frame = self.qyParm_seatImageView.bounds;
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat decorationImageViewW = seatImageViewW * scale;
    CGFloat decorationImageViewH = seatImageViewH * scale;
    CGFloat decorationImageViewX = (self.width - decorationImageViewW) * 0.5;
    CGFloat decorationImageViewY = seatLevelImageViewY + (seatLevelImageViewH - decorationImageViewW) * 0.5;
    self.qyParm_decorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
    
    
 
    self.qyParm_rippleView.frame = self.qyParm_seatLevelImageView.frame;
    
    
    CGFloat animatedImageViewW = self.qyParm_seatImageView.width * 1.1;
    CGFloat animatedImageViewH = self.qyParm_seatImageView.height * 1.1;
    CGFloat animatedImageViewX = self.qyParm_seatImageView.left + (self.qyParm_seatImageView.width - animatedImageViewW) * 0.5;
    CGFloat animatedImageViewY = self.qyParm_seatImageView.top + (self.qyParm_seatImageView.height - animatedImageViewH) * 0.5;
    self.animatedImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    CGFloat micClosedImageViewW = kScaleWidth(15);
    CGFloat micClosedImageViewH = kScaleWidth(15);
    CGFloat micClosedImageViewX = self.qyParm_seatImageView.right - micClosedImageViewW;
    CGFloat micClosedImageViewY = seatImageViewY;
    self.qyParm_micClosedImageView.frame = CGRectMake(micClosedImageViewX, micClosedImageViewY, micClosedImageViewW, micClosedImageViewH);
    
    CGFloat nicknameLabelX = 0;
    CGFloat nicknameLabelY = self.qyParm_seatImageView.bottom + kScaleWidth(8);
    CGFloat nicknameLabelW = self.width - nicknameLabelX * 2;
    CGFloat nicknameLabelH = kScaleWidth(14);
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    
    self.qyParm_honeyView.origin = CGPointMake(self.qyParm_seatImageView.whc_maxX-kScaleWidth(18), self.qyParm_seatImageView.whc_y);

    
    
}


@end
