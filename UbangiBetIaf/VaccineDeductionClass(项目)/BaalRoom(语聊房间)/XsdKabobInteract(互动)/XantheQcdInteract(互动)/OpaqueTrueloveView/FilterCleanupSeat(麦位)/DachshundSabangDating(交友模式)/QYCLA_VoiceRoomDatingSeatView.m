
#define SEATVIEW_WIDTH kScaleWidth(72)
#define SEATVIEW_HEIGHT kScaleWidth(101)
#define INSET_LEFT_RIGHT kScaleWidth(5)
#define ITEM_LINE_SPACE kScaleWidth(0)



#import "QYCLA_VoiceRoomDatingSeatView.h"
#import "QYCLA_DatingSingleSeatView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_SeatInstructionBaseView.h"

#import "QYCLA_DatingStepView.h"

@interface QYCLA_VoiceRoomDatingSeatView ()<YZESingleSeatBaseViewDelegate, YZEDatingStepViewDelegate>
@property (nonatomic, weak) UIButton *qyParm_instructionButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_joinButton;
@property (nonatomic, weak) QYCLA_DatingStepView *qyParm_stepBackgroundImageView;
@property (nonatomic, assign) NSInteger qyParm_femailCount;
@property (nonatomic, assign) NSInteger qyParm_mailCount;
@property (nonatomic, assign) NSInteger qyParm_chooseCoupleTime;
@end

@implementation QYCLA_VoiceRoomDatingSeatView

- (void)qyFunc_addObservse {
    [super qyFunc_addObservse];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_countDown) name:qyParm_MCOVoiceRoomTimerNotification object:nil];
  
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    QYCLA_DatingStepView *qyParm_stepBackgroundImageView = [[QYCLA_DatingStepView alloc] init];
    qyParm_stepBackgroundImageView.delegate = self;
    [self addSubview:qyParm_stepBackgroundImageView];
    self.qyParm_stepBackgroundImageView = qyParm_stepBackgroundImageView;
    

    for (NSInteger i = 0; i < qyParm_MAX_SEAT_COUNT; i++) {
  
        QYCLA_DatingSingleSeatView *qyParm_seatView = [[QYCLA_DatingSingleSeatView alloc] init];
        qyParm_seatView.tag = i + 1;
        qyParm_seatView.delegate = self;
        [self addSubview:qyParm_seatView];
        
        [self.qyParm_seatArray addObject:qyParm_seatView];
    }
    
    
    UIButton *qyParm_instructionButton = [[UIButton alloc] init];
    [qyParm_instructionButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_dating_icon")] forState:UIControlStateNormal];

    [qyParm_instructionButton addTarget:self action:@selector(qyFunc_touchInstruction) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_instructionButton];
    self.qyParm_instructionButton = qyParm_instructionButton;
    
    QYCLA_GradientButton *qyParm_joinButton = [[QYCLA_GradientButton alloc] init];
    qyParm_joinButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    [qyParm_joinButton setTitleColor:kColor(0xFEFEFE) forState:UIControlStateNormal];
    qyParm_joinButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_joinButton addTarget:self action:@selector(qyFunc_touchJoin) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_joinButton];
    self.qyParm_joinButton = qyParm_joinButton;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
 
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    
    if (qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
    
        NSInteger stepTime = [self.qyParm_baseModel.room_step_duration integerValue];
        
        self.qyParm_chooseCoupleTime = stepTime;
        
        [self qyFunc_updateChooseCoupleButton];
    }
    
    [self.qyParm_stepBackgroundImageView qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    NSArray *seat = qyParm_baseModel.room_seat;
    
    self.qyParm_femailCount = 0;
    self.qyParm_mailCount = 0;
    
    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
 
     
        
        YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = seat[i+1];
        qyParm_seatModel.room_step = qyParm_baseModel.room_step;
        qyParm_seatModel.is_onHost = qyParm_baseModel.is_onHost;
        qyParm_seatModel.is_onSeat = qyParm_baseModel.is_onSeat;
        qyParm_seatModel.isBossSeat = NO;
        
        if (qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
            
            qyParm_seatModel.room_seat_like_number = @"0";




            qyParm_seatModel.room_seat_heart_value = @"0";




        }
        
        QYCLA_DatingSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
        
        
        if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {




            NSInteger qyParm_num = qyParm_seatView.tag % qyParm_MAX_LINE_COUNT;
            if (qyParm_num == 1 || qyParm_num == 2) {
                self.qyParm_femailCount++;
            } else {
                self.qyParm_mailCount++;
            }
        }
    }
    
    kLog(@"--女性人数%ld---男性人数%ld", self.qyParm_femailCount, self.qyParm_mailCount);
    
    if (qyParm_baseModel.is_onHost == NO && qyParm_baseModel.is_onSeat == NO) {

        if (qyParm_baseModel.is_applySeat == YES) {
            self.qyParm_joinButton.qyParm_gradientColorArrays = @[kRGBColor(0xFFFFFF, 0.1), kRGBColor(0xFFFFFF, 0.1)];
            [self.qyParm_joinButton setTitle:@"0人等待参与" forState:UIControlStateNormal];
        } else {
            self.qyParm_joinButton.qyParm_gradientColorArrays = @[kColor(0xEC008C), kColor(0xFC6767)];
            [self.qyParm_joinButton setTitle:@"我要参与" forState:UIControlStateNormal];
        }
        
    } else if (qyParm_baseModel.is_onHost == YES && qyParm_baseModel.is_onSeat == NO) {
        self.qyParm_joinButton.qyParm_gradientColorArrays = @[kRGBColor(0xFFFFFF, 0.1), kRGBColor(0xFFFFFF, 0.1)];
        [self.qyParm_joinButton setTitle:@"0人等待参与" forState:UIControlStateNormal];
    } else if (qyParm_baseModel.is_onHost == NO && qyParm_baseModel.is_onSeat == YES) {
        self.qyParm_joinButton.qyParm_gradientColorArrays = @[kRGBColor(0x000000, 0.1), kRGBColor(0x000000, 0.1)];
        [self.qyParm_joinButton setTitle:@"已参加" forState:UIControlStateNormal];
    }
    
    [self.qyParm_joinButton setNeedsDisplay];


    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)qyFunc_updateChooseCoupleInfoWithSeat_number:(NSString *)seat_number like_seat_number:(NSString *)like_seat_number {
    

    NSArray *seat = self.qyParm_baseModel.room_seat;
    
    NSInteger seatNumber = [seat_number integerValue];
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = seat[seatNumber];
    qyParm_seatModel.room_seat_like_number = like_seat_number;
    qyParm_seatModel.room_step = self.qyParm_baseModel.room_step;
    qyParm_seatModel.is_onHost = self.qyParm_baseModel.is_onHost;
    qyParm_seatModel.is_onSeat = self.qyParm_baseModel.is_onSeat;
    QYCLA_DatingSingleSeatView *qyParm_seatView = self.qyParm_seatArray[seatNumber - 1];
    
    
    [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
    
}

- (void)qyFunc_updateQueueCount:(NSString *)count {
    
    if (self.qyParm_baseModel.is_onHost == NO && self.qyParm_baseModel.is_onSeat == NO) {
        
        if (self.qyParm_baseModel.is_applySeat == YES) {
            [self.qyParm_joinButton setTitle:[NSString stringWithFormat:@"%@人等待参与", count] forState:UIControlStateNormal];
            self.qyParm_joinButton.qyParm_gradientColorArrays = @[kRGBColor(0xFFFFFF, 0.1), kRGBColor(0xFFFFFF, 0.1)];
        } else {
            self.qyParm_joinButton.qyParm_gradientColorArrays = @[kColor(0xEC008C), kColor(0xFC6767)];
            [self.qyParm_joinButton setTitle:@"我要参与" forState:UIControlStateNormal];
        }
    } else if (self.qyParm_baseModel.is_onHost == YES && self.qyParm_baseModel.is_onSeat == NO) {
        self.qyParm_joinButton.qyParm_gradientColorArrays = @[kRGBColor(0xFFFFFF, 0.1), kRGBColor(0xFFFFFF, 0.1)];
        [self.qyParm_joinButton setTitle:[NSString stringWithFormat:@"%@人等待参与", count] forState:UIControlStateNormal];
    }
    
    
    
    [self.qyParm_joinButton setNeedsDisplay];
}

- (void)qyFunc_touchInstruction {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_SeatInstructionBaseView *view = [[QYCLA_SeatInstructionBaseView alloc] initWithFrame:vc.view.bounds];
    view.qyParm_webUrl = [NSString stringWithFormat:@"%@%@?defenseSign=%@", YZEApiUrl, qyParm_MCOFriendInstructionPtotocol,[NSString getSignForUrlPath:[NSString stringWithFormat:@"/v2/%@",qyParm_MCOFriendInstructionPtotocol]]];
    
    [vc.view addSubview:view];

}
- (void)qyFunc_touchJoin {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    if (self.qyParm_baseModel.is_onHost == NO && self.qyParm_baseModel.is_onSeat == NO) {
        
        if ([qyParm_hostModel.user_id isEqualToString:@"0"] && qyParm_hostModel.user_id.isNotBlank) {
            [Toast showTipsViewWithString:@"主持不在哦~"];
        } else {
            
            if (self.qyParm_baseModel.is_applySeat == YES) {
                if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToCheckQuqueWithSeatView:)]) {
                    [self.delegate qyFunc_didTouchToCheckQuqueWithSeatView:self];
                }
            } else {
                if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                    [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:@""];
                }
            }
        }
        
        return;
    }
    
    if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
        if (self.qyParm_baseModel.is_onHost == YES && self.qyParm_baseModel.is_onSeat == NO) {
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToCheckQuqueWithSeatView:)]) {
                [self.delegate qyFunc_didTouchToCheckQuqueWithSeatView:self];
            }
        }
    } else if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
        
    } else if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
           
    }
    
}

- (void)qyFunc_didTouchSeatWithSingleSeatView:(QYCLA_SingleSeatBaseView *)singleSeatView {
    

    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;

    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = singleSeatView.qyParm_seatModel;
    
    QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {
        if ([qyParm_seatModel.user_id isEqualToString:userInfo.user_id]) {
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
                [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
            }
        } else {
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"user_id"] = qyParm_seatModel.user_id;
            if (self.qyParm_baseModel.is_onSeat == YES && self.qyParm_baseModel.is_onHost == NO && self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
                parameters[kHMD("room_seat_number")] = qyParm_seatModel.room_seat_number;
                parameters[kHMD("can_select")] = @(1);
            }
   
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToViewCardWithParameters:)]) {
                [self.delegate qyFunc_seatViewDidTouchToViewCardWithParameters:parameters];
                
            }
        }
        return;
    }
    
    if (self.qyParm_baseModel.is_onHost == NO && self.qyParm_baseModel.is_onSeat == NO) {
        
        if (![qyParm_hostModel.user_id isEqualToString:@"0"] && qyParm_hostModel.user_id.isNotBlank) {
           if (self.qyParm_baseModel.is_applySeat == YES) {
               if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToCheckQuqueWithSeatView:)]) {
                   [self.delegate qyFunc_didTouchToCheckQuqueWithSeatView:self];
               }
           } else {
               if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:)]) {
                   [self.delegate qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:@""];
               }
           }
        } else {
               [Toast showTipsViewWithString:@"主持不在哦~"];
        }
        return;
    } else  if (self.qyParm_baseModel.is_onHost == YES && self.qyParm_baseModel.is_onSeat == NO) {
          if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToCheckQuqueWithSeatView:)]) {
              [self.delegate qyFunc_didTouchToCheckQuqueWithSeatView:self];
          }
          return;
    }
    
    

    
    if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {

        
    } else if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
        
        
    } else if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
        
    }
}

- (void)qyFunc_didTouchToRestartWithStepView:(QYCLA_DatingStepView *)stepView {
    
    if (self.qyParm_baseModel.is_onHost == NO) {
        return;
    }
    kWeakObj(self);

    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"正在公布心动环节，\n是否重新开始？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
        kStrongObj(self);
        [self qyFunc_introduceRequest];
    }];

    
    
    
}

- (void)qyFunc_introduceRequest {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/restartFriendModel") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}

- (void)qyFunc_didTouchToChooseCoupleWithStepView:(QYCLA_DatingStepView *)stepView {
    
    if (self.qyParm_baseModel.is_onHost == NO) {
        return;
    }
    kWeakObj(self);

    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"正在自我介绍环节，\n是否进入下一环节？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
        kStrongObj(self);
        [self qyFunc_chooseCoupleRequest];
    }];

    
}

- (void)qyFunc_chooseCoupleRequest {
    
    kLog(@"--女性人数%ld---男性人数%ld", self.qyParm_femailCount, self.qyParm_mailCount);
    
    if (!(self.qyParm_femailCount >= 1 && self.qyParm_mailCount >= 1)) {
        [Toast showTipsViewWithString:@"需要男女各一人才能进入下一环节"];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/enterFriendSelect") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}

- (void)qyFunc_didTouchToShowResultWithStepView:(QYCLA_DatingStepView *)stepView {
    
    if (self.qyParm_baseModel.is_onHost == NO) {
        return;
    }
    
    kWeakObj(self);
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"正在心动选择环节，\n是否进入下一环节？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
        kStrongObj(self);
        [self qyFunc_resultRequest];
    }];

    
   
    
}

- (void)qyFunc_resultRequest {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



   
   [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/friendChangeToFinish") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

       
   } qyFiaHandler:^(NSError * _Nonnull error) {
       
   } showLoading:YES];
}

- (void)qyFunc_countDown {
    
    if (self.qyParm_baseModel.room_step != YZEVoiceRoomStepTwo) {
        return;
    }
    
    self.qyParm_chooseCoupleTime--;
    
    self.qyParm_baseModel.room_step_duration = @(self.qyParm_chooseCoupleTime).stringValue;
    
    if (self.qyParm_chooseCoupleTime < 0) {
        
        self.qyParm_chooseCoupleTime = 0;
        [self qyFunc_updateChooseCoupleButton];
    } else {
        [self qyFunc_updateChooseCoupleButton];
    }
}

- (void)qyFunc_updateChooseCoupleButton {
    
    [self.qyParm_stepBackgroundImageView qyFunc_updateChooseCoupleTime:self.qyParm_chooseCoupleTime];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat margin = 0;
    
    CGFloat stepBackgroundImageViewW = kScaleWidth(344);
    CGFloat stepBackgroundImageViewX = (self.width - stepBackgroundImageViewW) * 0.5;
    CGFloat stepBackgroundImageViewY = 0;
    CGFloat stepBackgroundImageViewH = kScaleWidth(23);
    self.qyParm_stepBackgroundImageView.frame = CGRectMake(stepBackgroundImageViewX, stepBackgroundImageViewY, stepBackgroundImageViewW, stepBackgroundImageViewH);
    
    
    CGFloat templeHeight = kScaleWidth(28);
    
    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        
        QYCLA_DatingSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        
        NSInteger currentLine = i % qyParm_MAX_LINE_COUNT;
        NSInteger currentColumn = i / qyParm_MAX_LINE_COUNT;
        CGFloat seatViewX;
        if (currentLine >= qyParm_MAX_LINE_COUNT / 2) {
            seatViewX = self.width - INSET_LEFT_RIGHT - (SEATVIEW_WIDTH + margin) * (qyParm_MAX_LINE_COUNT - currentLine);
        } else {
            seatViewX = INSET_LEFT_RIGHT + (SEATVIEW_WIDTH + margin) * currentLine;
        }
        
        
        CGFloat seatViewY = templeHeight + (SEATVIEW_HEIGHT + ITEM_LINE_SPACE) * currentColumn;
        CGFloat seatViewW = SEATVIEW_WIDTH;
        CGFloat seatViewH = SEATVIEW_HEIGHT;
        qyParm_seatView.frame = CGRectMake(seatViewX, seatViewY, seatViewW, seatViewH);

    }
    
    CGFloat iconImageViewW = kScaleWidth(95);
    CGFloat iconImageViewX = (self.width - iconImageViewW) * 0.5;
    CGFloat iconImageViewY = kScaleWidth(71);
    CGFloat iconImageViewH = kScaleWidth(114);
    self.qyParm_instructionButton.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    
    CGFloat joinButtonW = kScaleWidth(84);
    CGFloat joinButtonH = kScaleWidth(28);
    CGFloat joinButtonX = (self.width - joinButtonW) * 0.5;
    CGFloat joinButtonY = self.height - joinButtonH - kScaleWidth(1);
    self.qyParm_joinButton.frame = CGRectMake(joinButtonX, joinButtonY, joinButtonW, joinButtonH);
    [self.qyParm_joinButton qyFunc_cornerAllCornersWithCornerRadius:joinButtonH * 0.5];
    
}




@end
