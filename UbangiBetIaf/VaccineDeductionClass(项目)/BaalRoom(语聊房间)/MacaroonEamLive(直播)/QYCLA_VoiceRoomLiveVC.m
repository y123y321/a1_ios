
#import "QYCLA_VoiceRoomLiveVC.h"

#import "QYCLA_CreateLiveRoomVC.h"

#import "QYCLA_EditAnnouncementController.h"
#import "QYCLA_AnnouncementAlertView.h"
#import "QYCLA_VoiceRoomFunctionView.h"

#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomWaitQueueView.h"
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_VoiceRoomFunctionMoreView.h"
#import "QYCLA_VoiceRoomSetWelcomeView.h"
#import "QYCLA_VoiceRoomMessageController.h"
#import "QYCLA_EnterRoomAnimationView.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_GifFaceView.h"
#import "QYCLA_VoiceRoomHitEggGetGiftView.h"
#import "QYCLA_VoiceRoomSeatContainerView.h"
#import "QYCLA_BattleChooseTeamView.h"
#import "QYCLA_BattleResultView.h"
#import "QYCLA_DatingFailureView.h"
#import "QYCLA_RadioChooseGuardTypeView.h"
#import "QYCLA_RadioBuyGuardView.h"
#import <ZegoExpressEngine/ZegoExpressEngine.h>
#import "QYCLA_VoiceRoomMusicTool.h"
#import "QYCLA_ActivityView.h"
#import "QYCLA_XZSvgaEenterRoomView.h"
#import "QYCLA_TitleOfNobilityBaseModel.h"
#import "LEEAlert.h"
#import "QYCLA_XZOrderPopView.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomRedBagAnimationView.h"
#import "QYCLA_XZTimeCountdown.h"
#import "QYCLA_VoiceRoomRedBagDetailView.h"
#import "JPGiftModel.h"
#import "QYCLA_JPGiftShowManager.h"
#import "QYCLA_XZFreeHeartView.h"
#import "QYCLA_HeatRankModel.h"
#import <POP.h>
#import "QYCLA_YCMenuView.h"

#import "QYCLA_LiveEndAllShowView.h"
#import "QYCLA_LiveBodyTopView.h"

#import "QYCLA_LiveEditTitleView.h"
#import "QYCLA_LiveEditBgView.h"
#import "QYCLA_LiveSeatRuleView.h"

#import "QYCLA_LiveRoomTopicDetailView.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_WOnSeatSvgaView.h"
#import "QYCLA_LiveEndShowView.h"
#import "QYCLA_JPTreasureShowManager.h"
#import "QYCLA_VoiceRoomMessageDragon.h"


@interface QYCLA_VoiceRoomLiveVC ()< YZEVoiceRoomFunctionViewDelegate, YZEVoiceRoomSeatContainerViewDelegate, YZEBattleChooseTeamViewDelegate, YZERadioChooseGuardTypeViewDelegate,UIPopoverPresentationControllerDelegate>


@property (nonatomic, strong) QYCLA_LiveRoomTopicDetailView *qyParm_headTopicView;

@property (nonatomic, weak) QYCLA_LiveBodyTopView *qyParm_headFuncView;
@property (nonatomic, strong) UIView *qyParm_startLiveView;
@property (nonatomic, weak) QYCLA_VoiceRoomFunctionView *qyParm_functionView;
@property (nonatomic, strong) QYCLA_VoiceRoomSeatContainerView *qyParm_seatContainerView;

@property (nonatomic, weak) QYCLA_VoiceRoomMessageController *messageVc;


@property (nonatomic, strong) QYCLA_EnterRoomAnimationView *qyParm_enterView;

@property (nonatomic, strong) QYCLA_VoiceRoomRedBagAnimationView *qyParm_redBagView;

@property (nonatomic, weak) QYCLA_GifFaceView *qyParm_faceView;
@property (nonatomic, weak) QYCLA_VoiceRoomHitEggGetGiftView *qyParm_eggGiftView;


//@property (nonatomic, weak) QYCLA_XZSvgaEenterRoomView *qyParm_goRoomView;

@property (nonatomic, weak) QYCLA_XZSvgaEenterRoomView *qyParm_jwCongratulationsView;

@property (nonatomic, weak) QYCLA_WOnSeatSvgaView *qyParm_btwOnseatAnimView;


@property(nonatomic, strong) UIButton *rightZhankaiBtn;
@property(nonatomic, strong) UIView *rightListView;

@property (nonatomic, weak) UIButton *qyParm_eggButton;
@property (nonatomic, strong) QYCLA_ActivityView *qyParm_activityView;
//茶会
@property (nonatomic, strong) SDAnimatedImageView * teamBtn;

@property (nonatomic, assign) BOOL qyParm_isConnected;


@property (nonatomic, strong) UILabel *qyParm_redBagCountLabel;
@property (nonatomic, strong) UILabel *qyParm_redBagTimeLabel;
@property (nonatomic, weak) UIImageView *qyParm_redBagBgImageView;
@property (nonatomic, strong) QYCLA_XZTimeCountdown *qyParm_redTimer;
@property (nonatomic, strong) YZEVoiceRoomBaseRedEnvelopeModel *qyParm_redBagModel;
@property (nonatomic, strong) NSMutableArray *qyParm_giftArr;

@property (nonatomic, strong) QYCLA_XZFreeHeartView *qyParm_heartView;
@property (nonatomic, strong) QYCLA_XZFreeHeartView *qyParm_fanstView;


@property (nonatomic, strong) QYCLA_YCMenuView *qyParm_menuView;



@property(nonatomic, copy) NSString *qyParm_pkHeight;

@property(nonatomic, copy) void (^qyParm_changePKY)(CGFloat);
@property(nonatomic, copy) NSString *qyParm_noticeHeight;
@property(nonatomic, copy) void (^allnoticeBlock)(CGFloat y);



@end

@implementation QYCLA_VoiceRoomLiveVC

- (void)qyFunc_viewWillAppear{
}

- (void)qyFunc_viewWillDisappear {
}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    [self qyFunc_setUpView];
    
    
    [self qyFunc_updateFounctionView];
    
    [self qyFunc_addNotification];
    [self qyFunc_addRouter];
    
    [self qyFunc_getActivityData];
    
}

- (void)qyFunc_getActivityData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;


    parameters[kHMD("show_turntable")] = @"N";


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/activity/list") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *d = [responseObject valueForKey:@"d"];
        NSArray *list = [d valueForKey:@"list"];
        if (list.count > 0) {
            self.qyParm_activityView.hidden = NO;
            [self.qyParm_activityView qyFunc_setActivityDataWithArray:list];
        } else {
            self.qyParm_activityView.hidden = YES;
            if ([self.qyParm_baseModel.egg_open_flg isEqualToString:@"Y"]) {
                self.qyParm_activityView.whc_Size(0, 0).whc_BottomSpaceToView(0,self.qyParm_eggButton);
            }else{
                self.qyParm_activityView.whc_Size(0, 0).whc_BottomSpaceToView(0,self.qyParm_redBagBgImageView);
            }
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    
}


//- (void)qyFunc_selfShowEnterAnimation {
//
//    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [[QYCLA_VoiceRoomBaseUserModel alloc] init];
//    qyParm_userModel.user_id = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
//    qyParm_userModel.user_avatar = [QYCLA_UserDefaults qyFunc_getUserModel].user_avatar;
//    qyParm_userModel.user_avatar_frame = [QYCLA_UserDefaults qyFunc_getUserModel].user_avatar_frame;
//    qyParm_userModel.user_charm_level = [QYCLA_UserDefaults qyFunc_getUserModel].user_charm_level;
//    qyParm_userModel.user_rich_level = [QYCLA_UserDefaults qyFunc_getUserModel].user_rich_level;
//    qyParm_userModel.user_nickname = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
//    qyParm_userModel.user_gender = [QYCLA_UserDefaults qyFunc_getUserModel].user_gender;
//    qyParm_userModel.user_birth = [QYCLA_UserDefaults qyFunc_getUserModel].user_birth;
//    qyParm_userModel.user_nobility_level =[QYCLA_UserDefaults qyFunc_getUserModel].user_nobility_level;
//    qyParm_userModel.user_radio_guard_top_flg = self.qyParm_baseModel.user_radio_guard_top_flg;
//    qyParm_userModel.user_mount_name = self.qyParm_baseModel.user.user_mount_name;
//    qyParm_userModel.user_mount = self.qyParm_baseModel.user.user_mount;
//    qyParm_userModel.user_mount_source = self.qyParm_baseModel.user.user_mount_source;
//    qyParm_userModel.user_entrance_effects_source = self.qyParm_baseModel.user.user_entrance_effects_source;
//
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//        [self qyFunc_showEnterAnimationWithUserModel:qyParm_userModel];
//    });
//}

- (void)qyFunc_addNotification {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateNotice:) name:qyParm_MCOUpdateNoticeSuccessNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterHostSeat:) name:qyParm_MCOEnterHostSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveHostSeat:) name:qyParm_MCOLeaveHostSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterNormalSeat:) name:qyParm_MCOEnterNoramlSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveNormalSeat:) name:qyParm_MCOLeaveNormalSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_changeNormalSeat:) name:qyParm_MCOChangeSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveRoom:) name:qyParm_MCOLeaveRoomNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_changeSeatMicStatus:) name:qyParm_MCOChangeSeatMicStatusNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(prohibitTalk:) name:qyParm_MCOProhibitTalkNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(joinFansteamNot:) name:qyParm_W_join_fans_not object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(fansGroupUpgradeNot:) name:qyParm_W_fans_group_upgrade_notify object:nil];

    
    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomSendGiftNotification toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        if ([[userInfo valueForKey:@"room_id"] intValue] != weakSelf.qyParm_baseModel.room_id.intValue) {
            return;
        }
        if ([userInfo valueForKey:kHMD("room_hot_value")]) {
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_XZRoomHotChangeNotification object:[userInfo valueForKey:kHMD("room_hot_value")]];
        }
        [weakSelf qyFunc_roomGiftMessage:userInfo];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomSendGiftNotification2 toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        if ([userInfo valueForKey:kHMD("room_hot_value")]) {

            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_XZRoomHotChangeNotification object:[userInfo valueForKey:kHMD("room_hot_value")]];

        }
        [weakSelf qyFunc_roomGiftMessage2:userInfo];
    }];

    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomBeInvited:) name:qyParm_MCORoomBeInvitedNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_userJoinRoom:) name:qyParm_MCOJoinRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_seatEmoticon:) name:qyParm_MCORoomSeatEmoticonNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_seatUserChangeInfo:) name:qyParm_MCOSeatUserChangeInfoNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_kickOutRoom:) name:qyParm_MCOKickOutRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_openOrCloseSeat:) name:qyParm_MCOOpenOrCloseSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_superGift:) name:qyParm_MCOVoiceRoomSuperGiftNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_showAnimateForGift:) name:qyParm_MCOVoiceRoomGameInfoGiftNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_seatCountDown:) name:qyParm_MCOVoiceRoomCountDownNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_clearSeatHoney:) name:qyParm_MCOVoiceRoomClearSeatHoneyNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_batchLeaveRoomSeat:) name:qyParm_MCOVoiceRoomBatchLevelRoomSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomNextStep:) name:qyParm_MCOVoiceRoomNextStepNotification object:nil];
    
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(XZ_jwShowView:) name:qyParm_XZKnighthoodNotification object:nil];
    
    
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(changgeVoice) name:kHMD("room_more_function_voice_changge") object:nil];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(changgeMic) name:kHMD("room_more_function_mic_changge") object:nil];


    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redBagComing:) name:qyParm_MCORoomRedBagComingMsgNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_showFullRedBag:) name:kHMD("YZERoomFullRedBagNotification") object:nil];

   
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_XZDemandPopExpression toHandler:^(NSDictionary *routerParameters) {
        [weakSelf qyFunc_showEmoticon];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_XZTipGift toHandler:^(NSDictionary *routerParameters) {
        [weakSelf showMenuView:@"点击可在背包内赠送小心心给麦上主播" showImage:[UIImage imageNamed:@"gift_pop_icon"] showView:weakSelf.qyParm_functionView.qyParm_giftButton qyParm_bgColor:[UIColor whiteColor] textColor:kColor(0x2b273a) menuH:kScaleWidth(38) radius:kScaleWidth(6) loginBlock:^{
            [weakSelf.qyParm_menuView dismiss];
        }];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [weakSelf.qyParm_menuView dismiss];
        });
        
    }];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_liveRoomEndLive:) name:qyParm_MCOLiveRoomEndLive object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_liveRoomStartLive:) name:qyParm_MCOLiveRoomStartLive object:nil];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_liveRoomNextTopic:) name:qyParm_MCOLiveRoomNextTopic object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_liveRoomSelectTopic:) name:qyParm_MCOLiveRoomSelectTopic object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_liveRoomChangeTopic:) name:qyParm_MCOLiveRoomChangeTopic object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_liveRoomRejectUpperSeat:) name:qyParm_MCOLiveRoomRejectUpperSeat object:nil];

    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_setHotAction:) name:qyParm_XZRoomHotChangeNotification object:nil];

    
    kAdd_Observer(@"jungle_star_gift", self, jungleStarGiftNotif:, nil);
    

    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomLiveEnd toHandler:^(NSDictionary *routerParameters) {
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/live/end") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
            
            NSDictionary *d = [responseObject valueForKey:@"d"];
            YZELiveDetailModel *qyParm_baseModel = [YZELiveDetailModel qyFunc_modelWithJson:d];
            qyParm_baseModel.room_owner_info = weakSelf.qyParm_baseModel.room_owner_info;
            QYCLA_LiveEndShowView *popView = [[QYCLA_LiveEndShowView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(323), kScaleWidth(382))];
            popView.qyParm_shareUrl = weakSelf.qyParm_baseModel.share.url;
            [popView setDataModel:qyParm_baseModel];
            [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:popView isClickClose:true];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }];

}





- (void)showMenuView:(NSString *)showStr showImage:(UIImage *)qyParm_img showView:(id)showView qyParm_bgColor:(UIColor *)qyParm_bgColor textColor:(UIColor *)texColor menuH:(CGFloat)menuH radius:(CGFloat)radius loginBlock:(void (^)(void))block{
    CGSize size = [showStr qyFunc_sizeWithFont:kGlobelRegularFont(10)];
    YCMenuAction *action1 = [YCMenuAction actionWithTitle:showStr image:nil handler:^(YCMenuAction *action) {
        if (block) {
            block();
        }
    }];
    
    action1.qyParm_defaultImg = qyParm_img;
    CGFloat width = size.width+kScaleWidth(15);
    if (qyParm_img) {
        width += kScaleWidth(25);
    }
    self.qyParm_menuView = [QYCLA_YCMenuView menuWithActions:@[action1] width:width relyonView:showView];
    self.qyParm_menuView.qyParm_menuColor = qyParm_bgColor;
    self.qyParm_menuView.qyParm_menuCellHeight = menuH;
    self.qyParm_menuView.qyParm_textFont = kGlobelRegularFont(10);
    self.qyParm_menuView.textColor = texColor;
    self.qyParm_menuView.qyParm_cornerRaius = radius;
    [self.qyParm_menuView show];
}

- (void)qyFunc_setHotAction:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    self.qyParm_baseModel.room_hot_info.hot_value = kstrForMat(@"", [data valueForKey:kHMD("hot_value")]);

    self.qyParm_baseModel.room_hot_info.rank_index = [data valueForKey:kHMD("rank_index")];
    NSString *string = self.qyParm_baseModel.room_hot_info.hot_value;
    if (self.qyParm_baseModel.room_hot_info.hot_value.intValue > 10000) {
        float qyParm_num = (float)self.qyParm_baseModel.room_hot_info.hot_value.floatValue/10000;
        string = [NSString stringWithFormat:@"%.1f万",qyParm_num];
    }
    [self.qyParm_headFuncView.qyParm_hotBtn setTitle:[NSString stringWithFormat:@" %@ %@",self.qyParm_baseModel.room_hot_info.rank_index,string] forState:(UIControlStateNormal)];


}


- (void)qyFunc_enterSeatWithIsHost:(BOOL)qyParm_isHost data:(NSDictionary *)data {
    
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    NSInteger seat_number = [[data valueForKey:@"seat_number"] integerValue];

    if ([data objectForKey:kHMD("intimacy_relation")]) {

        if ([[data objectForKey:kHMD("intimacy_relation")] objectForKey:kHMD("seat_source")]) {

            QYCLA_WHPBtwOnseatInfoModel *model = [QYCLA_WHPBtwOnseatInfoModel yy_modelWithDictionary:[data objectForKey:kHMD("intimacy_relation")]];

            [self.view bringSubviewToFront:self.qyParm_btwOnseatAnimView];
            [self.qyParm_btwOnseatAnimView qyFunc_addNewOnseatWithUserInfo:model];
        }
    }
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat.firstObject;
    for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
        if ([model.room_seat_number isEqualToString:@(seat_number).stringValue]) {
            qyParm_seatModel = model;
            break;
        }
    }
    
    if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        if (qyParm_isHost) {
            self.qyParm_baseModel.is_onHost = NO;
        } else {
            self.qyParm_baseModel.is_onSeat = NO;
        }
        
        [[ZegoExpressEngine sharedEngine] stopPublishingStream];
        [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
        
        [self qyFunc_updateFounctionView];
        
    }
    
    
    
    YZEVoiceRoomBaseRoomSeatModel *fuser_model = [YZEVoiceRoomBaseRoomSeatModel yy_modelWithDictionary:qyParm_fuser];
    
    qyParm_seatModel.user_id = fuser_model.user_id;
    qyParm_seatModel.user_nickname = fuser_model.user_nickname;
    qyParm_seatModel.user_avatar = fuser_model.user_avatar;
    qyParm_seatModel.user_avatar_frame = fuser_model.user_avatar_frame;
    qyParm_seatModel.user_frame_source = fuser_model.user_frame_source;
    qyParm_seatModel.user_gender = fuser_model.user_gender;
    qyParm_seatModel.user_avatar_frame_svga = fuser_model.user_avatar_frame_svga;
    qyParm_seatModel.user_sound_wave_source = fuser_model.user_sound_wave_source;
    qyParm_seatModel.is_last_month_super_user = fuser_model.is_last_month_super_user;



    qyParm_seatModel.isShowingEmoticon = NO;
    if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        if (qyParm_isHost) {
            self.qyParm_baseModel.is_onHost = YES;
        } else {
            self.qyParm_baseModel.is_onSeat = YES;
        }
        
        if (seat_number == qyParm_ROOM_BOSSINDEX) {
            if (self.qyParm_baseModel.is_applyBossSeat) {
                self.qyParm_baseModel.is_applyBossSeat = NO;
            }
        } else {
            if (self.qyParm_baseModel.is_applySeat == YES) {
                self.qyParm_baseModel.is_applySeat = NO;
            }
        }
        
        
        self.qyParm_baseModel.is_micCloseByAdmin = [qyParm_seatModel.room_seat_voice_flg isEqualToString:@"N"];



        NSString *qyParm_defaultId = [NSString backRoomId:self.qyParm_baseModel.room_id userId:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
        ZegoPublisherConfig *confg = [ZegoPublisherConfig new];
        confg.roomID = self.qyParm_baseModel.room_id;
        [[ZegoExpressEngine sharedEngine] startPublishingStream:qyParm_defaultId config:confg channel:(ZegoPublishChannelMain)];

        
        
        if (self.qyParm_baseModel.is_onSeat == YES) {
            if (self.qyParm_functionView.setMuteButton.selected == NO) {
                self.qyParm_functionView.setMuteButton.selected = YES;
                self.qyParm_baseModel.is_micCloseBySelf = YES;
                [[ZegoExpressEngine sharedEngine] stopPublishingStream];
                [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
            } else {
            }
        }
        
        if (self.qyParm_baseModel.is_micCloseByAdmin == YES) {
            [[ZegoExpressEngine sharedEngine] stopPublishingStream];
            [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
        }
        
        
        if (self.qyParm_baseModel.is_onHost == YES) {
            if (self.qyParm_functionView.setMuteButton.selected == YES) {
                [self qyFunc_functionView:self.qyParm_functionView didTouchButtonWithType:self.qyParm_functionView.setMuteButton.tag button:self.qyParm_functionView.setMuteButton];
            }
        }
        
        [self qyFunc_updateFounctionView];
        
        self.qyParm_headFuncView.qyParm_musicBtn.hidden = NO;
    }
    [self qyFunc_setData];
    [QYCLA_MGJRouter openURL:qyParm_MCORoomUpdateGiftListRouter];
}


- (void)qyFunc_leaveSeatWithIsHost:(BOOL)qyParm_isHost data:(NSDictionary *)data {
    NSInteger seat_number = [[data valueForKey:@"seat_number"] integerValue];

    if (seat_number == 0) {
        qyParm_isHost = YES;
        self.qyParm_baseModel.room_total_radio_guard = @"0";
    } else {
        qyParm_isHost = NO;
    }
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat.firstObject;
    for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
        if ([model.room_seat_number isEqualToString:@(seat_number).stringValue]) {
            qyParm_seatModel = model;
            break;
        }
    }
    if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        if (seat_number == 9) {
            self.qyParm_baseModel.is_applyBossSeat = NO;
        } else {
            self.qyParm_baseModel.is_applySeat = NO;
        }
        if (qyParm_isHost) {
            self.qyParm_baseModel.is_onHost = NO;
        } else {
            self.qyParm_baseModel.is_onSeat = NO;
        }
        
        [[ZegoExpressEngine sharedEngine] stopPublishingStream];
        [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
        
        [self qyFunc_updateFounctionView];

        self.qyParm_headFuncView.qyParm_musicBtn.hidden = YES;
    }
    qyParm_seatModel.user_id = @"0";

    qyParm_seatModel.user_nickname = @"";

    qyParm_seatModel.user_avatar = @"";

    qyParm_seatModel.user_avatar_frame = @"";

    qyParm_seatModel.isMuteBySelf = NO;
    qyParm_seatModel.user_frame_source = @"";

    qyParm_seatModel.isShowingEmoticon = NO;
    qyParm_seatModel.is_last_month_super_user = @"";


    [self qyFunc_setData];
    [QYCLA_MGJRouter openURL:qyParm_MCORoomUpdateGiftListRouter];
    
}

- (void)qyFunc_changeGameDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    self.qyParm_baseModel.room_play_game = qyParm_baseModel.room_play_game;
    self.qyParm_baseModel.isInGame = qyParm_baseModel.isInGame;

    [self.qyParm_functionView qyFunc_setViewDataWithModel:qyParm_baseModel];
    
    [self.qyParm_seatContainerView qyFunc_setViewDataWithModel:self.qyParm_baseModel];

    [self refreshTopicView];
    
    
    [self refreshRightContent];

    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
}

- (void)refreshRightContent {
    if (self.qyParm_baseModel.isInGame) {
        self.rightListView.alpha = 0;
        self.rightZhankaiBtn.hidden = false;
        self.rightZhankaiBtn.selected = false;
    }else{
        self.rightListView.alpha = 1;
        self.rightZhankaiBtn.hidden = true;
        self.rightZhankaiBtn.selected = false;
    }
}

- (void)qyFunc_setInteractControllerDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {

    self.qyParm_baseModel = qyParm_baseModel;
    
    [self refreshRightContent];
    self.qyParm_heartView.hidden = true;
    
    self.qyParm_heartView.time = qyParm_baseModel.heart_gift_duration;
    self.qyParm_heartView.roomId = qyParm_baseModel.room_id;
    self.qyParm_fanstView.roomId = qyParm_baseModel.room_id;


    qyParm_baseModel.room_topic.topic = qyParm_baseModel.room_topic.single_topic;
    [self.qyParm_headTopicView roomSetDataModel1:qyParm_baseModel.room_topic];
    [self.qyParm_headTopicView roomSetAdmin:qyParm_baseModel.roleType != YZEUserRoleNormal WithRoomId:qyParm_baseModel.room_id];

    
    [self.qyParm_functionView qyFunc_setViewDataWithModel:qyParm_baseModel];

    self.qyParm_giftSpreadView.qyParm_baseModel = qyParm_baseModel;

    [self qyFunc_setData];
    
    

    if (!qyParm_baseModel.is_onHost && [qyParm_baseModel.on_live_flg isEqualToString:@"Y"] && qyParm_baseModel.is_MyLive) {
        if ([qyParm_baseModel.live_duration integerValue]<10) {
            [self showDjs:true];
        }else{
            [self qyFunc_enterHostSeat];
        }
    }
    

    
    [QYCLA_MGJRouter openURL:qyParm_MCOLiveRoomRefreshHeadRankRouter withUserInfo:@{kHMD("topHead"):self.qyParm_baseModel.week_rank_top_avatar} completion:nil];
    [self.qyParm_headFuncView setRankText:self.qyParm_baseModel.room_total_rich];
    [self qyFunc_dSetredBagModel:self.qyParm_baseModel.red_envelope];
    
    
    UIImageView *bg = [self.qyParm_startLiveView viewWithTag:555];
    [bg qyFunc_setImageWithUrl:qyParm_baseModel.room_cover];
    UILabel *namelab = [self.qyParm_startLiveView viewWithTag:556];
    if (self.qyParm_baseModel.room_name.isNotBlank) {
        namelab.text = qyParm_baseModel.room_name;
    }else{
        [namelab setText:kstrForMat(qyParm_baseModel.room_owner_info.user_nickname, @"的直播间")];
    }
    
    [self refreshTopicView];
}

- (void)refreshTopicView {
    if (self.qyParm_baseModel.isInGame) {
        self.qyParm_headTopicView.alpha = 0;
    }else{
        self.qyParm_headTopicView.alpha = 1;
    }
}

- (void)showDjs :(BOOL)isMylive{
    UILabel *labDjs = [UILabel new];
    labDjs.textColor = [UIColor whiteColor];
    labDjs.font = kGlobelMediumFont(240);
    labDjs.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:labDjs];
    [self.view bringSubviewToFront:labDjs];
    [labDjs whc_AutoSize:0 top:0 right:0 bottom:kSafeAreaBottomHeight];
    labDjs.text = @"3";


    CGAffineTransform transf = labDjs.transform;
    labDjs.transform = CGAffineTransformScale(transf, 1.5, 1.5);
    [UIView animateWithDuration:1.0 animations:^{
        labDjs.transform = CGAffineTransformScale(transf, 0.5, 0.5);
    }completion:^(BOOL finished) {
        [UIView animateWithDuration:0.2 animations:^{
            labDjs.transform = CGAffineTransformScale(transf, 0.01, 0.01);
        }completion:^(BOOL finished) {
            labDjs.text = @"2";

            labDjs.transform = CGAffineTransformScale(transf, 1.5, 1.5);
            [UIView animateWithDuration:1.0 animations:^{
                labDjs.transform = CGAffineTransformScale(transf, 0.5, 0.5);
            }completion:^(BOOL finished) {
                [UIView animateWithDuration:0.2 animations:^{
                    labDjs.transform = CGAffineTransformScale(transf, 0.01, 0.01);
                }completion:^(BOOL finished) {
                    labDjs.transform = CGAffineTransformScale(transf, 1.5, 1.5);
                    labDjs.text = @"1";

                    [UIView animateWithDuration:1.0 animations:^{
                        labDjs.transform = CGAffineTransformScale(transf, 0.5, 0.5);
                    }completion:^(BOOL finished) {
                        [UIView animateWithDuration:0.2 animations:^{
                            labDjs.transform = CGAffineTransformScale(transf, 0.01, 0.01);
                        }completion:^(BOOL finished) {
                            [labDjs removeFromSuperview];
                            if (isMylive) {
                                [Toast showTipsViewWithString:@"观众可以听到你说话啦"];
                                [self qyFunc_enterHostSeat];
                                BOOL qyParm_do_not_need_newbie_guide = [[NSUserDefaults standardUserDefaults] boolForKey:kHMD("live_first_createLive_room")];

                                if (qyParm_do_not_need_newbie_guide) {
                                    return;
                                }
                                [[NSUserDefaults standardUserDefaults] setBool:true forKey:kHMD("live_first_createLive_room")];
                                [QYCLA_MGJRouter openURL:kHMD("live_first_createLive_room")];
                            }
                        }];
                    }];
                }];
            }];

        }];
    }];
}

- (void)qyFunc_liveRoomNextTopic:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    [self refreshTopicViewData:data];
}
- (void)qyFunc_liveRoomSelectTopic:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    if (self.qyParm_headTopicView.hidden) {
        [self refreshTopicViewData:data];
    }else{
        YZERoomTopicModel *model = [YZERoomTopicModel yy_modelWithDictionary:data];
        [self.qyParm_headTopicView roomSetWaitCount:model.wait_chat_count];
    }
}

- (void)qyFunc_liveRoomRejectUpperSeat:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    if (self.qyParm_baseModel.is_MyLive) {
        NSString *str = [NSString stringWithFormat:@"%@%@",[data objectForKey:@"user_nickname"],[data objectForKey:@"text"]];
        [Toast showTipsViewWithString:str];
    }
}

- (void)qyFunc_liveRoomChangeTopic:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    [self refreshTopicViewData:data];
}
- (void)refreshTopicViewData:(NSDictionary *)data {
    YZERoomTopicModel *model = [YZERoomTopicModel yy_modelWithDictionary:data];
    model.user = model.fuser;
    
    self.qyParm_baseModel.room_topic = model;
    self.qyParm_functionView.qyParm_baseModel.room_topic = model;
    [self.qyParm_functionView refreshTopicBtnHidden];
    [self.qyParm_headTopicView roomSetDataModel1:model];
    
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if(weakSelf.allnoticeBlock){
            weakSelf.allnoticeBlock(weakSelf.messageVc.view.mj_y - weakSelf.qyParm_noticeHeight.integerValue);
        }
    });
}

- (void)qyFunc_liveRoomStartLive:(NSNotification *)noti {

    self.qyParm_baseModel.on_live_flg = @"Y";




    [self qyFunc_setData];
    [self showDjs:false];
}


- (void)qyFunc_liveRoomEndLive:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    self.qyParm_baseModel.on_live_flg = @"N";



    [self qyFunc_updateFounctionView];
    if (self.qyParm_baseModel.is_MyLive) {
        [self qyFunc_setData];
        return;
    }
    NSArray *dic = [NSArray yy_modelArrayWithClass:[YZELiveRecommendModel class] json:[[data valueForKey:kHMD("recommend_room_list")] yy_modelToJSONString]];

    CGFloat h = kScaleWidth(250);
    if (dic.count > 2) {
        h = kScaleWidth(410);
    }
    QYCLA_LiveEndAllShowView *popView = [[QYCLA_LiveEndAllShowView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(277), h)];
    popView.backgroundColor = [UIColor whiteColor];
    [popView setDataArr:dic];
    [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:popView isClickClose:true];
}



- (void)qyFunc_enterHostSeat {
    [QYCLA_CommonRequestManager qyFunc_enterHostSeatWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
    } qyParm_endRefresh:^{
    }];
    
}



- (void)qyFunc_redBagComing:(NSNotification *)noti{
    NSDictionary *data = noti.object;
//    if (![[data objectForKey:kHMD("get_type")] isEqualToString:kHMD("all")]) {
//        return;
//    }
    
    if (![[data objectForKey:kHMD("room_id")] isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    if (![[data objectForKey:kHMD("room_id")] isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    if (![self.qyParm_baseModel.red_envelope_flg isEqualToString:@"Y"]) {
        return;
    }
    
    if (![self.qyParm_baseModel.red_envelope_flg isEqualToString:@"Y"]) {
        return;
    }
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    YZEVoiceRoomBaseRedEnvelopeDetailModel *model = [YZEVoiceRoomBaseRedEnvelopeDetailModel new];
    model.user_nickname = qyParm_userModel.user_nickname;
    model.user_avatar = qyParm_userModel.user_avatar;
    model.content = [data valueForKey:@"content"];


    model.duraiont_time = [data valueForKey:kHMD("start_time")];

    model.t_id = [data valueForKey:@"t_id"];

    [self qyFunc_commingRedBagModel:model];
}

- (void)qyFunc_closeOrOpenRemoteVoice {
    
    [self qyFunc_functionView:self.qyParm_functionView didTouchButtonWithType:YZEVoiceRoomFunctionViewCloseRemoteVoice button:self.qyParm_functionView.qyParm_remoteVoiceButton];
}

- (void)touchZhankai:(UIButton *)sender {
    sender.selected = !sender.selected;
    [UIView animateWithDuration:0.3 animations:^{
        if (sender.selected) {
            self.rightListView.alpha = 1;
        }else{
            self.rightListView.alpha = 0;
        }
    }completion:^(BOOL finished) {
    }];
}

- (void)qyFunc_setUpView {
    
    QYCLA_LiveBodyTopView *qyParm_hostView =[[QYCLA_LiveBodyTopView alloc] init];
    [self.view addSubview:qyParm_hostView];
    self.qyParm_headFuncView = qyParm_hostView;
    
    
    [self.view addSubview:self.qyParm_startLiveView];

    
    QYCLA_VoiceRoomFunctionView *qyParm_functionView = [[QYCLA_VoiceRoomFunctionView alloc] init];
    qyParm_functionView.delegate = self;
    [self.view addSubview:qyParm_functionView];
    self.qyParm_functionView = qyParm_functionView;

    QYCLA_VoiceRoomSeatContainerView *qyParm_seatContainerView = [[QYCLA_VoiceRoomSeatContainerView alloc] init];
    qyParm_seatContainerView.delegate = self;
    [self.view addSubview:qyParm_seatContainerView];
    self.qyParm_seatContainerView = qyParm_seatContainerView;
    
    
    
    QYCLA_VoiceRoomMessageController *messageVc = [[QYCLA_VoiceRoomMessageController alloc] init];
    [self addChildViewController:messageVc];
    [self.view addSubview:messageVc.view];
    self.messageVc = messageVc;
    
    [self.view addSubview:self.qyParm_headTopicView];
    [self.view addSubview:self.rightListView];
    
    [self.view addSubview:self.rightZhankaiBtn];
    self.rightZhankaiBtn.whc_CenterXToView(0, self.rightListView).whc_BottomSpaceEqualViewOffset(self.rightListView, 6);
    [self.rightListView addSubview:self.qyParm_activityView];

    

    if ([self.qyParm_baseModel.egg_open_flg isEqualToString:@"Y"]) {
        SDAnimatedImageView *qyParm_eggButton = [SDAnimatedImageView new];
        [qyParm_eggButton setImage:[UIImage imageNamed:@"game_icon"]];

        qyParm_eggButton.userInteractionEnabled = true;
        [qyParm_eggButton addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(qyFunc_showEggView)]];
        [self.rightListView addSubview:qyParm_eggButton];
        self.qyParm_eggButton = qyParm_eggButton;
        
        if ([self.qyParm_baseModel.on_live_flg isEqualToString:@"Y"]) {
//            SDAnimatedImageView *bagBtn = [SDAnimatedImageView new];
//            [bagBtn setImage:[SDAnimatedImage imageNamed:@"junglebag_icon.gif"]];
//
//            bagBtn.userInteractionEnabled = true;
//            [bagBtn addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
//                [QYCLA_MGJRouter openURL:@"live_show_junglebag"];
//            }]];
//            [self.rightListView addSubview:bagBtn];
//
//
//
//            bagBtn.whc_SizeWH(kScaleWidth(60)).whc_CenterXToView(0, qyParm_eggButton).whc_BottomSpaceToView(-20, self.qyParm_activityView);
        
            
//            [self addObserverBlockForKeyPath:self.qyParm_baseModel.on_live_flg block:^(id  _Nonnull obj, id  _Nonnull oldVal, id  _Nonnull newVal) {
//            }];

        }
    }
    
    self.qyParm_activityView.whc_SizeWH(kScaleWidth(56)).whc_CenterX(0);
    if ([self.qyParm_baseModel.egg_open_flg isEqualToString:@"Y"]) {
        self.qyParm_eggButton.whc_Size(kScaleWidth(50), kScaleWidth(50)).whc_CenterX(0).whc_BottomSpace(20);
        self.qyParm_activityView.whc_BottomSpaceToView(-20, self.qyParm_eggButton);
    }else{
        self.qyParm_activityView.whc_BottomSpace(20);
    }
    self.teamBtn.whc_Size(kScaleWidth(64), kScaleWidth(64)).whc_CenterXToView(0, self.qyParm_activityView).whc_BottomSpaceToView(-20, self.qyParm_activityView);
    
    
//    QYCLA_XZSvgaEenterRoomView *view = [[QYCLA_XZSvgaEenterRoomView alloc] init];
//    view.userInteractionEnabled = false;
//    [self.view addSubview:view];
//    self.qyParm_goRoomView = view;
    
    QYCLA_XZSvgaEenterRoomView *view1 = [[QYCLA_XZSvgaEenterRoomView alloc] init];
    view1.userInteractionEnabled = false;
    [self.view addSubview:view1];
    self.qyParm_jwCongratulationsView = view1;
    
    QYCLA_WOnSeatSvgaView *view13 = [[QYCLA_WOnSeatSvgaView alloc] init];
    [self.view addSubview:view13];
    self.qyParm_btwOnseatAnimView = view13;
    view13.userInteractionEnabled = false;

    
    UIImageView *redBImageView = [[UIImageView alloc] init];
    redBImageView.userInteractionEnabled = YES;
    redBImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_host_show_redBag")];

    [redBImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_redBagTap)]];
    [self.view addSubview:redBImageView];
    self.qyParm_redBagBgImageView = redBImageView;
    redBImageView.whc_BottomSpace(kScaleWidth(35) + kScaleWidth(50) + kSafeAreaBottomHeight).whc_RightSpace(kScaleWidth(24)).whc_Size(kScaleWidth(22), kScaleWidth(29));
    redBImageView.hidden = true;
    UILabel *qyParm_timeLab = [[UILabel alloc] init];
    qyParm_timeLab.textColor = [UIColor whiteColor];
    qyParm_timeLab.font = kGlobelMediumFont(10);
    qyParm_timeLab.textAlignment = NSTextAlignmentCenter;
    qyParm_timeLab.hidden = true;
    [self.view addSubview:qyParm_timeLab];
    self.qyParm_redBagTimeLabel = qyParm_timeLab;
    qyParm_timeLab.whc_TopSpaceToView(3, redBImageView).whc_CenterXToView(0, redBImageView);
    
    UILabel *qyParm_countLab = [[UILabel alloc] init];
    qyParm_countLab.backgroundColor = [UIColor whiteColor];
    qyParm_countLab.textColor = kRed2Color;
    qyParm_countLab.font = [UIFont fontWithName:@"Helvetica" size:8];

    
    qyParm_countLab.textAlignment = NSTextAlignmentCenter;
    qyParm_countLab.hidden = true;
    [self.view addSubview:qyParm_countLab];
    self.qyParm_redBagCountLabel = qyParm_countLab;
    qyParm_countLab.whc_RightSpaceEqualViewOffset(redBImageView, -kScaleWidth(5)) .whc_TopSpaceEqualViewOffset(redBImageView, -kScaleWidth(5)).whc_Height(kScaleWidth(10)).whc_WidthAuto().whc_Width(kScaleWidth(10)).whc_GreaterOrEqual();
    qyParm_countLab.layer.masksToBounds = true;
    qyParm_countLab.layer.cornerRadius = kScaleWidth(5);
    
    
    
    self.rightListView.whc_CenterXToView(0, redBImageView).whc_BottomSpaceToView(-10, redBImageView).whc_Width(kScaleWidth(60)).whc_Height(kScaleWidth(180)+40);
    
    [self.view addSubview:self.qyParm_heartView];
    self.qyParm_heartView.frame = CGRectMake(kWidth - kScaleWidth(47) - 20, 40, kScaleWidth(47), kScaleWidth(43));
    
    [self.view addSubview:self.qyParm_fanstView];
    self.qyParm_fanstView.frame = CGRectMake(kWidth - kScaleWidth(47) - 20, 55 + kScaleWidth(43), kScaleWidth(47), kScaleWidth(43));
}


- (void)qyFunc_redBagTap {
    QYCLA_VoiceRoomRedBagDetailView *cardView = [[QYCLA_VoiceRoomRedBagDetailView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(390))];
    MJWeakSelf
    [cardView setTimeModel:self.qyParm_redBagModel withBlock:^(YZEVoiceRoomBaseRedEnvelopeDetailModel * _Nullable model) {
        if (!model.t_id.isNotBlank) {
            weakSelf.qyParm_redBagTimeLabel.hidden = true;
            weakSelf.qyParm_redBagCountLabel.hidden = true;
            weakSelf.qyParm_redBagBgImageView.hidden = true;
        }
        YZEVoiceRoomBaseRedEnvelopeModel *newmodel = [YZEVoiceRoomBaseRedEnvelopeModel new];
        newmodel.dataCount = model.dataCount;
        newmodel.data = model;
        [weakSelf qyFunc_dSetredBagModel:newmodel];
    }];
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
        LeeHeaderColor([UIColor clearColor])
    .LeeMaxWidth(cardView.qyParm_bgImgView.width)
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = cardView;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeClickBackgroundClose(YES)
    .LeeCloseComplete(^{
        [cardView qyFunc_dellocView];
    })
    .LeeShow();
}




- (void)qyFunc_dSetredBagModel:(YZEVoiceRoomBaseRedEnvelopeModel *)model{
    self.qyParm_redBagModel = model;
    if (model.dataCount > 0) {
        self.qyParm_redBagBgImageView.hidden = false;
        self.qyParm_redBagCountLabel.hidden = false;
        self.qyParm_redBagTimeLabel.hidden = true;
        self.qyParm_redBagCountLabel.text = @(model.dataCount).stringValue;
        if (model.data.duraiont_time.intValue > 0) {
            self.qyParm_redBagTimeLabel.hidden = false;
            MJWeakSelf
            [self.qyParm_redTimer StarTime:model.data.duraiont_time.intValue qyParm_timeCallBack:^(NSString * _Nonnull time) {
                if ([time isEqualToString:@"0"]) {

                    weakSelf.qyParm_redBagTimeLabel.hidden = true;
                    [weakSelf stopRedTime];
                }
                weakSelf.qyParm_redBagModel.data.duraiont_time = @(weakSelf.qyParm_redBagModel.data.duraiont_time.intValue-1).stringValue;
                [weakSelf.qyParm_redBagTimeLabel setText:time];
            } type:(XZTimeCountdownTimeTypeMM_SS)];
        }
    }
}

- (void)qyFunc_commingRedBagModel:(YZEVoiceRoomBaseRedEnvelopeDetailModel *)model{
    if (self.qyParm_redBagModel.dataCount == 0) {
        self.qyParm_redBagModel.data = model;
    } else {
        NSInteger old_duraiont_time = self.qyParm_redBagModel.data.duraiont_time.integerValue;
        NSInteger duraiont_time = model.duraiont_time.integerValue;
        // 新接收的时间短的要替代时间长的
        if (duraiont_time <= old_duraiont_time) {
            self.qyParm_redBagModel.data = model;
            [self.qyParm_redTimer stop];
        }
    }
    self.qyParm_redBagModel.dataCount += 1;
    [self qyFunc_dSetredBagModel:self.qyParm_redBagModel];
}



- (void)lwjl {
}


- (void)popoverPresentationControllerDidDismissPopover:(UIPopoverPresentationController *)popoverPresentationController{
}




- (void)qyFunc_refreshSeatContainerView:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    self.qyParm_baseModel =  qyParm_baseModel;
    [self qyFunc_setData];
}

- (void)qyFunc_setData {
    
    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
    
    [self.qyParm_headFuncView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    
    if (self.qyParm_baseModel.is_onHost || self.qyParm_baseModel.is_onSeat) {
        self.qyParm_headFuncView.qyParm_musicBtn.hidden = NO;
    } else {
        self.qyParm_headFuncView.qyParm_musicBtn.hidden = YES;
    }
    
    [self.qyParm_seatContainerView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    
    self.qyParm_startLiveView.hidden = true;
    if (![self.qyParm_baseModel.on_live_flg isEqualToString:@"Y"]) {

        self.qyParm_seatContainerView.hidden = true;
        self.qyParm_startLiveView.hidden = false;
        self.qyParm_headFuncView.hidden = true;

        if (self.qyParm_baseModel.is_MyLive) {
            [self.qyParm_startLiveView viewWithTag:9999].hidden = false;
        }else{
            [self.qyParm_startLiveView viewWithTag:9999].hidden = true;
        }
    }else{
        self.qyParm_headFuncView.hidden = false;
        self.qyParm_seatContainerView.hidden = false;

        if (!self.qyParm_baseModel.is_MyLive) {
            if (self.qyParm_baseModel.effectiveSeat == 0) {
                self.qyParm_seatContainerView.hidden = true;
            }
        }
    }
    
    
    if (self.qyParm_pkHeight.isNotBlank && ![self.qyParm_pkHeight isEqualToString:@"0"]) {

        if (self.qyParm_changePKY) {
            self.qyParm_changePKY(self.qyParm_seatContainerView.bottom);
        }
    }
    if(self.allnoticeBlock){
        self.allnoticeBlock(self.messageVc.view.mj_y - self.qyParm_noticeHeight.integerValue);
    }
    
//    if ([self.qyParm_baseModel.game_status.forest_game_switch_0 isEqualToString:@"1"]){
//        self.teamBtn.hidden = NO;
//
//    }else{
        self.teamBtn.hidden = YES;
//    }
    [[NSUserDefaults standardUserDefaults] setObject:self.qyParm_baseModel.game_status.forest_game_switch_0 forKey:@"forest_game_switch_0"];
    [[NSUserDefaults standardUserDefaults] synchronize];

}

- (void)qyFunc_updateFounctionView {
    
    [self.qyParm_functionView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    
}






- (void)qyFunc_didTouchToInviteSeatWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView seat_number:(nonnull NSString *)seat_number {
    if ([seat_number integerValue]>[self.qyParm_baseModel.can_use_seat_count integerValue]) {
        
        QYCLA_LiveSeatRuleView *popView = [[QYCLA_LiveSeatRuleView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(277), kScaleWidth(390))];
        popView.backgroundColor = [UIColor whiteColor];
        [popView setDataArr:self.qyParm_baseModel.seat_config];
        popView.layer.cornerRadius = 12;
        [LEEAlert alert].config
        .LeeBackGroundColor([UIColor clearColor])
        .
        LeeHeaderColor([UIColor clearColor])
        .LeeAddCustomView(^(LEECustomView *custom) {
            custom.view = popView;
            custom.positionType = LEECustomViewPositionTypeCenter;
        })
        .LeeMaxWidth(kScaleWidth(277))
        .LeeClickBackgroundClose(YES)
        .LeeShow();
        return;
    }
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat.firstObject;
    for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
        if ([model.room_seat_number isEqualToString:seat_number]) {
            qyParm_seatModel = model;
            break;
        }
    }

    
    NSString *countdownString = @"开始倒计时";
    if (qyParm_seatModel.room_seat_count_down_duration > 0) {
        countdownString = @"取消倒计时";
    }
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showSheet:@[@"抱用户上麦",countdownString] blockArray:@[^{
        NSMutableDictionary *qyParm_parameter = [NSMutableDictionary dictionary];
        qyParm_parameter[@"seat_number"] = seat_number;

        [QYCLA_MGJRouter openURL:qyParm_MCORoomInviteListRouter withUserInfo:[qyParm_parameter copy] completion:nil];
    },^{
        [QYCLA_YZEGlobalTool qyFunc_showCountDownOptionWithArray:weakSelf.qyParm_baseModel.count_down_list seat_number:qyParm_seatModel.room_seat_number room_id:weakSelf.qyParm_baseModel.room_id qyParm_room_seat_count_down_duration:qyParm_seatModel.room_seat_count_down_duration];
    }]];
}

- (void)qyFunc_openSeatWithParameter:(NSMutableDictionary *)qyParm_parameter  {
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认解除锁麦？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
        [QYCLA_CommonRequestManager qyFunc_openSeatWithParameter:qyParm_parameter qySucHandler:^(id  _Nonnull responseObject) {
        }];
    }];

}

- (void)qyFunc_seatViewDidTouchToViewCardWithParameters:(nonnull NSMutableDictionary *)parameters {
    
    [self qyFunc_viewCardWithParameters:parameters];
}




- (void)qyFunc_didTouchToLeaveSeatWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView {
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"您正在麦上，确定要下麦？" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
        [self qyFunc_leaveNormalSeatNeedUpdate:YES qySucHandler:^(id  _Nonnull responseObject) {
            [[ZegoExpressEngine sharedEngine] stopPublishingStream];
        }];
    }];
}




- (void)qyFunc_functionView:(QYCLA_VoiceRoomFunctionView *)qyParm_functionView didTouchButtonWithType:(YZEVoiceRoomFunctionViewButtonType)type button:(nonnull UIButton *)button {
    switch (type) {
        case YZEVoiceRoomFunctionViewChat:
        {
            [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchChatRouter];
            break;
        }
        case YZEVoiceRoomFunctionViewPrivateChat: {
            
            [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchPrivateChatListRouter];
        }
            break;
        case YZEVoiceRoomFunctionViewFace: {
            [QYCLA_MGJRouter openURL:kHMD("wqw_showFaceView")];
        }
            break;
        case YZEVoiceRoomFunctionViewSetMute:
        {
            if (self.qyParm_baseModel.is_micCloseByAdmin == YES) {
                return;
            }
            
            button.selected = !button.isSelected;
            if (self.qyParm_baseModel.is_micCloseByAdmin == NO) {
                self.qyParm_baseModel.is_micCloseBySelf = button.selected;
            }
            
            [self.qyParm_seatContainerView qyFunc_muteStatus:button.selected];
            
            if (self.qyParm_baseModel.is_onHost == YES) {
                
                if (button.selected == YES) {
                    [[ZegoExpressEngine sharedEngine] muteMicrophone:true];
                    
                } else {
                    [[ZegoExpressEngine sharedEngine] muteMicrophone:false];
                }
                
            } else {
                
                if (button.selected == YES) {
                    [[ZegoExpressEngine sharedEngine] stopPublishingStream];
                    [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
                } else {
                    NSString *qyParm_defaultId = [NSString backRoomId:self.qyParm_baseModel.room_id userId:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
                    ZegoPublisherConfig *confg = [ZegoPublisherConfig new];
                    confg.roomID = self.qyParm_baseModel.room_id;
                    [[ZegoExpressEngine sharedEngine] startPublishingStream:qyParm_defaultId config:confg channel:(ZegoPublishChannelMain)];
                }
            }
            break;
        }
        case YZEVoiceRoomFunctionViewCloseRemoteVoice:
        {
            button.selected = !button.isSelected;
            
            self.qyParm_baseModel.isCloseRemoteVoice = button.selected;
            
            [[ZegoExpressEngine sharedEngine] muteSpeaker:button.selected];
            
            break;
        }
        case YZEVoiceRoomFunctionViewMore:
        {
            UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            
            QYCLA_VoiceRoomFunctionMoreView *functionMoreView = [[QYCLA_VoiceRoomFunctionMoreView alloc] initWithFrame:vc.view.bounds];
            [functionMoreView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
            [functionMoreView set_voice_stop:self.qyParm_functionView.qyParm_remoteVoiceButton.selected];
            [vc.view addSubview:functionMoreView];
            break;
        }
        case YZEVoiceRoomFunctionViewGift:
        {
            [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchGiftRouter];
            
            break;
        }
        case YZEVoiceRoomFunctionViewOnMic:
        {
            return;
            break;
        }
        case YZEVoiceRoomFunctionViewOffMic:
        {
            
            [self qyFunc_didTouchToLeaveSeatWithSeatView:self.qyParm_seatContainerView];
            
            break;
        }
        case YZEVoiceRoomFunctionViewQueue:
        {
            
            break;
        }
        case YZEVoiceRoomFunctionViewOrder:
            break;
            
        default:
            break;
    }
}

- (void)changgeVoice {
    [self qyFunc_functionView:self.qyParm_functionView didTouchButtonWithType:YZEVoiceRoomFunctionViewCloseRemoteVoice button:self.qyParm_functionView.qyParm_remoteVoiceButton];
}

- (void)changgeMic {
    [self qyFunc_functionView:self.qyParm_functionView didTouchButtonWithType:YZEVoiceRoomFunctionViewSetMute button:self.qyParm_functionView.setMuteButton];
}

- (void)qyFunc_showEmoticon {
    [self.qyParm_faceView qyFunc_showView];
}

- (void)qyFunc_showEggView {
    [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewGameEntce")];

    
}



- (void)qyFunc_viewCardWithParameters:(NSMutableDictionary *)parameters {
    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
    
}



- (void)qyFunc_enterSeatWithSeat_number:(NSString *)seat_number {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;

    
    if (seat_number.isNotBlank) {
        parameters[@"seat_number"] = seat_number;

    }
    [QYCLA_CommonRequestManager qyFunc_enterSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
    } qyParm_endRefresh:^{
        self.qyParm_baseModel.isClickingSeat = NO;
    }];
}




- (void)qyFunc_leaveNormalSeatNeedUpdate:(BOOL)needUpdate qySucHandler:(void (^)(id  _Nonnull responseObject))qySucHandler {
    
    [QYCLA_CommonRequestManager qyFunc_leaveSeatWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    }];
}



- (void)qyFunc_updateNotice:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    self.qyParm_baseModel.room_notice_word = [data valueForKey:kHMD("room_notice_word")];


    
    [self qyFunc_setData];
}

- (void)qyFunc_enterHostSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    [self qyFunc_enterSeatWithIsHost:YES data:data];
    
    NSString *room_total_radio_guard = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_total_radio_guard"]];
    
    self.qyParm_baseModel.room_total_radio_guard = room_total_radio_guard;
    //席位变化的时候 实时更新弹框里面的任务列表
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}

- (void)qyFunc_leaveHostSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    [self qyFunc_leaveSeatWithIsHost:NO data:data];
    
    //席位变化的时候 实时更新弹框里面的任务列表
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}

- (void)qyFunc_enterNormalSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *wait_user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"wait_user_id"]];
    
    NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
    if (![wait_user_id isEqualToString:@"0"]) {



    }
    [self qyFunc_enterSeatWithIsHost:NO data:data];
    
    //席位变化的时候 实时更新弹框里面的任务列表
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}

- (void)qyFunc_leaveNormalSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    [self qyFunc_leaveSeatWithIsHost:NO data:data];
    //席位变化的时候 实时更新弹框里面的任务列表
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}

- (void)qyFunc_changeNormalSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSInteger new_seat_number = [[data valueForKey:kHMD("new_seat_number")] integerValue];

    NSInteger old_seat_number = [[data valueForKey:kHMD("old_seat_number")] integerValue];

    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    YZEVoiceRoomBaseRoomSeatModel *newSeatModel = self.qyParm_baseModel.room_seat.firstObject;
    for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
        if ([model.room_seat_number isEqualToString:@(new_seat_number).stringValue]) {
            newSeatModel = model;
            break;
        }
    }

    YZEVoiceRoomBaseRoomSeatModel *fuser_model = [YZEVoiceRoomBaseRoomSeatModel yy_modelWithDictionary:qyParm_fuser];
    
    newSeatModel.user_id = fuser_model.user_id;
    newSeatModel.user_nickname = fuser_model.user_nickname;
    newSeatModel.user_avatar = fuser_model.user_avatar;
    newSeatModel.user_avatar_frame = fuser_model.user_avatar_frame;
    newSeatModel.user_frame_source = fuser_model.user_frame_source;
    newSeatModel.user_gender = fuser_model.user_gender;
    newSeatModel.user_avatar_frame_svga = fuser_model.user_avatar_frame_svga;
    newSeatModel.user_sound_wave_source = fuser_model.user_sound_wave_source;
    newSeatModel.is_last_month_super_user = fuser_model.is_last_month_super_user;


    newSeatModel.isShowingEmoticon = NO;
    
    YZEVoiceRoomBaseRoomSeatModel *oldSeatModel = self.qyParm_baseModel.room_seat.firstObject;
    for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
        if ([model.room_seat_number isEqualToString:@(old_seat_number).stringValue]) {
            oldSeatModel = model;
            break;
        }
    }
    
    oldSeatModel.user_id = @"0";

    oldSeatModel.user_nickname = @"";

    oldSeatModel.user_avatar = @"";

    oldSeatModel.user_avatar_frame = @"";

    oldSeatModel.user_gender = @"";

    oldSeatModel.isMuteBySelf = NO;
    oldSeatModel.user_frame_source = @"";
    oldSeatModel.user_avatar_frame_svga = @"";

    oldSeatModel.isShowingEmoticon = NO;
    oldSeatModel.is_last_month_super_user = @"";


    if ([newSeatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        self.qyParm_baseModel.is_micCloseByAdmin = [newSeatModel.room_seat_voice_flg isEqualToString:@"N"];

        if (self.qyParm_functionView.setMuteButton.selected == NO) {
            self.qyParm_functionView.setMuteButton.selected = YES;
            self.qyParm_baseModel.is_micCloseBySelf = YES;
            [[ZegoExpressEngine sharedEngine] stopPublishingStream];
            [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
        }
        
        [self qyFunc_updateFounctionView];
    }
    
    [self qyFunc_setData];
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomUpdateGiftListRouter];
}

- (void)qyFunc_changeSeatMicStatus:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        
        NSString *room_seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
        
        NSString *qyParm_room_seat_voice_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_seat_voice_flg"]];
        
        YZEVoiceRoomBaseRoomSeatModel *changeModel = self.qyParm_baseModel.room_seat.firstObject;
        for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
            if ([model.room_seat_number isEqualToString:room_seat_number]) {
                changeModel = model;
                break;
            }
        }

        
        changeModel.room_seat_voice_flg = qyParm_room_seat_voice_flg;
        
        if ([changeModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            
            self.qyParm_baseModel.is_micCloseByAdmin = [qyParm_room_seat_voice_flg isEqualToString:@"N"];




            
            if (self.qyParm_baseModel.is_micCloseByAdmin == YES) {
                [[ZegoExpressEngine sharedEngine] stopPublishingStream];
                [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
                self.qyParm_functionView.setMuteButton.selected = YES;
            }
            
        }
        
        [self qyFunc_setData];
        
    }
}


- (void)qyFunc_leaveRoom:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *seat_flg = [data valueForKey:kHMD("seat_flg")];

    if ([seat_flg isEqualToString:@"Y"]) {
        [self qyFunc_leaveSeatWithIsHost:NO data:data];
    }
    
}

- (void)qyFunc_kickOutRoom:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    if (!user_id.isNotBlank) {
        return;
    }
    
    for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
        
        if ([qyParm_seatModel.user_id isEqualToString:user_id]) {
            
            NSMutableDictionary *dictionaray = [NSMutableDictionary dictionaryWithDictionary:data];
            
            dictionaray[@"seat_number"] = qyParm_seatModel.room_seat_number;

            if ([qyParm_seatModel.room_seat_number integerValue] == 0) {
                [self qyFunc_leaveSeatWithIsHost:YES data:dictionaray];
            } else {
                [self qyFunc_leaveSeatWithIsHost:NO data:dictionaray];
            }
            break;
        }
    }
}

- (void)qyFunc_openOrCloseSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        
        NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
        NSString *open_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"open_flg"]];
        
        YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat.firstObject;
        for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
            if ([model.room_seat_number isEqualToString:seat_number]) {
                qyParm_seatModel = model;
                break;
            }
        }

        qyParm_seatModel.room_seat_open_flg = open_flg;
        
        if ([seat_number isEqualToString:@"9"]) {

        }else{
            [self.qyParm_seatContainerView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
        }
    }
}


- (void)prohibitTalk:(NSNotification *)noti {
    
}

- (void)joinFansteamNot:(NSNotification *)noti {
    NSDictionary *data = noti.userInfo;
    QYCLA_BaseGiftDetailModel *qyParm_giftModel = [QYCLA_BaseGiftDetailModel yy_modelWithDictionary:data];
        qyParm_giftModel.isJoinsvga = true;
        [self.animatedView qyFunc_showAnimatedWithModel:qyParm_giftModel];
}

- (void)fansGroupUpgradeNot:(NSNotification *)noti {
    NSDictionary *data = noti.userInfo;
    QYCLA_BaseGiftDetailModel *qyParm_giftModel = [QYCLA_BaseGiftDetailModel yy_modelWithDictionary:data];
    qyParm_giftModel.isUpgrade = true;
    [self.animatedView qyFunc_showAnimatedWithModel:qyParm_giftModel];
}


- (void)jungleStarGiftNotif:(NSNotification *)infoCenter {
    NSDictionary *d = infoCenter.userInfo;
    NSArray *arr = d[@"list"];
    if (arr.count > 0) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            for (int i =0; i<arr.count; i++) {
                QYCLA_BaseGiftDetailModel *model = [QYCLA_BaseGiftDetailModel yy_modelWithDictionary:arr[i]];
                [self.animatedView qyFunc_showAnimatedWithModel:model];
            }
        });
    }
}

- (void)refreshGiftValue:(NSDictionary *)data{

    
    NSString *room_total_rich = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_total_rich"]];
    [self.qyParm_headFuncView setRankText:kstrForMat(@"", room_total_rich)];
    
    NSArray *qyParm_seatArray = [data valueForKey:@"room_seat"];

    if (qyParm_seatArray.count > 0) {
        NSArray *seat = self.qyParm_baseModel.room_seat;
        for (NSDictionary *dic in qyParm_seatArray) {
            YZEVoiceRoomBaseRoomSeatModel *newSeat = [YZEVoiceRoomBaseRoomSeatModel qyFunc_modelWithJson:dic];
            NSInteger seatNumber = [newSeat.room_seat_number integerValue];
            
            YZEVoiceRoomBaseRoomSeatModel *originSeat = seat.firstObject;
            for (YZEVoiceRoomBaseRoomSeatModel *model in seat) {
                if ([model.room_seat_number isEqualToString:newSeat.room_seat_number]) {
                    originSeat = model;
                    break;
                }
            }
            originSeat.room_seat_heart_value = newSeat.room_seat_heart_value;
            if (seatNumber > 0) {
                [self.qyParm_seatContainerView qyFunc_updateSeatUserInfoWithSeatModel:originSeat];
            } else {
            }
        }
        self.qyParm_baseModel.room_seat = [seat copy];
    }
    
    
    NSString *week_rank_top_avatar = [NSString stringWithFormat:@"%@", [data valueForKey:@"week_rank_top_avatar"]];
    [QYCLA_MGJRouter openURL:qyParm_MCOLiveRoomRefreshHeadRankRouter withUserInfo:@{kHMD("topHead"):week_rank_top_avatar} completion:nil];

}
//普通礼物 和原来老的宝箱
- (void)qyFunc_roomGiftMessage:(NSDictionary *)noti {
    
    NSDictionary *data = noti;
    NSString *qyParm_gift_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_id"]];
    NSString *qyParm_gift_logo = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_logo"]];
    NSString *qyParm_gift_name = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_name"]];
    NSString *gift_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_source"]];
    NSString *gift_magical_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_magical_source"]];
    NSString *qyParm_gift_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_number"]];
    NSInteger single_duration = [[data valueForKey:kHMD("single_duration")] integerValue];
    NSString *gift_mp4_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_mp4_source"]];


    [self refreshGiftValue:data];
    
    NSString *json = [data valueForKey:kHMD("special_gift_json_url")];
    QYCLA_BaseGiftDetailModel *qyParm_detailModel;
    NSString *special_gift_json;
    NSString *treasure_number;
    
    if (gift_source.isNotBlank) {
        qyParm_detailModel = [[QYCLA_BaseGiftDetailModel alloc] init];
        qyParm_detailModel.gift_id = qyParm_gift_id;
        qyParm_detailModel.gift_logo = qyParm_gift_logo;
        qyParm_detailModel.gift_name = qyParm_gift_name;
        qyParm_detailModel.gift_source = gift_source;
        qyParm_detailModel.single_duration = single_duration;
        qyParm_detailModel.gift_magical_source = gift_magical_source;
        if (gift_magical_source.isNotBlank) {
            qyParm_detailModel.data = data;
        }
        
        if (gift_mp4_source.isNotBlank) {
            qyParm_detailModel.gift_mp4_source = [data valueForKey:@"gift_mp4_source"];
        }
        
    } else if(json.isNotBlank){
        special_gift_json = [NSString stringWithContentsOfURL:[NSURL URLWithString:json] encoding:NSUTF8StringEncoding error:nil];
    } else {
        treasure_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"treasure_number"]];
    }
    
    if (json.isNotBlank) {
        QYCLA_VoiceRoomBaseUserModel *qyParm_fuser = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:[data valueForKey:@"fuser"]];
        NSArray *qyParm_user_list = [data valueForKey:@"user_list"];
        QYCLA_VoiceRoomBaseUserModel *tuser = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_user_list.firstObject];
        
        qyParm_detailModel.from_user_avatar = qyParm_fuser.user_avatar;
        qyParm_detailModel.to_user_avatar = tuser.user_avatar;
        qyParm_detailModel.from_user_name = qyParm_fuser.user_nickname;
        qyParm_detailModel.to_user_name = tuser.user_nickname;
        
        [self showDrawGift:special_gift_json];
        NSMutableDictionary *senddic = [NSMutableDictionary dictionaryWithDictionary:data];
        [senddic setValue:qyParm_gift_number forKey:kHMD("gift_number")];
        [[NSNotificationCenter defaultCenter] postNotificationName:YZERoomSendGiftNotification2 object:senddic];
        
    } else {
        
        QYCLA_VoiceRoomBaseUserModel *qyParm_fuser = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:[data valueForKey:@"fuser"]];
        NSArray *qyParm_user_list = [data valueForKey:@"user_list"];
        
        for (NSDictionary *dic in qyParm_user_list) {
            
            QYCLA_VoiceRoomBaseUserModel *tuser = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:dic];
            NSString *bxstring = [data objectForKey:kHMD("treasure_name")];
            
            JPGiftModel *qyParm_giftModel = [[JPGiftModel alloc] init];
            qyParm_giftModel.single_duration = single_duration;
            qyParm_giftModel.userIcon = qyParm_fuser.user_avatar;
            qyParm_giftModel.userName = qyParm_fuser.user_nickname;
            qyParm_giftModel.giftName = qyParm_gift_name;
            qyParm_giftModel.sendUserName = tuser.user_nickname;
            qyParm_giftModel.giftImage = qyParm_gift_logo;
            qyParm_giftModel.giftId = qyParm_gift_id;
            qyParm_giftModel.defaultCount = 0;
            qyParm_giftModel.sendCount = qyParm_gift_number.integerValue;
            qyParm_giftModel.bxKey = bxstring.isNotBlank ? @(arc4random() % 1000).stringValue : @"";
            
            qyParm_detailModel.from_user_avatar = qyParm_fuser.user_avatar;
            qyParm_detailModel.to_user_avatar = tuser.user_avatar;
            qyParm_detailModel.from_user_name = qyParm_fuser.user_nickname;
            qyParm_detailModel.to_user_name = tuser.user_nickname;
            if (qyParm_detailModel) {
                qyParm_giftModel.detailModel = [qyParm_detailModel yy_modelToJSONString];
            }
            if (treasure_number.isNotBlank) {
                qyParm_giftModel.treasure_number = treasure_number;
            }
            qyParm_giftModel.data = data;
            MJWeakSelf
            [[NSOperationQueue mainQueue] addOperationWithBlock:^{
                
                [[QYCLA_JPGiftShowManager sharedManager] showGiftViewWithBackView:weakSelf.view info:qyParm_giftModel completeBlock:^(BOOL finished, NSInteger qyParm_giftCount, JPGiftModel *model) {
                    
                    if (finished) {
                        
                        //不关闭 全屏特效
                        if (![self needCloseEffects]) {
                            if (model.detailModel.isNotBlank) {
                                QYCLA_BaseGiftDetailModel *qyParm_giftModel = [QYCLA_BaseGiftDetailModel yy_modelWithJSON:model.detailModel];
                                [weakSelf.animatedView qyFunc_showAnimatedWithModel:qyParm_giftModel];
                            }
                        }
                        
                        if (treasure_number.isNotBlank) {
                            [weakSelf.qyParm_giftSpreadView qyFunc_showSpreadAnimationWithData:model.data];
                        }
                        
                        if (qyParm_giftCount > 0) {
                            NSMutableDictionary *senddic = [NSMutableDictionary dictionaryWithDictionary:model.data];
                            [senddic setValue:@(qyParm_giftCount).stringValue forKey:kHMD("gift_number")];
                            [[NSNotificationCenter defaultCenter] postNotificationName:YZERoomSendGiftNotification2 object:senddic];
                        }
                     
                    }
                }];
                
            }];
        }
    }
}

//宝箱2 宝箱现在只能送一个人
- (void)qyFunc_roomGiftMessage2:(NSDictionary *)noti {
    
    NSDictionary *data = noti;
    [self refreshGiftValue:data];

    QYCLA_VoiceRoomBaseUserModel *qyParm_fuser = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:[data valueForKey:@"fuser"]];
    NSArray *qyParm_user_list = [data valueForKey:@"user_list"];
    
    QYCLA_VoiceRoomBaseUserModel *tuser;
    for (NSDictionary *dic in qyParm_user_list) {
        tuser = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:dic];
        if (tuser.user_id.intValue > 0) {
            break;
        }
    }
    
    NSString *bxstring = [data objectForKey:kHMD("treasure_name")];
    NSArray *gift_list = [data valueForKey:@"gift_list"];
    for (NSDictionary *giftInfo in gift_list) {
        QYCLA_BaseGiftDetailModel *qyParm_detailModel = [QYCLA_BaseGiftDetailModel yy_modelWithDictionary:giftInfo];

        
        NSString *json = [giftInfo valueForKey:kHMD("special_gift_json_url")];

        
        NSString *special_gift_json;
        NSString *treasure_number;
        
        if (qyParm_detailModel.gift_source.isNotBlank) {
            if (qyParm_detailModel.gift_magical_source.isNotBlank) {
                qyParm_detailModel.data = giftInfo;
            }
        } else if(json.isNotBlank){
            special_gift_json = [NSString stringWithContentsOfURL:[NSURL URLWithString:json] encoding:NSUTF8StringEncoding error:nil];
        } else {
            treasure_number = [NSString stringWithFormat:@"%@", [giftInfo valueForKey:@"treasure_number"]];
        }

        JPGiftModel *qyParm_giftModel = [[JPGiftModel alloc] init];
        qyParm_giftModel.single_duration = qyParm_detailModel.single_duration;
        qyParm_giftModel.userIcon = qyParm_fuser.user_avatar;
        qyParm_giftModel.userName = qyParm_fuser.user_nickname;
        qyParm_giftModel.giftName = qyParm_detailModel.gift_name;
        qyParm_giftModel.sendUserName = tuser.user_nickname;
        qyParm_giftModel.giftImage = qyParm_detailModel.gift_logo;
        qyParm_giftModel.giftId = qyParm_detailModel.gift_id;
        qyParm_giftModel.defaultCount = 0;
        qyParm_giftModel.sendCount = qyParm_detailModel.gift_number.integerValue;
        qyParm_giftModel.bxKey = bxstring.isNotBlank ? @(arc4random() % 1000).stringValue : @"";

        
        qyParm_detailModel.from_user_avatar = qyParm_fuser.user_avatar;
        qyParm_detailModel.to_user_avatar = tuser.user_avatar;
        qyParm_detailModel.from_user_name = qyParm_fuser.user_nickname;
        qyParm_detailModel.to_user_name = tuser.user_nickname;
        if (qyParm_detailModel) {
            qyParm_giftModel.detailModel = [qyParm_detailModel yy_modelToJSONString];
        }
        
        
        if (treasure_number.isNotBlank) {
            qyParm_giftModel.treasure_number = treasure_number;
        }
        qyParm_giftModel.data = giftInfo;
        MJWeakSelf
        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
            
            [[QYCLA_JPGiftShowManager sharedManager] showGiftViewWithBackView:weakSelf.view info:qyParm_giftModel completeBlock:^(BOOL finished, NSInteger qyParm_giftCount, JPGiftModel *model) {
                
                if (finished) {
                    
                    if (![self needCloseEffects]) {
                        //全屏动画
                        if (model.detailModel.isNotBlank) {
                            QYCLA_BaseGiftDetailModel *qyParm_giftModel = [QYCLA_BaseGiftDetailModel yy_modelWithJSON:model.detailModel];
                            [weakSelf.animatedView qyFunc_showAnimatedWithModel:qyParm_giftModel];
                        }
                    }
                    
                    if (treasure_number.isNotBlank) {
                        [weakSelf.qyParm_giftSpreadView qyFunc_showSpreadAnimationWithData:model.data];
                    }
                   
                }
            }];
        }];
    }
    if(gift_list.count > 0){
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            NSMutableDictionary *senddic = [NSMutableDictionary dictionaryWithDictionary:data];
            [[NSNotificationCenter defaultCenter] postNotificationName:YZERoomSendGiftNotification3 object:senddic];
        });
    }
}


- (BOOL)needCloseEffects {
    return [QYCLA_UserDefaults qyFunc_needCloseEffects] || self.qyParm_baseModel.isInGame;
}

- (void)showDrawGift:(NSString *)json {
    
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = [QYCLA_BaseGiftDetailModel new];
    qyParm_detailModel.gift_draw_flg = @"Y";




    NSArray *poinArr = [NSArray yy_modelArrayWithClass:[GiftCoordinateModel class] json:json];
    qyParm_detailModel.pointArr = [NSMutableArray arrayWithArray:poinArr];
    [self.animatedView qyFunc_showAnimatedWithModel:qyParm_detailModel];
}

- (void)qyFunc_userJoinRoom:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];

    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];

//    NSArray *jwMount = @[@"骑士",@"男爵",@"子爵",@"伯爵",@"侯爵",@"公爵",@"君王"];
    if ([qyParm_userModel.user_rich_level integerValue] > self.qyParm_baseModel.user_enter_room_scroll_rich_level) {
        [self.qyParm_enterView qyFunc_addNewEnterWithUserInfo:qyParm_userModel];
    }
}

- (void)qyFunc_showFullRedBag:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    NSString *qyParm_room_name = [data valueForKey:kHMD("room_name")];

    NSString *room_id = [data valueForKey:@"room_id"];



    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    [self.qyParm_redBagView qyFunc_addNewRedBagWithData:@{kHMD("room_name"):qyParm_room_name,@"room_id":room_id,kHMD("userName"):qyParm_userModel.user_nickname}];



}


- (void)qyFunc_roomBeInvited:(NSNotification *)noti {
    NSString *title = @"是否接受主播的互动邀请";
    NSDictionary *data = noti.object;
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id] && [user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:title leftTitle:@"取消" leftAction:^{
            [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/sendRejectUpperSeat") pamameters:@{@"room_id":self.qyParm_baseModel.room_id,@"client_send_flg":@"Y"} qySucHandler:^(id  _Nonnull responseObject) {



                if (responseObject[@"d"][kPushData]) {



                    [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:responseObject[@"d"][kPushData] groupId:self.qyParm_baseModel.room_id];



                }

            } qyFiaHandler:^(NSError * _Nonnull error) {
            }];
        } rightRititle:@"确认" rightAction:^{
            [self qyFunc_enterSeatWithSeat_number:seat_number];
        }];

        
    }
}

- (void)qyFunc_seatEmoticon:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        NSString *emoticon_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"emoticon_id"]];
        NSString *seat_emoticon_gif = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_emoticon_gif"]];
        NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
        NSString *seat_emoticon_name = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_emoticon_name"]];
        
        if (seat_number.isNotBlank) {
            [self.qyParm_seatContainerView qyFunc_showEmoticonWithSeatNumber:seat_number emoticon_id:emoticon_id emoticon_name:seat_emoticon_name emoticon_gift:seat_emoticon_gif];
        }
    }
}


- (void)qyFunc_seatUserChangeInfo:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        NSInteger seat_number = [[data valueForKey:@"seat_number"] integerValue];


        QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
        if (seat_number >= 0 && seat_number <= self.qyParm_baseModel.room_seat.count) {
            
            YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat.firstObject;
            for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
                if ([model.room_seat_number isEqualToString:@(seat_number).stringValue]) {
                    qyParm_seatModel = model;
                    break;
                }
            }
            if ([qyParm_seatModel.user_id isEqualToString:qyParm_userModel.user_id]) {
                qyParm_seatModel.user_nickname = qyParm_userModel.user_nickname;
                qyParm_seatModel.user_avatar = qyParm_userModel.user_avatar;
                qyParm_seatModel.user_avatar_frame = qyParm_userModel.user_avatar_frame;
                qyParm_seatModel.user_sound_wave_source = qyParm_userModel.user_sound_wave_source;
                if (seat_number > 0) {
                    [self.qyParm_seatContainerView qyFunc_updateSeatUserInfoWithSeatModel:qyParm_seatModel];
                }
            }
        }
    }
}


    
- (BOOL)qyParm_canShow:(NSDictionary *)data{
    if ([data objectForKey:@"room_id"]) {


        if ([[NSString stringWithFormat:@"%@",[data objectForKey:@"room_id"]] isEqualToString:self.qyParm_baseModel.room_id]) {
            return true;
        }
    }
    return false;
}
    
- (void)qyFunc_superGift:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    [self.qyParm_eggGiftView qyFunc_showSuperGiftViewWithData:data];
    
}


- (void)qyFunc_showAnimateForGift:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    [self.qyParm_eggGiftView qyFunc_showAnimateWithData:data];
    
}



- (void)qyFunc_seatCountDown:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
    NSInteger count_down_second = [[data valueForKey:kHMD("count_down_second")] integerValue];

    NSString *open_flg = [data valueForKey:kHMD("open_flg")];

    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    NSInteger seatNumber = [seat_number integerValue];
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat.firstObject;
    for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
        if ([model.room_seat_number isEqualToString:@(seatNumber).stringValue]) {
            qyParm_seatModel = model;
            break;
        }
    }

    if ([open_flg isEqualToString:@"Y"]) {




        qyParm_seatModel.room_seat_count_down_duration = count_down_second;
    } else {
        qyParm_seatModel.room_seat_count_down_duration = 0;
    }
    [self.qyParm_seatContainerView qyFunc_updateSeatUserInfoWithSeatModel:qyParm_seatModel];
}


- (void)qyFunc_clearSeatHoney:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    if ([data valueForKey:kHMD("room_friend_hat_info")]) {

        YZEVoiceRoomBaseDatingHatModel *hatModel = [YZEVoiceRoomBaseDatingHatModel qyFunc_modelWithJson:[data valueForKey:kHMD("room_friend_hat_info")]];

        self.qyParm_baseModel.room_friend_hat_info = hatModel;
    }
    if ([data valueForKey:kHMD("room_team_battles_value")]) {

        YZEVoiceRoomBaseTeamBattleModel *batModel = [YZEVoiceRoomBaseTeamBattleModel qyFunc_modelWithJson:[data valueForKey:kHMD("room_team_battles_value")]];

        self.qyParm_baseModel.room_team_battles_value = batModel;
        [self.qyParm_seatContainerView qyFunc_updateBattleValue:batModel];
    }
    NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
    if ([seat_number isEqualToString:@"-1"]) {

        return;
    }
    NSInteger seatNumber = [seat_number integerValue];
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat.firstObject;
    for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
        if ([model.room_seat_number isEqualToString:@(seatNumber).stringValue]) {
            qyParm_seatModel = model;
            break;
        }
    }
    qyParm_seatModel.room_friend_hat_info = self.qyParm_baseModel.room_friend_hat_info;
    qyParm_seatModel.room_seat_heart_value = @"0";
    [self.qyParm_seatContainerView qyFunc_updateSeatUserInfoWithSeatModel:qyParm_seatModel];
    
}

- (void)qyFunc_batchLeaveRoomSeat:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    NSArray *leave_seat_number_list = [data valueForKey:kHMD("leave_seat_number_list")];

    for (NSInteger i = 0; i < leave_seat_number_list.count; i++) {
        NSDictionary *dic = leave_seat_number_list[i];
        NSString *room_seat_number = [NSString stringWithFormat:@"%@", [dic valueForKey:@"room_seat_number"]];
        NSMutableDictionary *dictionaray = [NSMutableDictionary dictionaryWithDictionary:data];
        dictionaray[@"seat_number"] = room_seat_number;

        [self qyFunc_leaveSeatWithIsHost:YES data:dictionaray];
    }
    
    //席位变化的时候 实时更新弹框里面的任务列表
     [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}

- (void)qyFunc_roomNextStep:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    NSInteger room_step = [[data valueForKey:kHMD("room_step")] integerValue];

    self.qyParm_baseModel.room_step = room_step;
    if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
        YZEVoiceRoomBaseRoomSeatModel *host = self.qyParm_baseModel.room_seat.firstObject;
        host.room_seat_heart_value = @"0";




    }
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend]) {
       
    }
    [self qyFunc_setData];
}





- (void)XZ_jwShowView:(NSNotification *)noti {
    NSDictionary *qyParm_dict = noti.object;
    [self.qyParm_jwCongratulationsView qyFunc_addjwWithModel:[XZPushNobiltyModel qyFunc_modelWithJson:qyParm_dict]];
}



- (void)qyFunc_addRouter {
    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:kHMD("liveroom_more_show_edit_notice") toHandler:^(NSDictionary *routerParameters) {

        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_LiveEditTitleView *qyParm_editView = [[QYCLA_LiveEditTitleView alloc] initWithFrame:vc.view.bounds];
        if (weakSelf.qyParm_baseModel.room_notice_word.isNotBlank) {
            [qyParm_editView setReqParm:weakSelf.qyParm_baseModel.room_notice_word];
        }
        [qyParm_editView setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
            if (qyParm_str.isNotBlank && qyParm_str.length > 0) {
                NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                parameters[@"room_id"] = weakSelf.qyParm_baseModel.room_id;



                parameters[kHMD("notice_word")] = qyParm_str;

                
                [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setNotice") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

                    NSMutableDictionary *data = [NSMutableDictionary dictionary];
                    data[@"room_id"] = weakSelf.qyParm_baseModel.room_id;



                    data[kHMD("room_notice_word")] = qyParm_str;

                    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOUpdateNoticeSuccessNotification object:data];

                    [Toast showTipsViewWithString:@"修改成功"];
                } qyFiaHandler:^(NSError * _Nonnull error) {
                } showLoading:YES];
            }
        }];
        [vc.view addSubview:qyParm_editView];
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("liveroom_more_show_edit_bg") toHandler:^(NSDictionary *routerParameters) {


        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_LiveEditBgView *qyParm_editView = [[QYCLA_LiveEditBgView alloc] initWithFrame:vc.view.bounds];
        [qyParm_editView setReqParm:weakSelf.qyParm_baseModel.room_background];
        [qyParm_editView setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
            [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("room/live/settingRoomBackground") pamameters:@{@"room_id":weakSelf.qyParm_baseModel.room_id,kHMD("room_background"):qyParm_str} qySucHandler:^(id  _Nonnull responseObject) {



                [Toast showTipsViewWithString:@"修改成功"];
            } qyFiaHandler:^(NSError * _Nonnull error) {
            }];
        }];
        [vc.view addSubview:qyParm_editView];
    }];

   
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCONeedCloseEffectsRouter toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        BOOL needCloseEffects = [[userInfo valueForKey:kHMD("need_close_effects")] boolValue];

        weakSelf.animatedView.hidden = needCloseEffects;
        weakSelf.qyParm_giftSpreadView.hidden = needCloseEffects;
    }];
    
    
//    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomLiveClickCPRight toHandler:^(NSDictionary *routerParameters) {
//
//        if (weakSelf.qyParm_baseModel.like_cp.cp_user_id.isNotBlank&&![weakSelf.qyParm_baseModel.like_cp.cp_user_id isEqualToString:@"0"]) {
//
//            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
//            parameters[@"user_id"] = weakSelf.qyParm_baseModel.like_cp.cp_user_id;
//            [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
//        }else{
//            UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(286), kScaleWidth(206))];
//            UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("cp_rule_bg"))];
//
//            [view addSubview:qyParm_img];
//            [qyParm_img whc_AutoSize:0 top:0 right:0 bottom:0];
//            [LEEAlert alert].config
//            .LeeBackGroundColor([UIColor clearColor])
//            .
//        LeeHeaderColor([UIColor clearColor])
//            .LeeAddCustomView(^(LEECustomView *custom) {
//                custom.view = view;
//                custom.positionType = LEECustomViewPositionTypeCenter;
//            })
//            .LeeMaxWidth(kScaleWidth(286))
//            .LeeClickBackgroundClose(YES)
//            .LeeShow();
//        }
//    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_WQWPKViewChangeHeight toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        weakSelf.qyParm_pkHeight = data[kHMD("height")];

        [weakSelf.view setNeedsLayout];
        [weakSelf.view layoutIfNeeded];
        
        if (weakSelf.qyParm_pkHeight.isNotBlank && ![weakSelf.qyParm_pkHeight isEqualToString:@"0"]) {
            weakSelf.qyParm_baseModel.in_room_pk_flg = @"Y";
        }else{
            weakSelf.qyParm_baseModel.in_room_pk_flg = @"N";
        }
        [weakSelf.qyParm_seatContainerView qyFunc_setViewDataWithModel:weakSelf.qyParm_baseModel];

        
        void (^blockb)(CGFloat y) = data[kHMD("block")];

        blockb(weakSelf.qyParm_seatContainerView.bottom);
        
        weakSelf.qyParm_changePKY = blockb;
        
        if(weakSelf.allnoticeBlock){
            weakSelf.allnoticeBlock(weakSelf.messageVc.view.mj_y - weakSelf.qyParm_noticeHeight.integerValue);
        }
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_WQWAllNoticeViewChangeHeight") toHandler:^(NSDictionary *routerParameters) {

        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        weakSelf.qyParm_noticeHeight = data[kHMD("height")];

        [weakSelf.view setNeedsLayout];
        [weakSelf.view layoutIfNeeded];
        if (data[kHMD("block")]) {
            weakSelf.allnoticeBlock = data[kHMD("block")];
            @try {
                weakSelf.allnoticeBlock(weakSelf.messageVc.view.mj_y - weakSelf.qyParm_noticeHeight.integerValue);
            } @catch (NSException *exception) {
                kLog(@"fa");
            } @finally {
            }
        }
    }];

}

- (void)helloActionWithView:(UIView *)view {
    MJWeakSelf;
    [self showMenuView:@"看这，我在这里哦～" showImage:nil showView:view qyParm_bgColor:kColor(0xFD84EF) textColor:[UIColor whiteColor] menuH:kScaleWidth(22) radius:2 loginBlock:^{
        [weakSelf.qyParm_menuView dismiss];
    }];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [weakSelf.qyParm_menuView dismiss];
    });
    
}



- (void)qyFunc_deallocOpration {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    

}


- (void)qyFunc_refreshRank:(NSString *)qyParm_rank {
    [self.qyParm_headFuncView.qyParm_hotBtn setTitle:kstrForMat(@" ", qyParm_rank) forState:(UIControlStateNormal)];

}

- (void)stopRedTime {
    [self.qyParm_redTimer stop];
    self.qyParm_redTimer = nil;
}



- (QYCLA_ActivityView *)qyParm_activityView {
    
    if (!_qyParm_activityView) {
        QYCLA_ActivityView *qyParm_activityView = [[QYCLA_ActivityView alloc] init];
        _qyParm_activityView = qyParm_activityView;
    }
    return _qyParm_activityView;
}

- (UIButton *)rightZhankaiBtn{
    if (!_rightZhankaiBtn) {
        UIButton *righBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(14) title:@"展开"];
        [righBtn setTitle:@"收起" forState:UIControlStateSelected];
        [righBtn addTarget:self action:@selector(touchZhankai:) forControlEvents:UIControlEventTouchUpInside];
        righBtn.hidden = true;
        _rightZhankaiBtn = righBtn;
    }
    return _rightZhankaiBtn;
}

- (UIView *)rightListView{
    if (!_rightListView) {
        UIView *rightView = [UIView new];
        _rightListView = rightView;
    }
    return _rightListView;
}



- (QYCLA_VoiceRoomHitEggGetGiftView *)qyParm_eggGiftView {
    if (!_qyParm_eggGiftView) {
        QYCLA_VoiceRoomHitEggGetGiftView *qyParm_eggGiftView = [[QYCLA_VoiceRoomHitEggGetGiftView alloc] init];
        qyParm_eggGiftView.room_id = self.qyParm_baseModel.room_id;
        qyParm_eggGiftView.userInteractionEnabled = false;
        
        CGFloat backgroundImageViewW = kScaleWidth(360);
        CGFloat backgroundImageViewH = kScaleWidth(80);
        CGFloat backgroundImageViewX = (kWidth - backgroundImageViewW) * 0.5;
        CGFloat backgroundImageViewY = kScaleWidth(8);
        qyParm_eggGiftView.frame = CGRectMake(backgroundImageViewX, backgroundImageViewY, backgroundImageViewW, backgroundImageViewH);
        
        [self.view addSubview:qyParm_eggGiftView];
        _qyParm_eggGiftView = qyParm_eggGiftView;
    }
    return _qyParm_eggGiftView;
}



- (QYCLA_EnterRoomAnimationView *)qyParm_enterView {
    if (!_qyParm_enterView) {
        _qyParm_enterView = [[QYCLA_EnterRoomAnimationView alloc] init];
        [self.view addSubview:_qyParm_enterView];
        [self.view insertSubview:self.qyParm_enterView aboveSubview:self.messageVc.view];
    }
    return _qyParm_enterView;
}

- (QYCLA_VoiceRoomRedBagAnimationView *)qyParm_redBagView {
    if (!_qyParm_redBagView) {
        _qyParm_redBagView = [[QYCLA_VoiceRoomRedBagAnimationView alloc] init];
        CGFloat enterViewX = 0;
        CGFloat enterViewY = kScaleWidth(42);
        CGFloat enterViewW = self.view.width;
        CGFloat enterViewH = 0;
        self.qyParm_redBagView.frame = CGRectMake(enterViewX, enterViewY/2, enterViewW,enterViewH);
        [self.view addSubview:_qyParm_redBagView];
    }
    return _qyParm_redBagView;
}

- (QYCLA_AnimatedGiftView *)animatedView {
    if (!_animatedView) {
        QYCLA_AnimatedGiftView *animatedView = [[QYCLA_AnimatedGiftView alloc] init];
        animatedView.frame = CGRectMake(0, 0, kWidth, kHeight);
        animatedView.userInteractionEnabled = false;
        _animatedView = animatedView;
    }
    return _animatedView;
}



- (QYCLA_GifFaceView *)qyParm_faceView {
    if (!_qyParm_faceView) {
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_GifFaceView *qyParm_faceView = [[QYCLA_GifFaceView alloc] initWithFrame:vc.view.bounds];
        qyParm_faceView.baseModel = self.qyParm_baseModel;
        [vc.view addSubview:qyParm_faceView];
        _qyParm_faceView = qyParm_faceView;
    }
    return _qyParm_faceView;
}


- (void)dealloc {
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    [self.animatedView qyFunc_hideView];
    
    kLog(@"---%@销毁了", self);
}


- (QYCLA_VoiceRoomGiftSpreadView *)qyParm_giftSpreadView {
    if (!_qyParm_giftSpreadView) {
        QYCLA_VoiceRoomGiftSpreadView *qyParm_giftSpreadView = [[QYCLA_VoiceRoomGiftSpreadView alloc] init];
        qyParm_giftSpreadView.qyParm_baseModel = self.qyParm_baseModel;
        qyParm_giftSpreadView.qyParm_seatView = self.qyParm_seatContainerView;
        qyParm_giftSpreadView.userInteractionEnabled = false;
        _qyParm_giftSpreadView = qyParm_giftSpreadView;
    }
    return _qyParm_giftSpreadView;
}



- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    CGFloat hostViewX = 0;
    CGFloat hostViewY = 0;
    CGFloat hostViewW = self.view.width - hostViewX * 2;
    CGFloat hostViewH = kScaleWidth(34);
    
    
    if (self.qyParm_baseModel.isInGame) {
        hostViewH = kScaleWidth(24);
    }

    
    self.qyParm_headFuncView.frame = CGRectMake(hostViewX, hostViewY, hostViewW, hostViewH);

    self.qyParm_startLiveView.frame = CGRectMake(kScaleWidth(42), hostViewY + 20, kScaleWidth(292), kScaleWidth(162));

    
    CGFloat seatContainerViewX = 0;
    CGFloat seatContainerViewY = self.qyParm_headFuncView.bottom;
    CGFloat seatContainerViewW = self.view.width - seatContainerViewX * 2;
    CGFloat seatContainerViewH = 0;

    
    if (self.qyParm_baseModel.isInGame) {
         seatContainerViewH = kScaleWidth(60);
    }else{
//        if (self.qyParm_pkHeight.isNotBlank && ![self.qyParm_pkHeight isEqualToString:@"0"]) {
//            seatContainerViewH = kScaleWidth(50);
//        }else{
            if (self.qyParm_baseModel.is_MyLive) {
                if ([self.qyParm_baseModel.can_use_seat_count integerValue]+1 > 5) {
                    seatContainerViewH = kScaleWidth(200);
                }else{
                    seatContainerViewH = kScaleWidth(100);
                }
            }else{
                if (self.qyParm_baseModel.effectiveSeat > 4) {
                    seatContainerViewH = kScaleWidth(200);
                }else if(self.qyParm_baseModel.effectiveSeat == 0){
                    if (!self.qyParm_startLiveView.hidden) {
                        seatContainerViewH = kScaleWidth(100);
                    }
                }else{
                    seatContainerViewH = kScaleWidth(100);
                }
            }
            if (seatContainerViewH > 0) {
                seatContainerViewH -= kScaleWidth(10);
            }
//        }
    }

    
    self.qyParm_seatContainerView.frame = CGRectMake(seatContainerViewX,  seatContainerViewY, seatContainerViewW, seatContainerViewH);
    
    
    
    CGFloat functionViewH = kScaleWidth(35);
    CGFloat functionViewX = 0;
    CGFloat functionViewY = self.view.height - functionViewH - kScaleWidth(14) - kSafeAreaBottomHeight;
    CGFloat functionViewW = self.view.width;
    self.qyParm_functionView.frame = CGRectMake(functionViewX, functionViewY, functionViewW, functionViewH);
    
    
    
    
    CGFloat messageVcX = 0;
    CGFloat messageVcW = self.view.width;
    
    CGFloat messageVcY = self.qyParm_seatContainerView.bottom;

    if (!self.qyParm_startLiveView.hidden) {
        messageVcY += kScaleWidth(70);
    }
    

    if (self.qyParm_pkHeight.isNotBlank && ![self.qyParm_pkHeight isEqualToString:@"0"]) {
        NSInteger heightpk = self.qyParm_pkHeight.integerValue;
        messageVcY += heightpk;
        self.qyParm_headTopicView.width = 0;
    }else{
        self.qyParm_headTopicView.origin = CGPointMake(kMargin16,seatContainerViewH>0? messageVcY:seatContainerViewY);
        self.qyParm_headTopicView.width = messageVcW - kMargin16*2;
        messageVcY = self.qyParm_headTopicView.bottom ;
    }

    
    if (self.qyParm_noticeHeight.isNotBlank && ![self.qyParm_noticeHeight isEqualToString:@"0"]) {
        NSInteger heightpk = self.qyParm_noticeHeight.integerValue;
        messageVcY += heightpk + 10;
    }
    CGFloat messageVcH = functionViewY  - messageVcY;
    
    
    
    if (self.qyParm_baseModel.isInGame) {
        messageVcH = kScaleWidth(67);
        messageVcY = self.qyParm_functionView.mj_y - messageVcH;
    }

    
    self.messageVc.view.frame = CGRectMake(messageVcX, messageVcY, messageVcW, messageVcH);

    
    CGFloat enterViewX = 0;
    CGFloat enterViewY = kScaleWidth(90);
    CGFloat enterViewW = self.view.width;
    CGFloat enterViewH = kScaleWidth(90);
    self.qyParm_enterView.frame = CGRectMake(enterViewX, enterViewY, enterViewW, enterViewH);
    self.qyParm_btwOnseatAnimView.frame = self.view.bounds;

    
    CGFloat otherViewH = kHeight;
//    self.qyParm_goRoomView.frame = CGRectMake(enterViewX, enterViewY, enterViewW, otherViewH);
    self.qyParm_jwCongratulationsView.frame = CGRectMake(enterViewX, enterViewY, enterViewW, otherViewH);
}


- (UIModalPresentationStyle)adaptivePresentationStyleForPresentationController:(UIPresentationController *)controller {
    return UIModalPresentationNone;
}


- (UIView *)qyParm_startLiveView{
    if (!_qyParm_startLiveView) {
        UIView *view = [UIView new];
        view.layer.cornerRadius = 5;
        view.layer.masksToBounds = true;
        UIImageView *bgimg = [UIImageView new];
        bgimg.contentMode = UIViewContentModeScaleAspectFill;
        [view addSubview:bgimg];
        bgimg.tag = 555;
        [bgimg whc_AutoSize:0 top:0 right:0 bottom:0];
        
        UIView *bgimg2 = [UIView new];
        bgimg2.backgroundColor = kRGBColor(0x000000, 0.5);
        [view addSubview:bgimg2];
        [bgimg2 whc_AutoSize:0 top:0 right:0 bottom:0];

        UILabel *lab  = [UILabel new];
        lab.textColor = [UIColor whiteColor];
        lab.font = kGlobelRegularFont(12);
        lab.tag = 556;
        [view addSubview:lab];
        lab.whc_TopSpace(8).whc_LeftSpace(8);
        
        UIButton *but = [UIButton new];
        [but setBackgroundColor:kThemeColor];
        [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [but.titleLabel setFont:kGlobelRegularFont(12)];
        [but setTitle:@"立即开播" forState:UIControlStateNormal];
        [view addSubview:but];
        but.whc_Center(0, 0).whc_Size(kScaleWidth(80), kScaleWidth(25));
        kCornerViewBorderRadius(but, kScaleWidth(12), 0, [UIColor clearColor]);
        [but addTarget:self action:@selector(startLiveClick) forControlEvents:UIControlEventTouchUpInside];
        but.tag = 9999;
        _qyParm_startLiveView = view;
    }
    return _qyParm_startLiveView;
}

- (void)startLiveClick {
    [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];
    
    QYCLA_CreateLiveRoomVC *vc = [QYCLA_CreateLiveRoomVC new];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
}

- (QYCLA_XZTimeCountdown *)qyParm_redTimer{
    if (!_qyParm_redTimer) {
        _qyParm_redTimer = [[QYCLA_XZTimeCountdown alloc]init];
    }
    return _qyParm_redTimer;
}

- (QYCLA_XZFreeHeartView *)qyParm_heartView {
    if (!_qyParm_heartView) {
        _qyParm_heartView = [[QYCLA_XZFreeHeartView alloc] init];
    }
    return _qyParm_heartView;
}
- (QYCLA_XZFreeHeartView *)qyParm_fanstView {
    if (!_qyParm_fanstView) {
        _qyParm_fanstView = [[QYCLA_XZFreeHeartView alloc] init2];
        _qyParm_fanstView.hidden = true;
        MJWeakSelf
        [QYCLA_MGJRouter registerURLPattern:kHMD("fanstFreegiftViewshow") toHandler:^(NSDictionary *routerParameters) {

            NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
            if (weakSelf.qyParm_fanstView.hidden) {
                weakSelf.qyParm_fanstView.hidden = false;
                if ([userInfo valueForKey:@"time"]) {

                    weakSelf.qyParm_fanstView.time = [userInfo valueForKey:@"time"];

                }else{
                    weakSelf.qyParm_fanstView.time = weakSelf.qyParm_baseModel.fans_group_gift_duration;
                }
            }
        }];
    }
    return _qyParm_fanstView;
}

- (QYCLA_LiveRoomTopicDetailView *)qyParm_headTopicView{
    if (!_qyParm_headTopicView) {
        _qyParm_headTopicView = [[QYCLA_LiveRoomTopicDetailView alloc] init];
    }
    return _qyParm_headTopicView;
}

- (NSMutableArray *)qyParm_giftArr {
    if (!_qyParm_giftArr) {
        _qyParm_giftArr = @[].mutableCopy;
    }
    return _qyParm_giftArr;
}

-(SDAnimatedImageView *)teamBtn{
    if (!_teamBtn){
        _teamBtn = [SDAnimatedImageView new];
        [_teamBtn setImage:[UIImage imageNamed:@"game_icon_tea"]];
        _teamBtn.userInteractionEnabled = true;
        [_teamBtn addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(showTeaHuiView)]];
        [self.view addSubview:_teamBtn];
    }
    return _teamBtn;
}
- (void)showTeaHuiView {
    [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewGameTeaHui")];
}
@end

