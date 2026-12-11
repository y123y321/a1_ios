//
//  SaleTopView.m
//  QYPUCT
//
//  Created by apple on 2024/10/28.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "SaleTopView.h"
#import "SaleRelationView.h"
#import "SaleResultView.h"
#import "SaleRelationModel.h"

@interface SaleTopView ()

//主持设置关系
@property (nonatomic,strong) UIImageView *relationImg;
//等待开启背景
@property (nonatomic,strong) UIImageView *startBg;
//等待开启
@property (nonatomic,strong) UILabel *startLab;
//添加时间
@property (nonatomic,strong) UIImageView *addTimeImg;
//结束连线
@property (nonatomic,strong) UIImageView *endOnlineImg;

//倒计时文本
@property (nonatomic,strong) UILabel *timeTitle;
//倒计时
@property (nonatomic,strong) UILabel *timeLab;


@property (nonatomic,strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@property (nonatomic,strong) NSTimer *timer;
@property (nonatomic,assign) NSInteger duration;
//用来记录后台时间差异的时间戳
@property (nonatomic,assign) CGFloat timestamp;
@property (nonatomic,strong)  SaleRelationView *relationView;
@end

@implementation SaleTopView

-(void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self name:UIApplicationDidBecomeActiveNotification object:nil];
    [[NSNotificationCenter defaultCenter] removeObserver:self name:UIApplicationDidEnterBackgroundNotification object:nil];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self cancleTimeAction];
}

- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        [self addNotification];
        [self changeRoomStep:YZEVoiceRoomStepOne model:nil];
    }
    return self;
}

-(void)addNotification{
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(timeChange:) name:qyParm_MCORefreshSaleTimeNotification object:nil];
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
}

//默认状态
-(void)changeRoomStep:(YZEVoiceRoomStep)room_step model:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    
    if (room_step == YZEVoiceRoomStepThree){
        
        self.relationImg.hidden = true;
        self.startLab.hidden = true;
        self.startBg.hidden = false;
        self.timeLab.hidden = false;
        self.timeTitle.hidden = false;
        
        //主持在线并且我是主持
        if ([self isHostOnSeat:qyParm_baseModel] && qyParm_baseModel.is_onHost){
            self.addTimeImg.hidden = false;
            self.endOnlineImg.hidden = false;
        }else{
            self.addTimeImg.hidden = true;
            self.endOnlineImg.hidden = true;
        }
        
    }else{
        
      
        if ([self isHostOnSeat:qyParm_baseModel] && [self isSalerOnSeat:qyParm_baseModel] && [self isSaler:qyParm_baseModel]){ 
            //主持并在线 拍卖者在线 并且当前者是拍卖者
             //开始设置关系并开启中
            self.relationImg.hidden = false;
            self.startLab.hidden = true;
            self.startBg.hidden = true;
        }else{
            //等待开启
            if (room_step == YZEVoiceRoomStepTwo){
                self.startLab.text = @"设置关系中...";
            }else{
                self.startLab.text = @"等待开启";
            }
            self.relationImg.hidden = true;
            self.startLab.hidden = false;
            self.startBg.hidden = false;
        }
     
        self.timeLab.hidden = true;
        self.timeTitle.hidden = true;
        self.addTimeImg.hidden = true;
        self.endOnlineImg.hidden = true;
    }
    
 
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    
    self.qyParm_baseModel = qyParm_baseModel;
    
    self.duration = self.qyParm_baseModel.biding_count_down_duration.integerValue;
    
    //更改状态
    [self changeRoomStep:qyParm_baseModel.room_step model:qyParm_baseModel];

    if (self.qyParm_baseModel.room_step != YZEVoiceRoomStepThree){
        [self cancleTimeAction];
    }
    
    
}

//主持是否在线
-(BOOL)isHostOnSeat:(QYCLA_VoiceRoomBaseModel *)baseModel{
    YZEVoiceRoomBaseRoomSeatModel * hostModel = baseModel.room_seat[0];
    if (hostModel.user_id.isNotBlank && ![hostModel.user_id isEqualToString:@"0"]) {
        return true;
    }else{
        return false;
    }
}
//
//拍卖者是否在线
-(BOOL)isSalerOnSeat:(QYCLA_VoiceRoomBaseModel *)baseModel{
    YZEVoiceRoomBaseRoomSeatModel * seatModel = baseModel.room_seat[7];
    if (seatModel.user_id.isNotBlank && ![seatModel.user_id isEqualToString:@"0"]) {
        return true;
    }else{
        return false;
    }
}
//自己是不是拍卖者
-(BOOL)isSaler:(QYCLA_VoiceRoomBaseModel *)baseModel{
    YZEVoiceRoomBaseRoomSeatModel * seatModel = baseModel.room_seat[7];
    if ([seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        return true;
    }else{
        return false;
    }
}
#pragma mark 懒加载
//主持的按钮
-(UIImageView *)relationImg{
    if (!_relationImg){
        _relationImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"start_relation"]];
        _relationImg.userInteractionEnabled = true;
        [self addSubview:_relationImg];
        [_relationImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.top.offset(kScaleWidth(12));
            make.width.offset(kScaleWidth(110));
            make.height.offset(kScaleWidth(37));
        }];
        [_relationImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [self requestData];
        }]];
    }
    return _relationImg;
}

-(void)requestData{
    kWeakObj(self)
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/biding_room/getBidingConfig" pamameters:@{@"room_id":self.qyParm_baseModel.room_id} qySucHandler:^(id  _Nonnull responseObject) {
        kStrongObj(self)
        
      
        SaleRelationModel * model = [SaleRelationModel yy_modelWithDictionary:responseObject[@"d"]];
        self.relationView.hidden = false;
        self.relationView.model = model;
        
     
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

-(SaleRelationView *)relationView{
    if (!_relationView){
        _relationView = [[SaleRelationView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight) roomId:self.qyParm_baseModel.room_id];
     
        [kWindow addSubview:_relationView];
    }
    return _relationView;
}
//普通用户
-(UIImageView *)startBg{
    if (!_startBg){
        _startBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"startbg"]];
        _startBg.userInteractionEnabled = true;
        [self addSubview:_startBg];
        [_startBg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.top.offset(kScaleWidth(12));
            make.width.offset(kScaleWidth(127));
            make.height.offset(kScaleWidth(42));
        }];
    }
    return _startBg;
}

-(UILabel *)startLab{
    if (!_startLab){
        _startLab = [[UILabel alloc] init];
        _startLab.text = @"等待开启"; //设置关系中...
        _startLab.textColor = kWhiteColor;
        _startLab.font = kGlobelMediumFont(14);
        _startLab.textAlignment = NSTextAlignmentCenter;
        [self.startBg addSubview:_startLab];
        [_startLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.startBg);
        }];
    }
    return _startLab;
}

-(UILabel *)timeTitle{
    if (!_timeTitle){
        _timeTitle = [[UILabel alloc] init];
        _timeTitle.text = @"倒计时";
        _timeTitle.textColor = kWhiteColor;
        _timeTitle.font = kGlobelMediumFont(10);
        _timeTitle.textAlignment = NSTextAlignmentCenter;
        [self.startBg addSubview:_timeTitle];
        [_timeTitle mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kScaleWidth(6));
            make.centerX.offset(0);
        }];
    }
    return _timeTitle;
}

-(UILabel *)timeLab{
    if (!_timeLab){
        _timeLab = [[UILabel alloc] init];
        _timeLab.text = @"00:00";
        _timeLab.textColor = kWhiteColor;
        _timeLab.font = kGlobelMediumFont(15);
        _timeLab.textAlignment = NSTextAlignmentCenter;
        [self.startBg addSubview:_timeLab];
        [_timeLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.timeTitle.mas_bottom).offset(kScaleWidth(2));
            make.centerX.offset(0);
        }];
    }
    return _timeLab;
}

-(UIImageView *)addTimeImg{
    if (!_addTimeImg){
        _addTimeImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"add_online_time"]];
        _addTimeImg.userInteractionEnabled = true;
        [self addSubview:_addTimeImg];
        [_addTimeImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.startBg.mas_bottom).offset(kScaleWidth(6));
            make.left.offset(0);
            make.height.offset(kScaleWidth(28));
            make.width.offset(kScaleWidth(88));
        }];
        
        [_addTimeImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            kWeakSelf
            [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/biding_room/addBidingCountDown" pamameters:@{@"room_id":self.qyParm_baseModel.room_id} qySucHandler:^(id  _Nonnull responseObject) {
                
            } qyFiaHandler:^(NSError * _Nonnull error) {
                
            }];
        }]];
    }
    return _addTimeImg;
}


-(UIImageView *)endOnlineImg{
    if (!_endOnlineImg){
        _endOnlineImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"end_online"]];
        _endOnlineImg.userInteractionEnabled = true;
        [self addSubview:_endOnlineImg];
        [_endOnlineImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.startBg.mas_bottom).offset(kScaleWidth(6));
            make.right.offset(0);
            make.height.offset(kScaleWidth(28));
            make.width.offset(kScaleWidth(88));
        }];
        [_endOnlineImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            
            kWeakSelf
            [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/biding_room/endBidingCountDown" pamameters:@{@"room_id":self.qyParm_baseModel.room_id} qySucHandler:^(id  _Nonnull responseObject) {
                
                [QYCLA_YZEGlobalTool qyFunc_clearSeatHoneyWithSeat_number:@"-1" room_id:weakSelf.qyParm_baseModel.room_id];
            } qyFiaHandler:^(NSError * _Nonnull error) {
                
            }];
            
          
        }]];
    }
    return _endOnlineImg;
}



#pragma mark 计时器相关的操作
-(void)timeChange:(NSNotification *)noti{
    //倒计时
    if (self.timer != nil) {
        [self.timer invalidate];
        self.timer = nil;
    }
    
    self.duration = self.qyParm_baseModel.biding_count_down_duration.integerValue;
    self.timer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(qyFunc_timeAction) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    
}

-(void)cancleTimeAction{
    if (self.timer != nil) {
        [self.timer invalidate];
        self.timer = nil;
        self.timeLab.text = @"00:00";
        self.qyParm_baseModel.biding_count_down_duration = @"0";
    }
}


- (void)qyFunc_timeAction {
    
    self.duration -= 1.0;
    self.timeLab.text = [self timeformatFromSeconds:self.duration];
    self.qyParm_baseModel.biding_count_down_duration = [NSString stringWithFormat:@"%ld",self.duration];
    if (self.duration <= 0){
        [self cancleTimeAction];
    }
}
//6562
- (NSString*)timeformatFromSeconds:(NSInteger)seconds{
    
    NSString * time = nil;
    if (seconds <60) {
        time = [NSString stringWithFormat:@"00:%02ld",seconds];
    }else if (seconds < 60 * 60){
        time = [NSString stringWithFormat:@"%02ld:%02ld",seconds/60,seconds%60];
    }else if (seconds < 60 * 60 * 60){
        NSString *str_hour = [NSString stringWithFormat:@"%02ld",seconds/3600];
        //format of minute
        NSString *str_minute = [NSString stringWithFormat:@"%02ld",seconds%3600/60];
        //format of second
        NSString *str_second = [NSString stringWithFormat:@"%02ld",seconds%60];
        //format of time
        time =[NSString stringWithFormat:@"%@:%@:%@",str_hour,str_minute,str_second];
    }
    return time;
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
