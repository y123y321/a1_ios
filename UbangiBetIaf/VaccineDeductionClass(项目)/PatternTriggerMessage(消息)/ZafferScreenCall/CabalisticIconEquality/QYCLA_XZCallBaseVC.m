
#import "QYCLA_XZCallBaseVC.h"
#import "QYCLA_XZVioceCallView.h"
#import <ZegoExpressEngine/ZegoExpressEngine.h>
#import "QYCLA_CallViewModel.h"
#import <AudioToolbox/AudioToolbox.h>
#import "WHC_AutoLayout.h"
#import "QYCLA_BaseGiftMaskView.h"

@interface QYCLA_XZCallBaseVC ()<ZegoEventHandler>

@property (strong, nonatomic) UIImageView *qyParm_backImgView;
@property (strong, nonatomic) UILabel *qyParm_timeLab;
@property (nonatomic, weak) QYCLA_BaseGiftMaskView *giftView2;

@property (strong, nonatomic) QYCLA_XZVioceCallView *qyParm_callView;

@property (copy, nonatomic) NSString *qyParm_publishStreamID;
@property (copy, nonatomic) NSString *qyParm_playStreamID;
@property (copy, nonatomic) NSString *roomId;

@property (assign, nonatomic) BOOL qyParm_isStop;
@property (assign, nonatomic) BOOL qyParm_isTurn;

@property (strong, nonatomic) YYTimer *qyParm_callTimer;

@property (assign, nonatomic) int qyParm_callDuration;

@property (assign, nonatomic) int qyParm_timeOutDur;

@property (assign, nonatomic) int qyParm_heartbeatDur;

@property (nonatomic, strong) ZegoAudioEffectPlayer *qyParm_audioEffectPlayer;


@end

@implementation QYCLA_XZCallBaseVC

- (void)viewDidLoad {
    [super viewDidLoad];
    JPSEInstance.inVoice = true;
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;

    [self setupUI];
    
    [self initDataSource];
    [self initZego];
    [self playSound];
    [self qyParm_callTimer];
    self.gk_navigationBar.hidden = YES;
    self.gk_interactivePopDisabled = true;

}
-(void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
}
- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    
    if (JPSEInstance.qyParm_suspensionView != nil) {
        JPSEInstance.qyParm_suspensionView = nil;
    }
    
}

- (void)setupUI {
    
    _qyParm_backImgView = [[UIImageView alloc] init];
    _qyParm_backImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.view insertSubview:_qyParm_backImgView atIndex:0];
    
    
    [_qyParm_backImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    UIView *qyParm_bgView = [[UIView alloc] init];
    qyParm_bgView.backgroundColor = kRGBColor(0x292B31, 0.95);
    [_qyParm_backImgView addSubview:qyParm_bgView];
    
    [qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    [self.qyParm_callView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(kHMD("voice_min_icon")) forState:UIControlStateNormal];

    [self.view addSubview:but];
    MJWeakSelf
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [JPSEInstance popViewController:weakSelf];
    }];
    
    but.whc_LeftSpace(kScaleWidth(25)).whc_TopSpace(kScaleWidth(35));
    
    UIButton *but2 = [UIButton new];
    [but2 setImage:kIMAGEMake(kHMD("voice_right_gift_icon")) forState:UIControlStateNormal];

    [self.view addSubview:but2];
    [but2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        weakSelf.giftView2.user_id = weakSelf.qyParm_userModel.user_id;
        [weakSelf.giftView2 qyFunc_recieveUserWithUser_avatar:weakSelf.qyParm_userModel.user_avatar user_nickname:weakSelf.qyParm_userModel.user_nickname];
        [weakSelf.giftView2 qyFunc_showView];
    }];
    
    but2.whc_RightSpace(kScaleWidth(18)).whc_BottomSpace(kScaleWidth(200));

}

- (void)initDataSource {
    [self.qyParm_backImgView qyFunc_setImageWithUrl:self.qyParm_userModel.user_avatar];
}

- (void)initZego {
    
    MJWeakSelf
    QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    _roomId = kstrForMat(kHMD("voice_"), self.qyParm_match_call_id);

    _qyParm_publishStreamID = [NSString stringWithFormat:@"voice_%@_%@",self.qyParm_match_call_id,qyParm_userModel.user_id];
    _qyParm_playStreamID = [NSString stringWithFormat:@"voice_%@_%@",self.qyParm_match_call_id,self.qyParm_userModel.user_id];
    
    kLog(@"自己的流ID:%@ --- 拉流ID:%@ --- 房间ID:%@",_qyParm_publishStreamID,_qyParm_playStreamID,_roomId);
    
    
    QYCLA_UserModel *userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    int zego_app_id = userModel.zego_app_id;
    NSString *zego_app_sign = userModel.zego_new_app_sign;
    NSString *zego_domain = userModel.zego_domain;
    
    
    ZegoUser *user = [ZegoUser userWithUserID:userModel.user_id];
    [[ZegoExpressEngine sharedEngine] loginRoom:_roomId user:user];
    [[ZegoExpressEngine sharedEngine] startSoundLevelMonitor:2000];
    [[ZegoExpressEngine sharedEngine] setAudioRouteToSpeaker:false];
    
    [[ZegoExpressEngine sharedEngine] setEventHandler:nil];
    [[ZegoExpressEngine sharedEngine] setEventHandler:self];
    
    self.qyParm_audioEffectPlayer = [[ZegoExpressEngine sharedEngine] createAudioEffectPlayer];
    
    
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_XZVideoTurnAnswering toHandler:^(NSDictionary *routerParameters) {
        if (weakSelf.qyParm_isTurn) {
            [weakSelf callRefuseType:(XZHangupTypeAnswerHangUp)];
        } else {
            [weakSelf zdGd];
        }
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_XZVideoAnswering toHandler:^(NSDictionary *routerParameters) {
        [weakSelf AnswerAction];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_XZVideoHangup toHandler:^(NSDictionary *routerParameters) {
        [weakSelf otherRefuse];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:@"muteSpeaker" toHandler:^(NSDictionary *routerParameters) {

        NSDictionary *parameters = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSNumber *value = parameters[@"type"];

        [[ZegoExpressEngine sharedEngine] muteMicrophone:value.boolValue];
        if (value.boolValue) {
            [[ZegoExpressEngine sharedEngine] stopPublishingStream];
        } else {
            
            ZegoPublisherConfig *confg = [ZegoPublisherConfig new];
            confg.roomID = weakSelf.roomId;
            [[ZegoExpressEngine sharedEngine] startPublishingStream:weakSelf.qyParm_publishStreamID config:confg channel:(ZegoPublishChannelMain)];
        }
        
    }];
    
    [QYCLA_MGJRouter registerURLPattern:@"BuiltInSpeaker" toHandler:^(NSDictionary *routerParameters) {

        NSDictionary *parameters = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSNumber *value = parameters[@"type"];

        [[ZegoExpressEngine sharedEngine] setAudioRouteToSpeaker:value.boolValue];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:@"gdAction" toHandler:^(NSDictionary *routerParameters) {

        [weakSelf jp_clickToClose];

    }];
    
    kAdd_Observer(qyParm_XZ_CALLANSWER, self, BegainCall, nil);
    kAdd_Observer(qyParm_XZ_START_TIMING, self, jth, nil);
}


- (void)playSound  {
    
    MJWeakSelf;
    NSString *bundlePath = [[NSBundle mainBundle] pathForResource:kHMD("QYCLA_SingMP3") ofType :@"bundle"];



    NSBundle *bundle = [NSBundle bundleWithPath:bundlePath];
    NSString *mp3_path = [bundle pathForResource:kHMD("call_wait") ofType:@"mp3"];




    ZegoAudioEffectPlayConfig *config = [[ZegoAudioEffectPlayConfig alloc] init];
    config.playCount = 0; 
    [self.qyParm_audioEffectPlayer start:0 path:mp3_path config:config];

}

- (void)hangupAtuo {
    [self callRefuseType:(XZHangupTypeAuto)];
    
}

- (void)zdGd {
    [self callRefuseType:(XZHangupTypeSelf)];
}
- (void)otherRefuse {
    [self callRefuseType:(XZHangupTypeRefuse)];
}


- (void)AnswerAction {
    MJWeakSelf;
    [XZCALLVM xz_AnswerCallId:self.qyParm_match_call_id qySucHandler:^(id  _Nonnull result) {
        
    }];
}

- (void)jth {
    [self.qyParm_audioEffectPlayer stopAll];
    ZegoPublisherConfig *confg = [ZegoPublisherConfig new];
    confg.roomID = self.roomId;
    [[ZegoExpressEngine sharedEngine] startPublishingStream:self.qyParm_publishStreamID config:confg channel:(ZegoPublishChannelMain)];
    
    ZegoPlayerConfig *confg1 = [ZegoPlayerConfig new];
    confg1.roomID = self.roomId;
    [[ZegoExpressEngine sharedEngine] startPlayingStream:self.qyParm_playStreamID config:confg1];
    _qyParm_isTurn = true;
    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);
}


- (void)BegainCall {
    MJWeakSelf;
    [XZCALLVM xz_CallBegainId:self.qyParm_match_call_id qySucHandler:^(id  _Nonnull result) {
        [weakSelf jth];
    }];
}

- (void)callRefuseType:(XZHangupType)type {
    MJWeakSelf;
    [XZCALLVM xz_RefuseCallId:self.qyParm_match_call_id RefuseType:type qySucHandler:^(id  _Nonnull result) {
        [weakSelf jp_clickToClose];
    }];
}

- (void)updateCallDuration {
    
    self.qyParm_heartbeatDur++;
    if (self.qyParm_heartbeatDur == 10) {
        self.qyParm_heartbeatDur = 0;
        [XZCALLVM xz_CallHeaderBeatId:self.qyParm_match_call_id isAfter:_qyParm_isTurn qySucHandler:nil];
    }
    
    if (!_qyParm_isTurn) {
        _qyParm_timeOutDur++;
        if (_qyParm_timeOutDur == 60 && self.callType == XZUserTypeSelf)[self hangupAtuo];
        return;
    }
    
    self.qyParm_callDuration += 1;
    
    [self.qyParm_callView setContentingTime:[QYCLA_YZEGlobalTool ChangeTime:@(self.qyParm_callDuration).stringValue]];
    
    int hour = self.qyParm_callDuration / 3600;
    int m = (self.qyParm_callDuration - hour * 3600) / 60;
    int s = self.qyParm_callDuration - hour * 3600 - m * 60;
    
    NSString *time =[NSString stringWithFormat:
                     @"00:%.2i", s];

    if (hour > 0) {
        time= [NSString stringWithFormat:
               @"%.2i:%.2i:%.2i", hour, m, s];

    } else if(m > 0) {
        time = [NSString stringWithFormat:
                @"%.2i:%.2i", m, s];

    } else {
    }

    [self.qyParm_callView setContentingTime: time];
    self.qyParm_timeLab.text = time;
}

- (QYCLA_XZVioceCallView *)qyParm_callView {
    if (!_qyParm_callView) {
        _qyParm_callView = [[QYCLA_XZVioceCallView alloc] initWithCallUserType:(_qyParm_userType) qyParm_callType:_callType];
        _qyParm_callView.qyParm_userModel = self.qyParm_userModel;
        [self.view addSubview:_qyParm_callView];
        
    }
    return _qyParm_callView;
}

- (void)gd {
    _qyParm_isStop = true;
    [self.qyParm_callTimer invalidate];
    [self.qyParm_audioEffectPlayer stopAll];
    self.qyParm_callTimer = nil;
    [[ZegoExpressEngine sharedEngine] logoutRoom:self.roomId];
    [[ZegoExpressEngine sharedEngine] setEventHandler:nil];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        AudioServicesPlaySystemSound(1521);
    });
}


- (YYTimer *)qyParm_callTimer {
    if (!_qyParm_callTimer) {
        _qyParm_callTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(updateCallDuration) repeats:true];
    }
    return _qyParm_callTimer;
}

- (void)dealloc {
    [[ZegoExpressEngine sharedEngine] destroyAudioEffectPlayer:self.qyParm_audioEffectPlayer];
    kLog(@"通话页面吊销");
}

- (void)onRoomStateUpdate:(ZegoRoomState)state errorCode:(int)errorCode extendedData:(NSDictionary *)extendedData roomID:(NSString *)roomID {
    if (state == ZegoRoomStateConnected && errorCode == 0) {
        kLog(@"🚩 🚪 Login room success");
    }
}





- (void)onRemoteSoundLevelUpdate:(NSDictionary<NSString *, NSNumber *> *)soundLevels {
    kLog(@"说话的回调流---%@",soundLevels);
}




- (void)onCapturedSoundLevelUpdate:(NSNumber *)soundLevel {
    kLog(@"自己的回调流---%@",soundLevel);
    
    if (soundLevel.floatValue <= 0.000001) {
        return;
    }
}

- (UILabel *)qyParm_timeLab{
    if (!_qyParm_timeLab) {
        UILabel *lab1 = [UILabel new];
        lab1.font = kGlobelRegularFont(10);;
        lab1.textColor = kGreenColor;;
        lab1.text = @"等待接听";
        _qyParm_timeLab = lab1;
    }
    return _qyParm_timeLab;
}



- (BOOL)jp_isHideNavigationBar {
    return YES;
}

- (NSString *)jp_suspensionTitle {
    return self.qyParm_userModel.user_nickname;
}


- (void)jp_clickToClose {
    
    [self gd];
    
    if (JPSEInstance.qyParm_suspensionView != nil) {
        
        NSArray *array = self.navigationController.viewControllers;
        
        UIViewController *popVc = nil;
        
        for (NSInteger i = 0; i < array.count; i++) {
            UIViewController *vc = array[i];
            
            if ([vc isKindOfClass:[self class]]) {
                
                popVc = array[i - 1];
            }
        }
        
        if (popVc != nil) {
            [self.navigationController popToViewController:popVc animated:YES];
        } else {
            [self.navigationController popViewControllerAnimated:YES];
        }
        
    } else {
        [self.navigationController popViewControllerAnimated:YES];
    }
    JPSEInstance.inVoice = false;
    JPSEInstance.qyParm_suspensionView = nil;
    
}

- (void)jp_requestSuspensionLogoImageWithLogoView:(UIImageView *)qyParm_logoView {
    UIView *mainView = qyParm_logoView.superview;
    [mainView removeFromSuperview];
    UIView *view = [UIView new];
    view.backgroundColor = [UIColor whiteColor];
    view.layer.cornerRadius = 12;
    [mainView addSubview:view];
    [view whc_AutoSize:8 top:8 right:8 bottom:8];
    
    UIImageView *img = [UIImageView new];
    [img qyFunc_setImageWithUrl:self.qyParm_userModel.user_avatar];
    [view addSubview:img];
    img.whc_CenterX(0).whc_TopSpace(6).whc_Size(32, 32);
    img.layer.cornerRadius = 16;
    img.layer.masksToBounds = true;
    UIImageView *img2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("voice_minwindow_icon"))];

    [view addSubview:img2];

    self.qyParm_timeLab = nil;
    [view addSubview:self.qyParm_timeLab];
    self.qyParm_timeLab.whc_CenterX(10).whc_TopSpaceToView(5, img);
    img2.whc_CenterYToView(0, self.qyParm_timeLab).whc_RightSpaceToView(3, self.qyParm_timeLab);
    
    
}

- (void)jp_remoteVoiceSwitchWithVoiceButton:(UIButton *)qyParm_voiceButton {
    
    
    
}

- (void)jp_remoteVoiceSwitchOperationWithVoiceButton:(UIButton *)qyParm_voiceButton {
    
    
    
}



- (QYCLA_BaseGiftMaskView *)giftView2 {
    
    if (!_giftView2) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.qyParm_onlyShowPack = YES;
        [self.view addSubview:qyParm_giftView];
        kWeakObj(self);
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            kStrongObj(self);
        };
        _giftView2 = qyParm_giftView;
    }
    return _giftView2;
}


@end
