
#import "QYCLA_NormalBossSingeSeatView.h"

@interface QYCLA_NormalBossSingeSeatView ()

@property (nonatomic, weak) SDAnimatedImageView *qyParm_shineImageView;
@end

@implementation QYCLA_NormalBossSingeSeatView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    SDAnimatedImage *image = [SDAnimatedImage imageNamed:[kHMD("room_boss_seat_shine")qyFunc_AppendGif]];

    
    SDAnimatedImageView *qyParm_shineImageView = [[SDAnimatedImageView alloc] initWithImage:image];
    [self.qyParm_seatImageView insertSubview:qyParm_shineImageView aboveSubview:self.qyParm_countDownLabel];
    self.qyParm_shineImageView = qyParm_shineImageView;
}

- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    [super qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    
     if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {
        [self.qyParm_seatImageView qyFunc_setImageWithUrl:qyParm_seatModel.user_avatar placeholder:[QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_gold")]];
         self.qyParm_shineImageView.hidden = YES;
         self.qyParm_boosLabel.hidden = YES;

     } else {
  
         if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
             self.qyParm_seatImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_gold_lock")];
             self.qyParm_shineImageView.hidden = YES;
             self.qyParm_boosLabel.hidden = true;
         } else {
             self.qyParm_seatImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_gold")];
             self.qyParm_shineImageView.hidden = NO;
             self.qyParm_boosLabel.hidden = false;
         }
         
     }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_shineImageView.frame = self.qyParm_seatImageView.bounds;
    
}

@end
