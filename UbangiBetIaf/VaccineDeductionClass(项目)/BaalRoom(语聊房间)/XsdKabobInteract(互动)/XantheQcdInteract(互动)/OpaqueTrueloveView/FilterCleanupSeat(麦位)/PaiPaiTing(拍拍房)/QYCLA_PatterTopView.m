//
//  QYCLA_PatterTopView.m
//  QYPUCT
//
//  Created by panda on 14/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_PatterTopView.h"
#import "QYCLA_PatterResultView.h"
#import "QYCLA_PatterRelationView.h"
#import "PatterRelationModel.h"



@interface QYCLA_PatterTopView ()

@property (weak, nonatomic) IBOutlet UIButton *waitImg;
@property (weak, nonatomic) IBOutlet UIButton *starImg;
@property (weak, nonatomic) IBOutlet UIImageView *starBg;
@property (weak, nonatomic) IBOutlet UIButton *successImg;

//状态按钮
@property (weak, nonatomic) IBOutlet UIButton *startBtn;
@property (weak, nonatomic) IBOutlet UIView *timeView;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;

@property (weak, nonatomic) IBOutlet UIView *relationView;


@property (weak, nonatomic) IBOutlet UIView *userTimeView;
@property (weak, nonatomic) IBOutlet UILabel *userTimeLab;

@property (weak, nonatomic) IBOutlet UIView *endView;

@property (nonatomic,strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@property (nonatomic,strong) NSTimer *timer;
@property (nonatomic,assign) NSInteger duration;

//用来记录后台时间差异的时间戳
@property (nonatomic,assign) CGFloat timestamp;

@end

@implementation QYCLA_PatterTopView

-(void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self name:UIApplicationDidBecomeActiveNotification object:nil];
    [[NSNotificationCenter defaultCenter] removeObserver:self name:UIApplicationDidEnterBackgroundNotification object:nil];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self cancleTimeAction];
}
-(void)awakeFromNib{
    [super awakeFromNib];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(timeChange:) name:qyParm_MCORefreshPatterTimeNotification object:nil];
    //添加后台挂起的时间戳，任务计时器
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull notification) {
        if (![notification.object isKindOfClass:[UIApplication class]]){
            [self applicationDidBecomeActive];
        }
    }];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull notification) {
        if (![notification.object isKindOfClass:[UIApplication class]]){
            [self applicationDidEnterBackground];
        }
    }];
    
    _waitImg.titleLabel.font = kGlobelMediumFont(10);
    _starImg.titleLabel.font = kGlobelMediumFont(10);
    _successImg.titleLabel.font = kGlobelMediumFont(10);
    
 
    self.timeLab.font = kGlobelMediumFont(13);
    self.userTimeLab.font = kGlobelMediumFont(13);

    [self changeRoomStep:YZEVoiceRoomStepOne];
}
- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    
    self.qyParm_baseModel = qyParm_baseModel;
    
    self.duration = self.qyParm_baseModel.patted_count_down_duration.integerValue;
    
    //判断主持是否在线
    [self changeRoomStep:qyParm_baseModel.room_step];
    
    if (self.qyParm_baseModel.room_step != YZEVoiceRoomStepTwo){
        [self cancleTimeAction];
    }
}


//6562
- (NSString*)timeformatFromSeconds:(NSInteger)seconds{
    //format of minute
    NSString *str_minute = [NSString stringWithFormat:@"%02ld",seconds/60];
    //format of second
    NSString *str_second = [NSString stringWithFormat:@"%02ld",seconds%60];
    //format of time
    NSString *format_time =[NSString stringWithFormat:@"%@:%@",str_minute,str_second];
    return format_time;
}

-(BOOL)isOnHostAndOnSeat:(QYCLA_VoiceRoomBaseModel *)baseModel{
    
    if (baseModel.is_onHost) {
        YZEVoiceRoomBaseRoomSeatModel * seatModel = baseModel.room_seat[0];
        if ([seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            return true;
        }else{
            return false;
        }
    }else{
        return false;
    }
}

-(void)changeRoomStep:(YZEVoiceRoomStep)room_step{
    
    self.waitImg.selected = false;
    self.starImg.selected = false;
    self.successImg.selected = false;
    self.starBg.hidden = true;
    
    self.startBtn.hidden = true;
    self.timeView.hidden = true;
    self.relationView.hidden = true;
    self.endView.hidden = true;
    self.userTimeView.hidden = true;

    if (room_step == YZEVoiceRoomStepTwo){
        //心动表白
        self.starImg.selected = true;
        self.starBg.hidden = false;
        self.timeView.hidden = false;
        self.relationView.hidden = false;
        
    }else if (room_step == YZEVoiceRoomStepThree){
        //约会成功
        self.successImg.selected = true;
        self.endView.hidden = false;
    }else{
        //等待缘分
        self.waitImg.selected = true;
        self.startBtn.hidden = false;
    }
    
    
    
    if (![self isOnHostAndOnSeat:self.qyParm_baseModel]){ //
      
        self.startBtn.hidden = true;
        self.timeView.hidden = true;
        self.relationView.hidden = true;
        self.endView.hidden = true;
        self.userTimeView.hidden = true;
        
        if (room_step == YZEVoiceRoomStepTwo){
            if (!self.qyParm_baseModel.is_onHost ){
                self.userTimeView.hidden = false;
            }
        }
    }
    
}


//开启派对
- (IBAction)startClick:(id)sender {
    
    //麦上用户大于等于2位才能开启
    NSMutableDictionary * dic = [NSMutableDictionary dictionary];
    dic[@"room_id"] = self.qyParm_baseModel.room_id;
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/patted_room/enterEachOtherExpress" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
            
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

//设置时间
- (IBAction)timeClick:(id)sender {
    
    kWeakSelf
    NSMutableDictionary * dic = [NSMutableDictionary dictionary];
    dic[@"room_id"] = self.qyParm_baseModel.room_id;
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/patted_room/addExpressCountDown" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary * dic = [NSDictionary dictionaryWithDictionary:responseObject[@"d"]];
        
        NSString *time = [NSString stringWithFormat:@"%@",dic[@"duration"]];
        weakSelf.qyParm_baseModel.patted_count_down_duration = time;
        weakSelf.duration = time.integerValue;
        weakSelf.timeLab.text = [self timeformatFromSeconds:self.duration];
        weakSelf.userTimeLab.text = [self timeformatFromSeconds:self.duration];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}
//心动表白结束
- (IBAction)relationClick:(id)sender {
    
    NSMutableDictionary * dic = [NSMutableDictionary dictionary];
    dic[@"room_id"] = self.qyParm_baseModel.room_id;
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/patted_room/pattedExpressToFinish" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

//设置关系结果
- (IBAction)endClick:(id)sender {
    
    kWeakSelf
    NSMutableDictionary * dic = [NSMutableDictionary dictionary];
    dic[@"room_id"] = self.qyParm_baseModel.room_id;
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/patted_room/getRoomIntimateRelationships" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        
        PatterRelationModel *model = [PatterRelationModel yy_modelWithDictionary:responseObject[@"d"]];
        QYCLA_PatterRelationView * view = [[QYCLA_PatterRelationView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
        view.roomId = weakSelf.qyParm_baseModel.room_id;
        view.model = model;
        [kWindow addSubview:view];
       
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];

    

}

#pragma mark 计时器相关的操作
-(void)timeChange:(NSNotification *)noti{
    //倒计时
    if (self.timer != nil) {
        [self.timer invalidate];
        self.timer = nil;
    }
    self.duration = self.qyParm_baseModel.patted_count_down_duration.integerValue;
    
   
    self.timer = [NSTimer scheduledTimerWithTimeInterval:1.0 target:self selector:@selector(qyFunc_timeAction) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
  
}

-(void)cancleTimeAction{
    if (self.timer != nil) {
        [self.timer invalidate];
        self.timer = nil;
        self.timeLab.text = @"00:00";
        self.userTimeLab.text = @"00:00";
        self.qyParm_baseModel.patted_count_down_duration = @"0";
    }
}
- (void)qyFunc_timeAction {
    
    self.duration -= 1.0;
    self.timeLab.text = [self timeformatFromSeconds:self.duration];
    self.userTimeLab.text = [self timeformatFromSeconds:self.duration];
    self.qyParm_baseModel.patted_count_down_duration = [NSString stringWithFormat:@"%ld",self.duration];
    if (self.duration <= 0){
        [self cancleTimeAction];
    }
}

- (void)applicationDidEnterBackground {
    self.timestamp = [NSDate date].timeIntervalSince1970;
    self.timer.fireDate = [NSDate distantFuture];
}
- (void)applicationDidBecomeActive {
    NSTimeInterval timeInterval = [NSDate date].timeIntervalSince1970- self.timestamp; //进行时间差计算操作
    self.timestamp = 0;
    NSTimeInterval ret = self.duration - timeInterval +1;
     if (ret > 0) {
        self.duration = ret;
        self.timer.fireDate = [NSDate date];
     } 
}

@end
