
#import "QYCLA_XZMusicRoomPushView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_XZTimeCountdown.h"
#import "QYCLA_GrabSingViewModel.h"
#import "QYCLA_VoiceRoomTool.h"

@interface QYCLA_XZMusicRoomPushView ()

@property (nonatomic, weak) UILabel *qyParm_contentLab;

@property (nonatomic, weak) UILabel *qyParm_timeLabel;

@property (nonatomic, weak) QYCLA_GradientButton *qyParm_rightBtn;


@property (nonatomic, strong) QYCLA_XZTimeCountdown *timer;

@property (nonatomic, assign) BOOL qyParm_isLive;


@property(nonatomic,assign)CGPoint qyParm_initialPoint;



@property(nonatomic,assign)CGPoint startPoint;



@property(nonatomic,assign)CGPoint qyParm_currtPoint;


@end

@implementation QYCLA_XZMusicRoomPushView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self eiliao_setUpView];
        [self setupLayer];
    }
    return self;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    
    UITouch *touchs = [touches anyObject];
    CGPoint startP = [touchs locationInView:self];
    self.startPoint = startP;
}
- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    UITouch *touc = [touches anyObject];
    CGPoint movePoint = [touc locationInView:self];
    self.qyParm_currtPoint = movePoint;
    
    if (self.qyParm_currtPoint.y > self.startPoint.y) {
        return;
    }
    CGFloat dy = self.qyParm_currtPoint.y - self.startPoint.y;
    CGPoint center = self.center;
    center.y += dy;
    self.center = center;
}
- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    if (self.qyParm_initialPoint.y/2.0 < self.center.y) {
        self.center = self.qyParm_initialPoint;
    }else{
        [UIView animateWithDuration:0.2 animations:^{
            [self setMj_y:- self.height - kStatusBarHeight];
        } completion:^(BOOL finished) {
            [self qyFunc_deallocView];
        }];
    }
}
- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    
}
- (void)qyFunc_deallocView {
    [self.timer stop];
    self.timer = nil;
    [self removeFromSuperview];
}
- (void)clickClose {
    [self qyFunc_deallocView];
}

- (void)clickLeft {
    [self hideView:false];
}

- (void)clickRight {
    [self hideView:true];
}

- (void)hideView:(BOOL)push {
    [UIView animateWithDuration:0.2 animations:^{
        [self setMj_y:- self.height - kStatusBarHeight];
        if (push) {
            [self pushPrivateVC];
        }
    } completion:^(BOOL finished) {
        [self qyFunc_deallocView];
    }];
}

- (void)setViewData:(NSDictionary *)data{
    
    self.qyParm_initialPoint = CGPointMake(kWidth/2, kStatusBarHeight+5+self.height/2);
    
    self.qyParm_contentLab.text = [NSString stringWithFormat:@"【%@】邀请你加入抢唱房组队",data[@"user_nickname"]];
    self.qyParm_canShow = true;
    [self.qyParm_rightBtn setTitle:@"同意" forState:UIControlStateNormal];
    MJWeakSelf;
    [self.timer StarTime:10 qyParm_timeCallBack:^(NSString * _Nonnull time) {
        weakSelf.qyParm_timeLabel.text = [NSString stringWithFormat:@"%@s后关闭",time];
        if (time.intValue == 0) {
            [weakSelf hideView:false];
        }
    } type:(XZTimeCountdownTimeTypeSS)];
}

- (void)setViewData2:(NSDictionary *)data{
    self.qyParm_initialPoint = CGPointMake(kWidth/2, kStatusBarHeight+5+self.height/2);
    self.qyParm_isLive = true;
    self.qyParm_contentLab.text = [NSString stringWithFormat:@"【%@】开播了，进去直播间看看吧",data[@"user_nickname"]];
    self.qyParm_canShow = true;
    MJWeakSelf;
    [self.qyParm_rightBtn setTitle:@"进入" forState:UIControlStateNormal];
    [self.timer StarTime:10 qyParm_timeCallBack:^(NSString * _Nonnull time) {
        weakSelf.qyParm_timeLabel.text = [NSString stringWithFormat:@"%@s后关闭",time];
        if (time.intValue == 0) {
            [weakSelf hideView:false];
        }
    } type:(XZTimeCountdownTimeTypeSS)];
}

- (void)eiliao_setUpView {
    UIButton *but = [[UIButton alloc]initWithFrame:CGRectMake(self.width - kMargin15 - kScaleWidth(11), kMargin15, kScaleWidth(11), kScaleWidth(11))];
    [but setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("order_push_close")] forState:UIControlStateNormal];

    [but addTarget:self action:@selector(clickClose) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:but];
    
    
    CGFloat btnY = self.height - kScaleWidth(25 + 32);
    
    UILabel *lab = [[UILabel alloc] initWithFrame:CGRectMake(kScaleWidth(6), kMargin16, self.width - kScaleWidth(6)*2, kMargin20)];
    lab.numberOfLines = 0;
    lab.font = kGlobelMediumFont(14);
    [self addSubview:lab];
    self.qyParm_contentLab = lab;
    
    UILabel *lab1 = [[UILabel alloc] initWithFrame:CGRectMake(kMargin16, lab.bottom + 5, self.width - kScaleWidth(6)*2, kMargin20)];
    lab1.numberOfLines = 0;
    lab1.textColor = kTitleColor999;
    lab1.font = kGlobelMediumFont(12);
    lab1.text = @"10s后关闭";
    [self addSubview:lab1];
    self.qyParm_timeLabel = lab1;
    
    
    UIButton *qyParm_leftBtn = [[UIButton alloc]initWithFrame:CGRectMake(kMargin16, lab1.bottom + 9 , kScaleWidth(106), kScaleWidth(32))];
    [qyParm_leftBtn setTitle:@"拒绝" forState:UIControlStateNormal];
    [qyParm_leftBtn.titleLabel setFont:kGlobelRegularFont(16)];
    [qyParm_leftBtn setTitleColor:kThemeColor2 forState:UIControlStateNormal];
    [qyParm_leftBtn addTarget:self action:@selector(clickLeft) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_leftBtn];
    kCornerViewBorderRadius(qyParm_leftBtn, kScaleWidth(16), 0.5, kThemeColor2);
    
    QYCLA_GradientButton *qyParm_rightBtn = [[QYCLA_GradientButton alloc]initWithFrame:CGRectMake(self.width - kMargin16 -kScaleWidth(206), lab1.bottom + 9, kScaleWidth(206), kScaleWidth(32))];
    [qyParm_rightBtn setTitle:@"同意" forState:UIControlStateNormal];
    [qyParm_rightBtn.titleLabel setFont:kGlobelRegularFont(16)];
    [qyParm_rightBtn setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    [qyParm_rightBtn addTarget:self action:@selector(clickRight) forControlEvents:UIControlEventTouchUpInside];
    qyParm_rightBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_rightBtn.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [self addSubview:qyParm_rightBtn];
    kCornerViewBorderRadius(qyParm_rightBtn, kScaleWidth(16), 0, kColor(0x000000));
    self.qyParm_rightBtn = qyParm_rightBtn;
}
- (void)setupLayer {
    self.backgroundColor = [UIColor whiteColor];
    self.layer.shadowColor = [UIColor colorWithRed:0/255.0 green:0/255.0 blue:0/255.0 alpha:0.36].CGColor;
    self.layer.shadowOffset = CGSizeMake(0,5);
    self.layer.shadowOpacity = 1;
    self.layer.shadowRadius = 10;
    self.layer.cornerRadius = 9;
}

- (QYCLA_XZTimeCountdown *)timer{
    if (!_timer) {
        _timer = [[QYCLA_XZTimeCountdown alloc]init];
    }
    return _timer;
}


- (void)pushPrivateVC {
    
    if (JPSEInstance.qyParm_suspensionView != nil || JPSEInstance.qyParm_currentSuspensionId.isNotBlank) {
        [QYCLA_VoiceRoomTool  qyFunc_leaveRoomWithSuccessHandler:^{
            [self pushGame];
        }];
        return;
    }
    [self pushGame];
}

- (void)pushGame {
    if (self.qyParm_isLive) {
        NSString *room_id = self.qyParm_teamId;
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        }];
        return;
    }
    
    if (self.qyParm_isGame) {
        [QYCLA_GrabSingViewModel GoGameRoomId:self.qyParm_teamId InvitationCode:nil enter_type:kHMD("share") qySucHandler:^(NSArray * _Nonnull arrData) {

        }];
    }else{
        [QYCLA_GrabSingViewModel GoTeamRoomWithRoomId:self.qyParm_teamId type:(XZGrabSingTypeShare) qySucHandler:^(NSArray * _Nonnull arrData) {
            
        }];
    }
}



@end
