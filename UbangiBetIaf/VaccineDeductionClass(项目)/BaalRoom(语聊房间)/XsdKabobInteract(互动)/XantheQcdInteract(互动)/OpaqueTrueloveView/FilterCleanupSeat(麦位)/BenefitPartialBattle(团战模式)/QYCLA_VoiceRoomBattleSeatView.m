
#define SEATVIEW_WIDTH kScaleWidth(72)
#define SEATVIEW_HEIGHT kScaleWidth(101)
#define INSET_LEFT_RIGHT kScaleWidth(20)
#define ITEM_LINE_SPACE kScaleWidth(0)

#import "QYCLA_VoiceRoomBattleSeatView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_SeatInstructionBaseView.h"

#import "QYCLA_BattleSingleSeatView.h"
#import "QYCLA_BattleStepView.h"


@interface QYCLA_VoiceRoomBattleSeatView ()<YZESingleSeatBaseViewDelegate, YZEBattleStepViewDelegate>
@property (nonatomic, weak) QYCLA_BattleStepView *qyParm_stepBackgroundImageView;
@property (nonatomic, weak) UIButton *qyParm_instructionButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_joinButton;
@property (nonatomic, weak) UIButton *qyParm_restartButton;
@property (nonatomic, assign) NSInteger qyParm_countDownTime;
@property (nonatomic, assign) NSInteger qyParm_redCount;
@property (nonatomic, assign) NSInteger qyParm_blueCount;
@end

@implementation QYCLA_VoiceRoomBattleSeatView

- (void)qyFunc_addObservse {
    [super qyFunc_addObservse];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_countDown) name:qyParm_MCOVoiceRoomTimerNotification object:nil];
  
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    QYCLA_BattleStepView *qyParm_stepBackgroundImageView = [[QYCLA_BattleStepView alloc] init];
    qyParm_stepBackgroundImageView.delegate = self;
    [self addSubview:qyParm_stepBackgroundImageView];
    self.qyParm_stepBackgroundImageView = qyParm_stepBackgroundImageView;
    
    for (NSInteger i = 0; i < qyParm_MAX_SEAT_COUNT; i++) {
           
           
           QYCLA_BattleSingleSeatView *qyParm_seatView = [[QYCLA_BattleSingleSeatView alloc] init];
           qyParm_seatView.tag = i + 1;
           qyParm_seatView.delegate = self;
           [self addSubview:qyParm_seatView];
           
           [self.qyParm_seatArray addObject:qyParm_seatView];
           
       }
    
    UIButton *qyParm_instructionButton = [[UIButton alloc] init];
    [qyParm_instructionButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_battle_icon")] forState:UIControlStateNormal];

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
    
    UIButton *qyParm_restartButton = [[UIButton alloc] init];
    qyParm_restartButton.titleLabel.font = kGlobelMediumFont(11);
    [qyParm_restartButton setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    [qyParm_restartButton addTarget:self action:@selector(qyFunc_restart) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_restartButton];
    self.qyParm_restartButton = qyParm_restartButton;
}


- (void)qyFunc_updateBattleValue:(YZEVoiceRoomBaseTeamBattleModel *)battleModel {
    
    YZEVoiceRoomBaseTeamBattleModel *model = self.qyParm_baseModel.room_team_battles_value;
    model.red_value = battleModel.red_value;
    model.blue_value = battleModel.blue_value;
    
    self.qyParm_baseModel.room_team_battles_value = model;
    
    [self.qyParm_stepBackgroundImageView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
}


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
 
    [super qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    self.qyParm_restartButton.hidden = !qyParm_baseModel.is_onHost;
   
    if (qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
    
        NSInteger stepTime = [self.qyParm_baseModel.room_step_duration integerValue];
        
        self.qyParm_countDownTime = stepTime;
        
        [self qyFunc_updateTime];
        
        if (qyParm_baseModel.is_onHost == YES) {
            [self.qyParm_restartButton setTitle:@"点击重新开始" forState:UIControlStateNormal];
            self.qyParm_restartButton.userInteractionEnabled = YES;
        } else {
            [self.qyParm_restartButton setTitle:@"PK进行中" forState:UIControlStateNormal];
            self.qyParm_restartButton.userInteractionEnabled = NO;
        }
        
        self.qyParm_restartButton.hidden = NO;
        

    } else if (qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
        
        NSInteger stepTime = [self.qyParm_baseModel.room_step_duration integerValue];
        
        self.qyParm_countDownTime = stepTime;
        
        [self qyFunc_updateTime];
        
        self.qyParm_restartButton.hidden = NO;
        [self.qyParm_restartButton setTitle:@"跳过惩罚时间" forState:UIControlStateNormal];
        
        self.qyParm_restartButton.userInteractionEnabled = YES;
        
    }  else {
        self.qyParm_restartButton.userInteractionEnabled = NO;
        self.qyParm_restartButton.hidden = YES;
    }
    
    

    NSArray *seat = qyParm_baseModel.room_seat;
    
    self.qyParm_redCount = 0;
    self.qyParm_blueCount = 0;
  
  
    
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
        
        QYCLA_BattleSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        [qyParm_seatView qyFunc_setSeatViewDataWithModel:qyParm_seatModel];
        
        if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {




            NSInteger qyParm_num = qyParm_seatView.tag % qyParm_MAX_LINE_COUNT;
            if (qyParm_num == 1 || qyParm_num == 2) {
               
                self.qyParm_redCount++;
            } else {
              
                self.qyParm_blueCount++;
            }
        }
    }

    [self.qyParm_stepBackgroundImageView qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    
    kLog(@"--红队人数%ld---蓝队人数%ld", self.qyParm_redCount, self.qyParm_blueCount);
    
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

- (void)qyFunc_didTouchSeatWithSingleSeatView:(nonnull QYCLA_SingleSeatBaseView *)singleSeatView {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;

     YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = singleSeatView.qyParm_seatModel;
     
     QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
     
     
     if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {



         
         if ([qyParm_seatModel.user_id isEqualToString:userInfo.user_id]) {
             if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToLeaveSeatWithSeatView:)]) {
                 [self.delegate qyFunc_didTouchToLeaveSeatWithSeatView:self];
             }
         } else {
             
             [self touchCardDelegate:qyParm_seatModel.user_id];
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
               if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToChooseBattleTeamWithSeatView:)]) {
                   [self.delegate qyFunc_didTouchToChooseBattleTeamWithSeatView:self];
                   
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
}


- (void)qyFunc_countDown {
    if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
            return;
    }
        
    self.qyParm_countDownTime--;
    
    self.qyParm_baseModel.room_step_duration = @(self.qyParm_countDownTime).stringValue;
    
    if (self.qyParm_countDownTime < 0) {
        
        self.qyParm_countDownTime = 0;
        [self qyFunc_updateTime];
    } else {
        [self qyFunc_updateTime];
    }
    
}

- (void)qyFunc_updateTime {
    
    [self.qyParm_stepBackgroundImageView qyFunc_updateTime:self.qyParm_countDownTime];
}

- (void)qyFunc_touchInstruction {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_SeatInstructionBaseView *view = [[QYCLA_SeatInstructionBaseView alloc] initWithFrame:vc.view.bounds];
    view.qyParm_webUrl = [NSString stringWithFormat:@"%@%@?defenseSign=%@", YZEApiUrl, qyParm_MCOBattleInstructionPtotocol,[NSString getSignForUrlPath:[NSString stringWithFormat:@"/v2/%@",qyParm_MCOBattleInstructionPtotocol]]];
    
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
                if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToChooseBattleTeamWithSeatView:)]) {
                    [self.delegate qyFunc_didTouchToChooseBattleTeamWithSeatView:self];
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

- (void)qyFunc_didTouchToStartBattleWithStepView:(QYCLA_BattleStepView *)stepView {
    if (self.qyParm_baseModel.is_onHost == NO) {
        return;
    
    
    }
    
    kLog(@"--红队人数%ld---蓝队人数%ld", self.qyParm_redCount, self.qyParm_blueCount);
    
    if (!(self.qyParm_redCount >= 1 && self.qyParm_blueCount >= 1)) {
        [Toast showTipsViewWithString:@"每个战队至少需要一个队员才可开启PK"];
        return;
    }

    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
     parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/startTeamBattlesStat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}

- (void)qyFunc_restart {
    
    if (self.qyParm_baseModel.is_onHost == NO) {
        return;
    }
    
    if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
        kWeakObj(self);
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"正在进行PK环节，是否重新开始？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            kStrongObj(self);
            [self restartRequest];
        }];
        
        
    } else if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
        kWeakObj(self);
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"正在惩罚环节，是否跳过？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            kStrongObj(self);
            [self restartRequest];
        }];

    }
}

- (void)restartRequest {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
     parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/restartTeamBattles") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
 
}






- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat margin = 0;
   
    CGFloat stepBackgroundImageViewW = self.width;
    CGFloat stepBackgroundImageViewX = (self.width - stepBackgroundImageViewW) * 0.5;
    CGFloat stepBackgroundImageViewY = 0;
    CGFloat stepBackgroundImageViewH = kScaleWidth(40);
    self.qyParm_stepBackgroundImageView.frame = CGRectMake(stepBackgroundImageViewX, stepBackgroundImageViewY, stepBackgroundImageViewW, stepBackgroundImageViewH);
    
    CGFloat restartButtonW = kScaleWidth(80);
    CGFloat restartButtonY = self.qyParm_stepBackgroundImageView.bottom;
    CGFloat restartButtonX = (self.width - restartButtonW) * 0.5;
    CGFloat restartButtonH = kScaleWidth(20);
    self.qyParm_restartButton.frame = CGRectMake(restartButtonX, restartButtonY, restartButtonW, restartButtonH);
    
    
    
    CGFloat templeHeight = kScaleWidth(45);
    
    for (NSInteger i = 0; i < self.qyParm_seatArray.count; i++) {
        
        QYCLA_BattleSingleSeatView *qyParm_seatView = self.qyParm_seatArray[i];
        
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
    
    CGFloat iconImageViewW = kScaleWidth(70);
    CGFloat iconImageViewX = (self.width - iconImageViewW) * 0.5;
    CGFloat iconImageViewY = kScaleWidth(85);
    CGFloat iconImageViewH = kScaleWidth(92);
    self.qyParm_instructionButton.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    
    CGFloat joinButtonW = kScaleWidth(84);
    CGFloat joinButtonH = kScaleWidth(28);
    CGFloat joinButtonX = (self.width - joinButtonW) * 0.5;
    CGFloat joinButtonY = self.height - joinButtonH;
    self.qyParm_joinButton.frame = CGRectMake(joinButtonX, joinButtonY, joinButtonW, joinButtonH);
    [self.qyParm_joinButton qyFunc_cornerAllCornersWithCornerRadius:joinButtonH * 0.5];
    
}






@end
