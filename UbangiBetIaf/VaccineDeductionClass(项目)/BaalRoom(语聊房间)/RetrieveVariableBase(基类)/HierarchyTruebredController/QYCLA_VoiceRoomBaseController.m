#import <CoreData/CoreData.h>
#import "QYCLA_VoiceRoomBaseController.h"
#import "QYCLA_VoiceRoomOnlineMainController.h"
#import "QYCLA_VoiceRoomMusicTool.h"

#import "QYCLA_VoiceRoomLiveVC.h"
#import "QYCLA_LiveTopNavView.h"
#import "QYCLA_WQWPlayMusicView.h"


#import "LEEAlert.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_VoiceRoomInteractController.h"
#import "QYCLA_VoiceRoomChatController.h"
#import "QYCLA_VoiceRoomBaseNavigationView.h"
#import "QYCLA_VoiceRoomMoreView.h"
#import "QYCLA_SetRoomController.h"
#import "QYCLA_VoiceRoomTagsView.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_VoiceRoomInputView.h"
#import "QYCLA_VoiceRoomFastReplyView.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_VoiceRoomCardView.h"
#import "QYCLA_VoiceRoomInputMaskView.h"
#import "QYCLA_VoiceRoomGiftMaskView.h"
#import "QYCLA_VoiceRoomInviteController.h"

#import "QYCLA_VoiceRoomInfoController.h"
#import "QYCLA_RankBaseController.h"
#import "QYCLA_VoiceRoomMusicTool.h"
#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_RoomBackgroundImageview.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "QYCLA_AvatarDecorationDetailController.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_VoiceRoomPrivateChatListView.h"
#import "QYCLA_VoiceRoomGiftController.h"
#import "QYCLA_VoiceRoomHoneyController.h"
#import "TYPageControl.h"
#import "QYCLA_InviteFriendController.h"
#import "QYCLA_GuardRankController.h"
#import "QYCLA_RadioChooseGuardTypeView.h"
#import "QYCLA_VoiceRoomNewbieGuideView.h"

#import <ZegoExpressEngine/ZegoExpressEngine.h>
#import "QYCLA_RedPacketAnimationView.h"
#import "QYCLA_RedPacketModel.h"
#import "QYCLA_MyCoinController.h"
#import "QYCLA_TaskMainVC.h"
#import "QYCLA_AvatarDecorationDetailController.h"
#import "QYCLA_MountsDecorationDetailController.h"
#import "QYCLA_BubbleDecorationDetailController.h"
#import "QYCLA_HS_MyDecorateController.h"
#import "QYCLA_TaskMainVC.h"

#import "QYCLA_XZMengxinChargePopView.h"
#import "QYCLA_WebBaseController.h"
#import "QYCLA_VoiceRoomGiftDrawView.h"
#import "QYCLA_NewOrderVC.h"
#import "QYCLA_SkillSharingHomeModel.h"

#import "QYCLA_RoomRedEnvelopesBaseVC.h"
#import "QYCLA_UserCertificationController.h"
#import "QYCLA_RedEnvelopesGetDetailVC.h"
#import "QYCLA_XZCollectionManager.h"
#import "QYCLA_XZCollectionRoomView.h"


#import "QYCLA_LiveRankMainView.h"

#import "QYCLA_AnnouncementAlertView.h"
#import "QYCLA_NamingShowUserListView.h"

#import "QYCLA_XZSoundListView.h"
#import "QYCLA_XZRoomHotDetailView.h"

#import "QYCLA_LiveNewbieGuideView.h"
#import "QYCLA_PartyGameListView.h"
#import "QYCLA_PartyGameListEditVC.h"
#import "QYCLA_TopicListMainView.h"

#import "QYCLA_PKListPopView.h"
#import "QYCLA_PKSmallBaseView.h"

#import "QYCLA_VoiceRoomPrivateChatDetailView.h"
#import "QYCLA_PrivateChatListBaseModel.h"
#import "QYCLA_GifFaceView.h"

#import "QYCLA_LiveFansMainView.h"
#import "QYCLA_XZDispatchRoomHostView.h"
#import "QYCLA_VoiceRoomSendNoticeView.h"
#import "QYCLA_WQWRoomAllNoticeView.h"
#import "SWEETGiftHeadLineModel.h"
#import "QYCLA_BaseEggView.h"
#import "QYCLA_WQWMiningBaseView.h"
#import "QYCLA_WQWGlodBaseView.h"
#import "QYCLA_WQWRotaryBaseView.h"
#import "QYCLA_JungleBagMainView.h"
#import "QYCLA_SVGPas.h"
#import "KSocketManager.h"
#import "QYCLA_UserMountView.h"
#import "QYCLA_RoomBaseScrollView.h"
#import "GameModel.h"
#import "PatterRuleViewController.h"
#import "QYCLA_PatterSeleteRetionView.h"
#import "QYCLA_PatterResultView.h"
#import "BindInfoModel.h"
#import "SaleResultView.h"
#import "TFGameView.h"
#import "VoiceRoomGameView.h"
#import "TFPalyEggView.h"

//#import "KSudGameTool.h"
//#import "QYRoomSudGameVC.h"

@interface QYCLA_VoiceRoomBaseController ()<UIScrollViewDelegate,YZEVoiceRoomGiftMaskViewDelegate,UIPopoverPresentationControllerDelegate,ZegoEventHandler>

@property(nonatomic, copy) NSString *qyParm_on_live_flg;

@property (nonatomic, weak) QYCLA_RoomBackgroundImageview *qyParm_backgroundImageView;
@property(nonatomic, strong) SVGAPlayer *qyParm_backWingsImage;

@property (nonatomic, weak) TYPageControl *pageControl;
@property (nonatomic, weak) UIScrollView *scrollView;

@property (nonatomic, weak) QYCLA_VoiceRoomOnlineMainController *qyParm_online;
@property (nonatomic, weak) QYCLA_VoiceRoomChatController *qyParm_chat;



/// 个播  派对
@property (nonatomic, strong) QYCLA_LiveTopNavView  *qyParm_liveTopNavView;
@property (nonatomic, weak) QYCLA_VoiceRoomBaseNavigationView  *qyParm_navigationView;

@property (nonatomic, weak) QYCLA_VoiceRoomInteractController *qyParm_interact;
@property (nonatomic, weak) QYCLA_VoiceRoomLiveVC *qyParm_live;

///

//@property (nonatomic, weak) QYRoomSudGameVC *gameVC;

///


@property (nonatomic, weak) QYCLA_VoiceRoomInputMaskView *qyParm_maskView;



/// 绘画模块
@property (nonatomic, weak) QYCLA_VoiceRoomGiftMaskView *qyParm_giftView;
@property (nonatomic, weak) QYCLA_VoiceRoomGiftDrawView *qyParm_giftDrawView;


/// 消息
@property (nonatomic, weak) QYCLA_VoiceRoomPrivateChatListView *qyParm_chatListView;
@property (nonatomic, weak) QYCLA_VoiceRoomPrivateChatDetailView *qyParm_DetailView;
/// 热聊
@property (nonatomic, strong) QYCLA_XZRoomHotDetailView *qyParm_hotDetailView;
@property (nonatomic, weak) UIImageView *qyParm_imNetStatusImageView;

@property (nonatomic, strong) dispatch_source_t qyParm_roomTimer;

@property (nonatomic, assign) CGFloat qyParm_heartTime;

@property (nonatomic, assign) CGFloat qyParm_followTime;

@property (nonatomic, assign) CGFloat qyParm_redPacketEndTime;

@property (nonatomic, assign) CGFloat qyParm_redPacketStartTime;
@property (nonatomic, weak) QYCLA_RedPacketAnimationView *qyParm_redPacket;
@property (nonatomic, assign) TNetStatus qyParm_lastNetStatus;

@property (nonatomic, assign) CGFloat qyParm_mengxinTime;

@property (nonatomic, assign) BOOL qyParm_isOpen;




@property (nonatomic, copy) NSString  *qyParm_playMusicPath;

@property (nonatomic, strong) QYCLA_PKSmallBaseView *qyParm_pkBaseView;
@property (nonatomic, strong) QYCLA_WQWRoomAllNoticeView *qyParm_allNoitceView;
@property (nonatomic, weak) QYCLA_UserMountView *qyParm_mountView;

@property (nonatomic, strong) NSMutableArray *qyParm_moreRoom;

@property(nonatomic, strong) NSDictionary *qyParm_newCardGiftData;


//拍拍房里面的关系View
@property (nonatomic,strong) QYCLA_PatterSeleteRetionView *seleteRetionView;
@property (nonatomic,strong) QYCLA_PatterResultView *patterResultView;

@property (nonatomic,strong) SaleResultView *bidingResultView;

//礼物弹框时候 列表变化时候的userid
@property (nonatomic,copy) NSString *user_id;

@property (nonatomic, assign) NSInteger defaltReason;

@end


static CGFloat const qyParm_heartTime = 10.0;

static CGFloat const qyParm_followTime = 30.0;

static CGFloat const qyParm_mengxinTime = 30;

@implementation QYCLA_VoiceRoomBaseController

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self.view endEditing:YES];
}
- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    
    if (JPSEInstance.qyParm_suspensionView != nil) {
        JPSEInstance.qyParm_suspensionView = nil;
    }
//    [self playGame];
    [self.qyParm_mountView qyFunc_startAnimation];
    if (self.qyParm_live != nil || self.qyParm_interact != nil) {
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            [self.qyParm_live.animatedView qyFunc_startAnimation];
        }else{
            [self.qyParm_interact.animatedView qyFunc_startAnimation];
        }
    }

    
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self subVCAppear];
    [UIApplication sharedApplication].idleTimerDisabled = YES;
    [IQKeyboardManager sharedManager].enableAutoToolbar = NO;
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = NO;
    
    [[IQKeyboardManager sharedManager]setKeyboardDistanceFromTextField:10];
}

- (void)subVCAppear{
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        [self.qyParm_live qyFunc_viewWillAppear];
    }else{
        [self.qyParm_interact qyFunc_viewWillAppear];
    }
    [QYCLA_MGJRouter openURL:@"wqw://vc/showCardAnim"];

}

- (void)subVCDisappear{
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        [self.qyParm_live qyFunc_viewWillDisappear];
    }else{
        [self.qyParm_interact qyFunc_viewWillDisappear];
    }
    [QYCLA_MGJRouter openURL:@"wqw://vc/hideCardAnim"];

}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self subVCDisappear];
    [UIApplication sharedApplication].idleTimerDisabled = NO;
    [IQKeyboardManager sharedManager].enableAutoToolbar = YES;
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = YES;
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(sendHi) object:nil];
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(hiddenTopNotice) object:nil];
}
- (void)sendHi {
    NSMutableArray *arr = [NSMutableArray array];
    for (YZEVoiceRoomBaseRoomSeatModel *model in self.qyParm_baseModel.room_seat) {
        [arr addObject:@{@"user_id":model.user_id,kHMD("user_gender"):model.user_gender}];
    }
    [QYCLA_CommonRequestManager qyFunc_userSendSayHiWithParameters:@{kHMD("say_hi_type"):kHMD("say_hi_type_enter_room"),kHMD("room_seat_list"):[arr yy_modelToJSONString]} qySucHandler:^{
    }];
}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    self.gk_interactivePopDisabled = true;
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_navigationBar.hidden = YES;
    self.defaltReason = 0;

    
    MJWeakSelf
    [QYCLA_MGJRouter registerURLPattern:kHMD("LiveOpenMusic/:musicPath") toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        weakSelf.qyParm_playMusicPath = data[kHMD("musicPath")];
        
    }];
    
    
    
    if (self.qyParm_baseModel.say_hi_stay_duration.integerValue > 0) {
        [self performSelector:@selector(sendHi) withObject:nil afterDelay:self.qyParm_baseModel.say_hi_stay_duration.integerValue];
    }
    
    
    self.qyParm_lastNetStatus = [QYCLA_YZEUIKit sharedInstance].qyParm_netStatus;

    self.qyParm_followTime = 0;
    [self qyFunc_addBackground];
    [self qyFunc_initAgoraSDK];
    [self qyFunc_setUpView];
    [self eiliao_setUpNavigationBar];
    [self qyFunc_addChildControllers];
    [self.scrollView setContentOffset:CGPointMake(self.view.width, 0) animated:NO];
    [self qyFunc_addChildVcView];
    [self qyFunc_addNotification];
    [self qyFunc_addHeartBeat];
    [self qyFunc_addRouter];
    [self postNotification];

    [self eiliao_setUpRedPacket];
    if (self.qyParm_baseModel.isInGame) {
        [self startGame];
    }
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [weakSelf qyFunc_getShowAllNotice];
    });

    if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && !self.qyParm_baseModel.isInGame) {
        QYCLA_VoiceRoomNewbieGuideView *new = [[QYCLA_VoiceRoomNewbieGuideView alloc] initWithFrame:self.view.bounds qyParm_baseModel:self.qyParm_baseModel];
        [self.view addSubview:new];
    }else{
        [QYCLA_MGJRouter registerURLPattern:kHMD("live_first_createLive_room") toHandler:^(NSDictionary *routerParameters) {
            
            QYCLA_LiveNewbieGuideView *new = [[QYCLA_LiveNewbieGuideView alloc] init];
            new.frame = weakSelf.view.bounds;
            [weakSelf.view addSubview:new];
        }];
    }
    self.qyParm_mountView.frame = self.view.bounds;
    self.qyParm_giftView.hidden = true;
    return;
    QYCLA_XZCollectionManager *qyParm_baseModel = [QYCLA_XZCollectionManager qyFunc_getUserModelWithRoomId:kstrForMat(self.qyParm_baseModel.room_id, kHMD("-Collection"))];
    
    if (qyParm_baseModel != nil) {
        qyParm_baseModel.roomCover = self.qyParm_baseModel.room_cover;
        qyParm_baseModel.roomName = self.qyParm_baseModel.room_name;
        qyParm_baseModel.roomId = self.qyParm_baseModel.room_id;
        qyParm_baseModel.isCollection = self.qyParm_baseModel.is_collect;
    } else {
        QYCLA_XZCollectionManager *manger = [[QYCLA_XZCollectionManager alloc] init];
        manger.roomCover = self.qyParm_baseModel.room_cover;
        manger.roomName = self.qyParm_baseModel.room_name;
        manger.roomId = self.qyParm_baseModel.room_id;
        manger.isCollection = self.qyParm_baseModel.is_collect;
        [QYCLA_XZCollectionManager qyFunc_storeUserModel:manger WithRoomId:kstrForMat(self.qyParm_baseModel.room_id, kHMD("-Collection"))];
        
    }
}


- (void)qyFunc_getShowAllNotice {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/getCurrentShowBroadcast") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];
        SWEETAllNoticeModel *model = [SWEETAllNoticeModel yy_modelWithDictionary:[d valueForKey:kHMD("row")]];

        if (model.broadcast_id.isNotBlank) {
            [weakSelf showAllNoticeView:model];
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

- (void)showAllNoticeView:(SWEETAllNoticeModel *)model {
    if (self.qyParm_baseModel.isInGame) {
        return;;
    }
    [self.qyParm_allNoitceView qyFunc_setDataModel:model];
    self.qyParm_allNoitceView.hidden = false;
    [self qyFunc_beginHideNotice:model.remove_time.integerValue];
}



- (void)qyFunc_addBackground {
    
    QYCLA_RoomBackgroundImageview *qyParm_backgroundImageView = [[QYCLA_RoomBackgroundImageview alloc] init];
    qyParm_backgroundImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.view addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    [self qyFunc_setBackgroundImage];
}

/// 切换背景
- (void)qyFunc_live_changgeBG:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *background = [data valueForKey:kHMD("background")];
    
    NSString *room_background_img = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background_img"]];
    NSString *room_background_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background_source"]];

    self.qyParm_baseModel.room_background_img = room_background_img;
    self.qyParm_baseModel.room_background_source = room_background_source;
    self.qyParm_baseModel.room_background = background;
    [self qyFunc_setBackgroundImage];
}

- (void)qyFunc_setBackgroundImage {
    if (self.qyParm_baseModel.host_seat_effects_source.isNotBlank) {
        if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && ![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder] && !self.qyParm_baseModel.isInGame) {
            [KKPSVG parseUrl:self.qyParm_baseModel.host_seat_effects_source completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                self.qyParm_backWingsImage.videoItem = videoItem;
                [self.qyParm_backWingsImage startAnimation];
            }];
        }
    }
    [self.qyParm_backgroundImageView qyFunc_setBgImageWithUrl:self.qyParm_baseModel.room_background_img];
    if (self.qyParm_baseModel.room_background_source.isNotBlank) {
        [self.qyParm_backgroundImageView setSavgImageUlr:self.qyParm_baseModel.room_background_source];
    }else{
        [self.qyParm_backgroundImageView setSavgImageUlr:nil];
    }
}

- (void)hidewings {
    self.qyParm_baseModel.host_seat_effects_source = @"";

    [self.qyParm_backWingsImage clear];
}
- (void)hideSoundView :(NSNotification *)noti {
    NSDictionary *data = noti.object;
    [self hidewings];

    if ([data objectForKey:kHMD("room_background_img")]) {
        NSString *room_background_img = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background_img"]];
        if (room_background_img.isNotBlank) {
            NSString *room_background_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background_source"]];
            self.qyParm_baseModel.room_background_img = room_background_img;
            self.qyParm_baseModel.room_background_source = room_background_source;
            [self qyFunc_setBackgroundImage];
        }
    }
}

#pragma mark - 游戏
//- (void)closeGame {
//    if (self.gameVC) {
//        [self.gameVC gameUnsetup];
//        [self.gameVC removeFromSuperview];
//        self.gameVC = nil;
//    }
//    self.scrollView.scrollEnabled = true;
//
//    [QYCLA_MGJRouter deregisterURLPattern:@"sudGame_scrollEnabled"];
//    self.qyParm_pkBaseView.alpha = 1;
//}
//
//- (void)pauseGame {
//    if (self.gameVC) {
//        [self.gameVC gamePause];
//    }
//}
//- (void)playGame {
//    if (self.gameVC) {
//        [self.gameVC gamePlay];
//    }
//}
- (void)switchGameNotif:(NSNotification *)infoCenter {
//    NSDictionary *d = infoCenter.userInfo;
//    if (d[@"game_info"]) {
//        self.qyParm_baseModel.room_play_game = [YZEVoiceRoomGameModel yy_modelWithDictionary:d[@"game_info"]];
//        self.qyParm_baseModel.isInGame = true;
//        [self startGame];
//    }else{
//        self.qyParm_baseModel.room_play_game = [YZEVoiceRoomGameModel new];
//        self.qyParm_baseModel.isInGame = false;
//        [self closeGame];
//    }
//
//    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
//        [self.qyParm_live qyFunc_changeGameDataWithModel:self.qyParm_baseModel];
//    }else{
//        [self.qyParm_interact qyFunc_changeGameDataWithModel:self.qyParm_baseModel];
//    }
}

- (void)startGame {
//    MJWeakSelf
//    [QYCLA_MGJRouter registerURLPattern:@"sudGame_scrollEnabled" toHandler:^(NSDictionary *routerParameters) {
//        NSDictionary *parameters = [routerParameters valueForKey:MGJRouterParameterUserInfo];
//        weakSelf.scrollView.scrollEnabled = [parameters boolValueForKey:@"scroll" default:true];
//    }];
//
//    NSString *str = self.qyParm_baseModel.room_play_game.game_id;
//    if (self.gameVC) {
//        /// 1.销毁当前游戏资源
//        [self.gameVC gameUnsetup];
//        /// 2.切换游戏id
//        [self.gameVC setMgId:str];
//    }else{
//        self.qyParm_pkBaseView.alpha = 0;
//
//        [self hiddenTopNotice];
//
//        [kGameInst initSudSDK:^{
//            [KSudGameTool requsetNewCode:^(id  _Nonnull responseObject) {
//                [weakSelf hidewings];
//                QYRoomSudGameVC *vc = [QYRoomSudGameVC new];
//                vc.isLive = [weakSelf.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive];
//
//                vc.roomId = weakSelf.qyParm_baseModel.room_id;
//                vc.code = responseObject[@"code"];
//                weakSelf.gameVC = vc;
//
//                if (vc.isLive) {
//                    [weakSelf.qyParm_live.view addSubview:vc];
//                    [weakSelf.qyParm_live.view sendSubviewToBack:vc];
//                }else{
//                    [weakSelf.qyParm_interact.view addSubview:vc];
//                    [weakSelf.qyParm_interact.view sendSubviewToBack:vc];
//                }
//
//
//                CGFloat navigationViewY = kStatusBarHeight;
//                if (kStatusBarHeight > 20 && !kIsiPhoneX) {
//                    navigationViewY = 20;
//                }
//                CGFloat childVcY = navigationViewY + kScaleWidth(40);
//                if (vc.isLive) {
//                    navigationViewY -= 5;
//                    childVcY = navigationViewY + kScaleWidth(75);
//                }
//                vc.frame = CGRectMake(0, - childVcY, kWidth, kHeight);
//
//
//                [weakSelf.gameVC setMgId:str];
//
////                weakSelf.scrollView .scrollEnabled = false;
//            }];
//        }];
//    }

}

- (void)qyFunc_addRouter {
    MJWeakSelf;
        
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomShrinkRouter toHandler:^(NSDictionary *routerParameters) {
//        [weakSelf pauseGame];
        
        [JPSEInstance popViewController:weakSelf];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomPushToResetRouter toHandler:^(NSDictionary *routerParameters) {
        QYCLA_SetRoomController *setRoom = [[QYCLA_SetRoomController alloc] init];
        setRoom.qyParm_baseModel = weakSelf.qyParm_baseModel;
        [JPSEInstance suspensionPushViewController:weakSelf toViewController:setRoom];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomCloseBySelfRouter toHandler:^(NSDictionary *routerParameters) {
        [weakSelf qyFunc_closeRoomWithNeedRequestLeave:NO];
    }];

    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOQuitRoomRouter toHandler:^(NSDictionary *routerParameters) {
        [weakSelf jp_clickToClose];
    }];

    
    #pragma mark - PK
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/openPKAction") toHandler:^(NSDictionary *routerParameters) {
//        if (!weakSelf.qyParm_baseModel.is_onHost || !weakSelf.qyParm_pkBaseView.hidden) {
//            return;
//        }
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSInteger index = userInfo ? [userInfo[kHMD("index")] intValue] : 0;
        
        QYCLA_PKListPopView *view = [[QYCLA_PKListPopView alloc] init];
        view.index = index;
        view.roomId = weakSelf.qyParm_baseModel.room_id;
        [view presentInView:nil];
    }];

    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/tipAction") toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        if (!weakSelf.qyParm_baseModel.is_onHost) return;
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"%@已拒绝你的PK申请",userInfo[@"pk_room_name"]]];
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/tipAction/cf") toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        if (!weakSelf.qyParm_baseModel.is_onHost) return;
        [Toast showTipsViewWithString:@"对方已拒绝你的申请"];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/tipAction/Refuse") toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        if (!weakSelf.qyParm_baseModel.is_onHost) return;
        [Toast showTipsViewWithString:@"对方已拒绝"];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomPushToReportRouter toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *user_id = [userInfo valueForKey:@"user_id"];

        QYCLA_ReportBaseController *report = [[QYCLA_ReportBaseController alloc] init];
        if (user_id.isNotBlank) {
            NSString *nickname = [userInfo valueForKey:@"user_nickname"];
            report.user_id = user_id;
            report.nickname = nickname;
        } else {
            report.room_id = weakSelf.qyParm_baseModel.room_id;
            report.nickname = weakSelf.qyParm_baseModel.room_owner_info.user_nickname;
        }
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:report animated:YES];
    }];
    
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomViewTouchRedBagRouter toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *t_id = [userInfo valueForKey:@"t_id"];
        
        QYCLA_RedEnvelopesGetDetailVC *ran1k = [[QYCLA_RedEnvelopesGetDetailVC alloc] init];
        ran1k.t_id = t_id;
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:ran1k animated:YES];
        
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomPushHandRedBagRouter toHandler:^(NSDictionary *routerParameters) {
        QYCLA_RoomRedEnvelopesBaseVC *ran1k = [[QYCLA_RoomRedEnvelopesBaseVC alloc] init];
        ran1k.qyParm_room_online_count = weakSelf.qyParm_baseModel.room_online_count;
        ran1k.room_id = weakSelf.qyParm_baseModel.room_id;
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:ran1k animated:YES];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("YZERoomPushUserCertification") toHandler:^(NSDictionary *routerParameters) {
        
        QYCLA_UserCertificationController * vc2 = [[QYCLA_UserCertificationController alloc] init];
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:vc2 animated:YES];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomTouchChatRouter toHandler:^(NSDictionary *routerParameters) {

        [weakSelf.qyParm_maskView qyFunc_becomeFirstResponder];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_MCOOpenNoticePush") toHandler:^(NSDictionary *routerParameters) {

        QYCLA_VoiceRoomSendNoticeView *view = [[QYCLA_VoiceRoomSendNoticeView alloc]initWithFrame:weakSelf.view.bounds];
        view.room_id = weakSelf.qyParm_baseModel.room_id;
        [weakSelf.view addSubview:view];

    }];

    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomViewCardRouter toHandler:^(NSDictionary *routerParameters) {
        [LEEAlert closeWithCompletionBlock:^{
        }];
        NSDictionary *parameters = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        if ([parameters valueForKey:@"user_id"]) {
            if ([[NSString stringWithFormat:@"%@",[parameters valueForKey:@"user_id"]] isEqualToString:@"0"]) {
                return;
            }
        }
        QYCLA_VoiceRoomCardView *cardView = [[QYCLA_VoiceRoomCardView alloc] initWithFrame:weakSelf.view.bounds];
        [cardView qyFunc_setViewDataWithModel:weakSelf.qyParm_baseModel data:parameters];
        [weakSelf.view addSubview:cardView];
    }];
    
    
    
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomTouchGiftRouter toHandler:^(NSDictionary *routerParameters) {
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        if (![vc isKindOfClass:[weakSelf class]]) {
            [weakSelf.navigationController popToViewController:weakSelf animated:YES];
        }
        
        [weakSelf.qyParm_chatListView qyFunc_hideView];
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *user_id = [data valueForKey:@"user_id"];
        weakSelf.user_id = user_id;
        NSString *user_avatar = [data valueForKey:@"user_avatar"];
        NSString *user_nickname = [data valueForKey:@"user_nickname"];

        BOOL qyParm_is_card = [[data valueForKey:kHMD("is_card")] boolValue];
        if (user_avatar.isNotBlank || user_id.isNotBlank || user_nickname.isNotBlank) {
            [weakSelf.qyParm_giftDrawView qyFunc_recieveUserWithUser_avatar:user_avatar user_nickname:user_nickname];
            [weakSelf.qyParm_giftView qyFunc_recieveUserWithUser_avatar:user_avatar user_nickname:user_nickname];
        }
        
        weakSelf.qyParm_giftView.qyParm_onlyShowPack = qyParm_is_card;
        
        [weakSelf.qyParm_giftView qyFunc_setViewDataWithModel:weakSelf.qyParm_baseModel user_id:user_id];
        [weakSelf.qyParm_giftDrawView qyFunc_setViewDataWithModel:weakSelf.qyParm_baseModel user_id:user_id];
        [weakSelf.qyParm_giftView qyFunc_showView];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomCardTouchAtRouter toHandler:^(NSDictionary *routerParameters) {
        
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        if (![vc isKindOfClass:[weakSelf class]]) {
            [weakSelf.navigationController popToViewController:weakSelf animated:YES];
        }
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [data valueForKey:@"user_id"];
        NSString *user_nickname = [data valueForKey:@"user_nickname"];
        [weakSelf.qyParm_maskView qyFunc_atUserWithUser_id:user_id user_nickname:user_nickname];
        [weakSelf.qyParm_maskView qyFunc_becomeFirstResponder];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomInviteListRouter toHandler:^(NSDictionary *routerParameters) {
        
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        QYCLA_VoiceRoomInviteController *invite = [[QYCLA_VoiceRoomInviteController alloc] init];
        invite.qyParm_baseModel = weakSelf.qyParm_baseModel;
        invite.seat_number = [userInfo valueForKey:@"seat_number"];
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:invite animated:YES];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomViewRoomInfoRouter toHandler:^(NSDictionary *routerParameters) {
        
        QYCLA_VoiceRoomInfoController *roomInfo = [[QYCLA_VoiceRoomInfoController alloc] init];
        roomInfo.qyParm_baseModel = weakSelf.qyParm_baseModel;
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:roomInfo animated:YES];
  
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomViewContributionRankRouter toHandler:^(NSDictionary *routerParameters) {
        QYCLA_RankBaseController *rank = [[QYCLA_RankBaseController alloc] init];
        rank.room_id = weakSelf.qyParm_baseModel.room_id;
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:rank animated:YES];
        
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomLiveClickRankRouter toHandler:^(NSDictionary *routerParameters) {
        QYCLA_LiveRankMainView *qyParm_web = [[QYCLA_LiveRankMainView alloc] init];
        qyParm_web.size = CGSizeMake(kWidth, kScaleWidth(510));
        qyParm_web.room_id = weakSelf.qyParm_baseModel.room_id;
        LEEAlert.actionsheet.config.
        LeeHeaderColor([UIColor clearColor]).
        LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
        LeeActionSheetBottomMargin(0).
        LeeCustomView(qyParm_web).
        LeeActionSheetBackgroundColor([UIColor whiteColor]).
        LeeMaxWidth(kWidth).
        LeeShow();
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomViewGuardRankRouter toHandler:^(NSDictionary *routerParameters) {
        YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = weakSelf.qyParm_baseModel.room_seat.firstObject;
        
        if (qyParm_hostModel.user_id.isNotBlank && ![qyParm_hostModel.user_id isEqualToString:@"0"]) {
            QYCLA_GuardRankController *rank = [[QYCLA_GuardRankController alloc] init];
            rank.room_id = weakSelf.qyParm_baseModel.room_id;
            rank.qyParm_hostModel = qyParm_hostModel;
            [JPSEInstance suspensionPushViewController:weakSelf toViewController:rank];
        }
        
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomTouchHomePageRouter toHandler:^(NSDictionary *routerParameters) {
        if (weakSelf.qyParm_baseModel.is_MyLive) {
            return;
        }
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *user_id = [data valueForKey:@"user_id"];
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
        homePage.user_id = user_id;
        if ([vc isKindOfClass:[weakSelf class]]) {
            [JPSEInstance suspensionPushViewController:weakSelf toViewController:homePage];
        } else {
            [vc.navigationController pushViewController:homePage animated:YES];
        }
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomTouchPrivateChatRouter toHandler:^(NSDictionary *routerParameters) {
        
        if (weakSelf.qyParm_baseModel.is_MyLive) {
            
            NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
            NSString *user_id = [data valueForKey:@"user_id"];

            UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            
            QYCLA_PrivateChatListBaseModel *qyParm_chatModel = [QYCLA_PrivateChatListBaseModel yy_modelWithDictionary:data];
            
            QYCLA_VoiceRoomPrivateChatDetailView *qyParm_chatListView = [[QYCLA_VoiceRoomPrivateChatDetailView alloc] init];
            qyParm_chatListView.qyParm_user_show_new = qyParm_chatModel.user_show_new;
            qyParm_chatListView.qyParm_user_show_agent = qyParm_chatModel.user_agent_category;
            
            qyParm_chatListView.user_id = qyParm_chatModel.user_id;
            qyParm_chatListView.userModel = qyParm_chatModel;

            qyParm_chatListView.view.frame = vc.view.bounds;
            [vc addChildViewController:qyParm_chatListView];
            [vc.view addSubview:qyParm_chatListView.view];
            weakSelf.qyParm_DetailView = qyParm_chatListView;
            
            [qyParm_chatListView qyFunc_showView];
            
            
            qyParm_chatListView.qyParm_updateHandler = ^{
                
                qyParm_chatModel.unread = @"0";
                
                NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
                userInfo[@"user_id"] = qyParm_chatModel.user_id;
                [QYCLA_MGJRouter openURL:qyParm_MCOVoiceRoomDialogReadedRouter withUserInfo:[userInfo copy] completion:nil];
                
            };
            return;
        }
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [data valueForKey:@"user_id"];

        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_MessagePrivateChatDetailController *qyParm_chat = [[QYCLA_MessagePrivateChatDetailController alloc] init];
        qyParm_chat.user_id = user_id;
        
        if ([vc isKindOfClass:[weakSelf class]]) {
            [JPSEInstance suspensionPushViewController:weakSelf toViewController:qyParm_chat];
        } else {
            [vc.navigationController pushViewController:qyParm_chat animated:YES];
        }
        
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomTouchPlaceOrderRouter toHandler:^(NSDictionary *routerParameters) {
        
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *user_id = [data valueForKey:@"user_id"];
        NSString *technician_id = [data valueForKey:kHMD("technician_id")];
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [QYCLA_YZEGlobalTool qyFunc_gotoTaskPlaceOrderByUserid:user_id WithSuccessHandler:^{
            YZESkillSharingCategoryUserModel *model2 = [YZESkillSharingCategoryUserModel new];
            model2.technician_id = technician_id;
            QYCLA_NewOrderVC *orderVC = [[QYCLA_NewOrderVC alloc] init];
            orderVC.qyParm_skillModel = model2;
            [weakSelf presentPanModal:orderVC];
        }];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomChangeDecorationRouter toHandler:^(NSDictionary *routerParameters) {
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_HS_MyDecorateController *editAvatar = [[QYCLA_HS_MyDecorateController alloc] init];
        editAvatar.isFromRoom = true;
        
        [vc.navigationController pushViewController:editAvatar animated:YES];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomTouchPrivateChatListRouter toHandler:^(NSDictionary *routerParameters) {
        
        [weakSelf.qyParm_chatListView qyFunc_showView];
        
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomCheckRoomGiftRouter toHandler:^(NSDictionary *routerParameters) {
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_VoiceRoomGiftController *gift = [[QYCLA_VoiceRoomGiftController alloc] init];
        gift.room_id = weakSelf.qyParm_baseModel.room_id;
        if (weakSelf.qyParm_baseModel.is_MyLive) {
            gift.qyParm_isMyLife = true;
        }
        [vc.navigationController pushViewController:gift animated:YES];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomPaiPaiRuleRouter toHandler:^(NSDictionary *routerParameters) {
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        PatterRuleViewController *gift = [[PatterRuleViewController alloc] init];
        gift.room_category = weakSelf.qyParm_baseModel.room_category;
        [vc.navigationController pushViewController:gift animated:YES];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomClickGameBtnRouter toHandler:^(NSDictionary *routerParameters) {
        QYCLA_PartyGameListView *view = [[QYCLA_PartyGameListView alloc] initWithFrame:weakSelf.view.bounds];
        view.roomId = weakSelf.qyParm_baseModel.room_id;
        if (weakSelf.qyParm_baseModel.roleType != YZEUserRoleNormal) {
            view.qyParm_isAdmin = true;
        }
        [weakSelf.view addSubview:view];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomClickGameAddBtnRouter toHandler:^(NSDictionary *routerParameters) {
        
        QYCLA_PartyGameListEditVC *ran1k = [[QYCLA_PartyGameListEditVC alloc] init];
        ran1k.roomId = weakSelf.qyParm_baseModel.room_id;
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        [vc.navigationController pushViewController:ran1k animated:YES];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomSeatHoneyRouter toHandler:^(NSDictionary *routerParameters) {
        
        
        if ([weakSelf.qyParm_baseModel.room_heart_stat_open_flg isEqualToString:@"N"]) {

            [Toast showTipsViewWithString:@"需要开启甜心值功能才能进行麦位收益统计"];
            return ;
        }
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_VoiceRoomHoneyController *honey = [[QYCLA_VoiceRoomHoneyController alloc] init];
        honey.qyParm_baseModel = weakSelf.qyParm_baseModel;
        if ([vc isKindOfClass:[weakSelf class]]) {
            [JPSEInstance suspensionPushViewController:weakSelf toViewController:honey];
        } else {
            [vc.navigationController pushViewController:honey animated:YES];
        }
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomShareToAppRouter toHandler:^(NSDictionary *routerParameters) {
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_InviteFriendController *friend = [[QYCLA_InviteFriendController alloc] init];
        
        if ([vc isKindOfClass:[weakSelf class]]) {
            [JPSEInstance suspensionPushViewController:weakSelf toViewController:friend];
        } else {
            [vc.navigationController pushViewController:friend animated:YES];
        }
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOCardRadioHostInviteUserRouter toHandler:^(NSDictionary *routerParameters) {
        
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [data valueForKey:@"user_id"];

        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        if (![vc isKindOfClass:[weakSelf class]]) {
            [weakSelf.navigationController popToViewController:weakSelf animated:YES];
        }
        
        [weakSelf.scrollView setContentOffset:CGPointMake(weakSelf.view.width, 0) animated:NO];
        
        
        YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = weakSelf.qyParm_baseModel.room_seat.firstObject;
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = weakSelf.qyParm_baseModel.room_id;
        
        parameters[kHMD("guard_user_id")] = qyParm_hostModel.user_id;
        
        parameters[kHMD("show_user_id")] = user_id;
        
        [QYCLA_CommonRequestManager qyFunc_guardInfoWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            
            NSMutableDictionary *parameters = [NSMutableDictionary dictionaryWithDictionary:[responseObject valueForKey:@"d"]];

            parameters[kHMD("isHost")] = @"1";
            
            QYCLA_RadioChooseGuardTypeView *view = [[QYCLA_RadioChooseGuardTypeView alloc] initWithFrame:vc.view.bounds data:parameters];
            view.room_id = weakSelf.qyParm_baseModel.room_id;
            view.user_id = user_id;
            [weakSelf.view addSubview:view];
        }];
        
    }];
    

    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORedPacketRewardCheckDetailRouter toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *category = [userInfo valueForKey:@"category"];
        UIViewController *qyParm_currentVc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        UIViewController *goal;
        
        if ([category isEqualToString:kHMD("coin")]) {
            goal = [[QYCLA_MyCoinController alloc] init];
        } else if ([category isEqualToString:kHMD("score")]) {
            goal = [[QYCLA_TaskMainVC alloc] init];
        } else if ([category isEqualToString:kHMD("avatar_frame")]) {
            goal = [[QYCLA_AvatarDecorationDetailController alloc] init];
        } else if ([category isEqualToString:kHMD("mount")]) {
            goal = [[QYCLA_MountsDecorationDetailController alloc] init];
        } else if ([category isEqualToString:kHMD("bubble")]) {
            goal = [[QYCLA_BubbleDecorationDetailController alloc] init];
        } else {
            return ;
        }
        [qyParm_currentVc.navigationController pushViewController:goal animated:YES];
    }];
    
    
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("touchesBegan") toHandler:^(NSDictionary *routerParameters) {
        
        weakSelf.scrollView.scrollEnabled = false;
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("touchesEnded") toHandler:^(NSDictionary *routerParameters) {
        
        weakSelf.scrollView.scrollEnabled = true;
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("room_base_click_nav_more") toHandler:^(NSDictionary *routerParameters) {
        
        QYCLA_VoiceRoomMoreView *qyParm_moreView = [[QYCLA_VoiceRoomMoreView alloc] initWithFrame:weakSelf.view.bounds qyParm_baseModel:weakSelf.qyParm_baseModel];
        [weakSelf.view addSubview:qyParm_moreView];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("YZERoomPushPlayMusicView") toHandler:^(NSDictionary *routerParameters) {
        QYCLA_WQWPlayMusicView *view = [[QYCLA_WQWPlayMusicView alloc] initWithFrame:weakSelf.view.bounds];
        [weakSelf.view addSubview:view];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("hostTouchNaming") toHandler:^(NSDictionary *routerParameters) {
        QYCLA_NamingShowUserListView *qyParm_editView = [[QYCLA_NamingShowUserListView alloc] initWithFrame:weakSelf.view.bounds];
        qyParm_editView.room_id = weakSelf.qyParm_baseModel.room_id;
        [weakSelf.view addSubview:qyParm_editView];
    }];
    
    
    
    [QYCLA_MGJRouter registerURLPattern:@"wqw://showTopicView" toHandler:^(NSDictionary *routerParameters) {
        if ([weakSelf.qyParm_baseModel.in_room_pk_flg isEqualToString:@"Y"]) {
            [Toast showTipsViewWithString:@"当前正在PK中，无法开启话题"];
            return;
        }
        QYCLA_TopicListMainView *view = [[QYCLA_TopicListMainView alloc] initWithFrame:weakSelf.view.bounds];
        view.roomId = weakSelf.qyParm_baseModel.room_id;
        [weakSelf.view addSubview:view];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/room/HotVC") toHandler:^(NSDictionary *routerParameters) {
        [weakSelf.qyParm_hotDetailView qyFunc_showView];
    }];
    
    
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("wqw_showFaceView") toHandler:^(NSDictionary *routerParameters) {
        QYCLA_GifFaceView *qyParm_faceView = [[QYCLA_GifFaceView alloc] initWithFrame:weakSelf.view.bounds];
        qyParm_faceView.baseModel = weakSelf.qyParm_baseModel;
        [weakSelf.view addSubview:qyParm_faceView];
        
        [qyParm_faceView qyFunc_showView];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_LiveRoomClickFansRouter toHandler:^(NSDictionary *routerParameters) {
        QYCLA_LiveFansMainView *qyParm_faceView = [[QYCLA_LiveFansMainView alloc] initWithFrame:weakSelf.view.bounds];
        qyParm_faceView.baseModel = weakSelf.qyParm_baseModel;
        [weakSelf.view addSubview:qyParm_faceView];
        [qyParm_faceView qyFunc_showView];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomNewUserGiftCardRouter toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        [weakSelf shoNewUserGift:userInfo];
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_MCORoomTouchNewMore1") toHandler:^(NSDictionary *routerParameters) {
        QYCLA_VoiceRoomMoreView *qyParm_moreView = [[QYCLA_VoiceRoomMoreView alloc] initWithFrame3:weakSelf.view.bounds qyParm_baseModel:weakSelf.qyParm_baseModel];
        [weakSelf.view addSubview:qyParm_moreView];
    }];
    [QYCLA_MGJRouter registerURLPattern:@"live_show_junglebag" toHandler:^(NSDictionary *routerParameters) {
        QYCLA_JungleBagMainView *eggView = [[QYCLA_JungleBagMainView alloc] initWithFrame:weakSelf.view.bounds withIsMyLive:weakSelf.qyParm_baseModel.is_MyLive];
        eggView.to_user_id = weakSelf.qyParm_baseModel.room_owner_info.user_id;
        [weakSelf.view addSubview:eggView];
    }];
    
    // 游戏弹框面板
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_MCORoomTouchNewGameEntce") toHandler:^(NSDictionary *routerParameters) {
        NSMutableDictionary *dic = [NSMutableDictionary dictionary];
        dic[@"roomId"] = self.qyParm_baseModel.room_id;
        
        [[RequestManager shareInstance] qyFunc_requestWithPath:@"games/common/index" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
            
            NSArray *array = [NSArray yy_modelArrayWithClass:[GameModel class] json:responseObject[@"d"]];
            VoiceRoomGameView *qyParm_moreView = [[VoiceRoomGameView alloc] initWithGameFrame:weakSelf.view.bounds qyParm_baseModel:weakSelf.qyParm_baseModel gameArray:array];
            [weakSelf.view addSubview:qyParm_moreView];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {

        } showLoading:true];
    }];
    
    //许愿瓶
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_MCORoomTouchNewGameEntce1") toHandler:^(NSDictionary *routerParameters) {
        QYCLA_WQWMiningBaseView *eggView = [[QYCLA_WQWMiningBaseView alloc] initWithFrame:weakSelf.view.bounds];
        eggView.room_id = weakSelf.qyParm_baseModel.room_id;
        [weakSelf.view addSubview:eggView];
    }];
    
    //砸蛋
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_MCORoomTouchNewGameEntce2") toHandler:^(NSDictionary *routerParameters) {
        QYCLA_BaseEggView *eggView = [[QYCLA_BaseEggView alloc] initWithFrame:weakSelf.view.bounds];
        eggView.room_id = weakSelf.qyParm_baseModel.room_id;
        [weakSelf.view addSubview:eggView];
    }];
    
    //幸运转盘
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_MCORoomTouchNewGameEntce3") toHandler:^(NSDictionary *routerParameters) {
        QYCLA_WQWRotaryBaseView *vc = [[QYCLA_WQWRotaryBaseView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
        vc.room_id = weakSelf.qyParm_baseModel.room_id;
        [weakSelf.view addSubview:vc];
    }];
    
    //扭蛋机
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_MCORoomTouchNewGameEntce4") toHandler:^(NSDictionary *routerParameters) {
        TFPalyEggView *teamView = [[TFPalyEggView alloc] initWithFrame:weakSelf.view.bounds roomId:weakSelf.qyParm_baseModel.room_id];
        [weakSelf.view addSubview:teamView];
    }];
    
    //茶会 捕牛 秘境航海 其他第三方游戏 星际狂飙
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_MCORoomTouchNewGameWebView") toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        GameModel * model =  [GameModel yy_modelWithJSON:data];
        TFGameView *teamView = [[TFGameView alloc] initWithFrame:weakSelf.view.bounds roomId:weakSelf.qyParm_baseModel.room_id gameModel:model];
        [weakSelf.view addSubview:teamView];
        
    }];
    
 
    
    [QYCLA_MGJRouter registerURLPattern:@"room_violation_prompt" toHandler:^(NSDictionary *routerParameters) {
        if(weakSelf.qyParm_baseModel.is_onHost || weakSelf.qyParm_baseModel.is_onSeat){
            NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
            [weakSelf showViolationPrompt:userInfo];
        }
    }];
    
    
    //设置拍拍房里面的弹框
    [QYCLA_MGJRouter registerURLPattern:@"qyFunc_RoomPattedHostSeleteRelationURl" toHandler:^(NSDictionary *routerParameters) {
        NSDictionary * mGJRouterParameterUserInfo  =[routerParameters valueForKey:@"MGJRouterParameterUserInfo"];
        NSArray * array = [NSArray yy_modelArrayWithClass:[BindingUsers class] json:[mGJRouterParameterUserInfo valueForKey:@"win_user"]];
           if (array.count == 2){
               BindingUsers *users = [array ls_objectAtIndex:0];
               BindingUsers *users01 = [array ls_objectAtIndex:1];
               if ([users.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] || [users01.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                  weakSelf.seleteRetionView.hidden = false;
                   weakSelf.seleteRetionView.array = array;
               }
           }
    }];
    [QYCLA_MGJRouter registerURLPattern:@"qyParm_RoomPattedBingdingInfoURl" toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary * mGJRouterParameterUserInfo  =[routerParameters valueForKey:@"MGJRouterParameterUserInfo"];

        NSDictionary * dic = [mGJRouterParameterUserInfo valueForKey:@"bind_info"];

        BindInfoModel * model = [BindInfoModel yy_modelWithDictionary:dic];

           if (weakSelf.seleteRetionView){
               weakSelf.seleteRetionView.hidden = true;
           }
        weakSelf.patterResultView.hidden = false;
           if (model.users.count == 2){
               BindingUsers * user00 = model.users.firstObject;
               BindingUsers * user01 = model.users.lastObject;
               weakSelf.patterResultView.add_days = model.relationship_info.add_days;
               weakSelf.patterResultView.relation_name = model.relationship_info.relation_name;
               [weakSelf.patterResultView initWithType:@"success" leftImg:user00.avatar rightImg:user01.avatar leftNick:user00.nickname rightNick:user01.nickname];
           }else{
               [weakSelf.patterResultView initWithType:@"fail" leftImg:@"" rightImg:@"" leftNick:@"" rightNick:@""];
           }
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:@"qyParm_RoomBidingBingdingInfoURl" toHandler:^(NSDictionary *routerParameters) {
        
        NSDictionary * mGJRouterParameterUserInfo  =[routerParameters valueForKey:@"MGJRouterParameterUserInfo"];

        NSDictionary * dic = [mGJRouterParameterUserInfo valueForKey:@"bind_info"];

        BindInfoModel * model = [BindInfoModel yy_modelWithDictionary:dic];

           if (weakSelf.bidingResultView){
               weakSelf.bidingResultView.hidden = true;
           }
           weakSelf.bidingResultView.hidden = false;
           if (model.users.count == 2){
               [weakSelf.bidingResultView initWithType:@"success" model:model];
           }else{
               [weakSelf.bidingResultView initWithType:@"fail" model:model];
           }
    }];
    


    
}


- (void)qyFunc_initAgoraSDK {
    
    QYCLA_UserModel *userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
    
    
    ZegoAudioConfig *config = [ZegoAudioConfig defaultConfig];
//    config.codecID = ZegoAudioCodecIDNormal2;
    config.bitrate = [self.qyParm_baseModel.room_sound_effect_level isEqualToString:@"1"] ? 192 : 128;
//    config.channel = ZegoAudioChannelStereo;

    [[ZegoExpressEngine sharedEngine] setAudioConfig:config];
//    [[ZegoExpressEngine sharedEngine] setRoomScenario:[self.qyParm_baseModel.room_sound_effect_level isEqualToString:@"1"] ? ZegoScenarioHighQualityChatroom : ZegoScenarioStandardChatroom];
    
    [[ZegoExpressEngine sharedEngine] enableHeadphoneAEC:false];
    [[ZegoExpressEngine sharedEngine] enableAGC:false];
    [[ZegoExpressEngine sharedEngine] enableAEC:true];
    [[ZegoExpressEngine sharedEngine] enableANS:true];
    ZegoUser *user = [ZegoUser userWithUserID:userModel.user_id];
    ZegoRoomConfig *roomConfig = [[ZegoRoomConfig alloc] init];
    // 如果您使用 appsign 的方式鉴权，token 参数不需填写；如果需要使用更加安全的 鉴权方式： token 鉴权，请参考[如何从 AppSign 鉴权升级为 Token 鉴权](https://doc-zh.zego.im/faq/token_upgrade?product=ExpressVideo&platform=all)
    // roomConfig.token = @"xxxxx";
    roomConfig.isUserStatusNotify = YES;
    [[ZegoExpressEngine sharedEngine] loginRoom:self.qyParm_baseModel.room_id user:user config:roomConfig callback:^(int errorCode, NSDictionary * _Nonnull extendedData) {
    }];
    [[ZegoExpressEngine sharedEngine] startSoundLevelMonitor:2000];
    [[ZegoExpressEngine sharedEngine] setEventHandler:self];
    
    if (self.qyParm_baseModel.is_onSeat == YES ) {
        self.qyParm_baseModel.is_micCloseBySelf = YES;
    }
    kLog(@"--agora_token= %@---%@", self.qyParm_baseModel.agora_token, self.qyParm_baseModel.room_id);
    
}


- (void)qyFunc_addNotification {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_resetRoomSuccess:) name:qyParm_MCOResetRoomSuccessNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_joinRoom:) name:qyParm_MCOJoinRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveRoom:) name:qyParm_MCOLeaveRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_kickOutRoom:) name:qyParm_MCOKickOutRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomForbidden:) name:qyParm_MCORoomForbiddenNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomAddAdmin:) name:qyParm_MCORoomAddAdminNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomCancelAdmin:) name:qyParm_MCORoomCancelAdminNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_userNotInRoom) name:qyParm_MCOUserNotInRoomNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketWillStart:) name:qyParm_MCORedPacketWillStartNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketStart:) name:qyParm_MCORedPacketStartNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redPacketEnd) name:qyParm_MCORedPacketEndNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_imNetStatus) name:qyParm_MCOIMNetStatusChangeNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_live_hostEnter) name:qyParm_MCOLiveHostEnterNotif object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_live_hostLeave) name:qyParm_MCOLiveHostLeaveNotif object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_live_changgeBG:) name:qyParm_MCOLiveUpdateRoomBackgroundNotif object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterHostSeat:) name:qyParm_MCOEnterHostSeatNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(hideSoundView:) name:qyParm_MCOLeaveHostSeatNotification object:nil];


    kAdd_Observer(kHMD("room_pk_voice_change"), self, pkVoiceChange:, nil);
    
    kAdd_Observer(kHMD("room_pk_voice_change"), self, pkVoiceChange:, nil);

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_publicAllNotice:) name:kHMD("qyParm_all_platform_broadcast") object:nil];

    
    kAdd_Observer(@"Kswitch_change_game", self, switchGameNotif:, nil);
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(changeViewPerson:) name:qyParm_MCOPersonSeatChangeNotification object:nil];
}

-(void)changeViewPerson:(NSNotification *)noti{
    
    if (self.qyParm_giftDrawView) {
        [self.qyParm_giftDrawView qyFunc_setViewDataWithModel:self.qyParm_baseModel user_id:self.user_id];
    }
    if (self.qyParm_giftView) {
        [self.qyParm_giftView qyFunc_setViewDataWithModel:self.qyParm_baseModel user_id:self.user_id];
    }
}

- (void)postNotification {
    NSDictionary *info = [self.qyParm_baseModel yy_modelToJSONObject];
    NSMutableDictionary *detailInfo = [NSMutableDictionary dictionaryWithDictionary:info];
    detailInfo[kHMD("is_firstTime")] = @"1";
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORoomInfoNotification object:[detailInfo copy]];
}



- (void)qyFunc_enterHostSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    if ([data objectForKey:kHMD("host_seat_effects_source")]) {

        NSString *ost_seat_e = [NSString stringWithFormat:@"%@", [data valueForKey:@"host_seat_effects_source"]];
        if (ost_seat_e.isNotBlank) {
            NSString *room_background_img = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background_img"]];
            NSString *room_background_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background_source"]];

            self.qyParm_baseModel.room_background_img = room_background_img;
            self.qyParm_baseModel.room_background_source = room_background_source;
            self.qyParm_baseModel.host_seat_effects_source = ost_seat_e;
            [self qyFunc_setBackgroundImage];
        }
    }
}


- (void)qyFunc_publicAllNotice:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    SWEETAllNoticeModel *model = [SWEETAllNoticeModel yy_modelWithDictionary:data];
    if (model.broadcast_id.isNotBlank) {
        [self showAllNoticeView:model];
    }
}

- (void)qyFunc_beginHideNotice:(NSInteger)remove_time {
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(hiddenTopNotice) object:nil];
    NSInteger qyParm_timeStr = [[NSDate date] timeIntervalSince1970];
    if (remove_time > qyParm_timeStr) {
        [self performSelector:@selector(hiddenTopNotice) withObject:nil afterDelay:remove_time-qyParm_timeStr];
    }
}


- (void)hiddenTopNotice {
    self.qyParm_allNoitceView.hidden = true;
}


- (void)eiliao_setUpNavigationBar {
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        [self.qyParm_liveTopNavView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
        [self.view addSubview:self.qyParm_liveTopNavView];
    }else{
        
        QYCLA_VoiceRoomBaseNavigationView  *qyParm_navigationView = [[QYCLA_VoiceRoomBaseNavigationView alloc] init];
        [qyParm_navigationView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
        [self.view addSubview:qyParm_navigationView];
        self.qyParm_navigationView = qyParm_navigationView;
        
        self.qyParm_imNetStatusImageView = qyParm_navigationView.qyParm_imNetStatusImageView;
    }
    [self qyFunc_updateNetStatus];
}
- (void)updateNavView {
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        [self.qyParm_liveTopNavView qyFunc_updateUI];
    }else{
        [self.qyParm_navigationView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    }
}

- (void)qyFunc_setUpView {
    
    
    TYPageControl *pageControl = [[TYPageControl alloc] init];
    pageControl.pageIndicatorSpaing = 6.0;
    pageControl.hidden = YES;
    pageControl.currentPageIndicatorSize = CGSizeMake(9, 2);
    pageControl.pageIndicatorSize = CGSizeMake(9, 2);
    pageControl.pageIndicatorTintColor = kRGBColor(0xffffff, 0.5);
    pageControl.currentPageIndicatorTintColor = kRGBColor(0xffffff, 1.0);
    [self.view addSubview:pageControl];
    self.pageControl = pageControl;
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.frame = self.view.bounds;
    scrollView.bounces = NO;
    scrollView.delegate = self;
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    scrollView.pagingEnabled = YES;
    scrollView.showsHorizontalScrollIndicator = NO;
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
}


- (void)qyFunc_addChildControllers {
    
    QYCLA_VoiceRoomOnlineMainController *qyParm_online = [[QYCLA_VoiceRoomOnlineMainController alloc] init];
    [qyParm_online qyFunc_setOnlineControllerDataWithModel:self.qyParm_baseModel];
    [self addChildViewController:qyParm_online];
    self.qyParm_online = qyParm_online;
    
    kWeakObj(self);
    qyParm_online.qyParm_onlineCountHandler = ^{
        kStrongObj(self)
        [self updateNavView];
    };
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        //直播厅
        QYCLA_VoiceRoomLiveVC *qyParm_interact = [[QYCLA_VoiceRoomLiveVC alloc] init];
        [self addChildViewController:qyParm_interact];
        self.qyParm_live = qyParm_interact;
    }else{
        //派对房间
        QYCLA_VoiceRoomInteractController *qyParm_interact = [[QYCLA_VoiceRoomInteractController alloc] init];
        [self addChildViewController:qyParm_interact];
        self.qyParm_interact = qyParm_interact;
    }
    [self reloadSubVCModel];
    
    QYCLA_VoiceRoomChatController *qyParm_chat = [[QYCLA_VoiceRoomChatController alloc] init];
    [self addChildViewController:qyParm_chat];
    self.qyParm_chat = qyParm_chat;
    
    
    self.pageControl.numberOfPages = self.childViewControllers.count;
    
    self.scrollView.contentSize = CGSizeMake(self.childViewControllers.count * self.view.width, 0);
    
    
    if ([self.qyParm_baseModel.in_room_pk_flg isEqualToString:@"Y"]) {
        self.qyParm_pkBaseView.hidden = false;
    } else {
        self.qyParm_pkBaseView.hidden = true;
    }
    self.qyParm_pkBaseView.qyParm_baseModel = self.qyParm_baseModel;
}



- (void)qyFunc_addChildVcView {
    
    for (NSInteger i = 0; i < self.childViewControllers.count; i++) {
        UIViewController *childVc = self.childViewControllers[i];
        CGFloat childVcX = self.scrollView.width * i;
        CGFloat childVcY = self.scrollView.top;
        
        CGFloat navigationViewY = kStatusBarHeight;
        if (kStatusBarHeight > 20 && !kIsiPhoneX) {
            navigationViewY = 20;
        }
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            navigationViewY -= 5;
            childVcY = navigationViewY + kScaleWidth(75);
        }else{
            childVcY = navigationViewY + kScaleWidth(40);
        }

        CGFloat childVcW = self.scrollView.width;
        CGFloat childVcH = self.scrollView.height - childVcY;
        CGRect childVcF = CGRectMake(childVcX, childVcY, childVcW, childVcH);
        childVc.view.frame = childVcF;
        
        if (i == 1 && ![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && ![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            CGRect fream =  [self.qyParm_interact.qyParm_giftSpreadView.qyParm_hostView qyFunc_getHostSeatFrame];
            
            self.qyParm_backWingsImage.frame = CGRectMake(childVcX, fream.origin.y, childVcW, kScaleWidth(230));
            self.qyParm_backWingsImage.centerY = fream.origin.y + fream.size.height /3.0 + childVcY;
            [self.scrollView addSubview:self.qyParm_backWingsImage];
        }
        [self.scrollView addSubview:childVc.view];
    }
    [self.view sendSubviewToBack:self.scrollView];
    [self.view sendSubviewToBack:self.qyParm_backgroundImageView];
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    double page = scrollView.contentOffset.x / scrollView.width;
    self.pageControl.currentPage = (int)(page + 0.5);
    self.currentPage = self.pageControl.currentPage;
    
}




- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
    
    UIViewController *vc = self.childViewControllers[index];
    
    if ([vc isKindOfClass:[QYCLA_VoiceRoomOnlineMainController class]]) {
        
        [self.qyParm_online qyFunc_viewDidAppear];
        [self subVCDisappear];
    } else if ([vc isKindOfClass:[QYCLA_VoiceRoomInteractController class]]||[vc isKindOfClass:[QYCLA_VoiceRoomLiveVC class]]) {
        [self subVCAppear];
        
    } else if ([vc isKindOfClass:[QYCLA_VoiceRoomChatController class]]) {
        [self subVCDisappear];
    }
    
}


- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    
    self.qyParm_backgroundImageView.frame = self.view.bounds;
    
    CGFloat navigationViewY = kStatusBarHeight;
    
    if (kStatusBarHeight > 20 && !kIsiPhoneX) {
        navigationViewY = 20;
    }
    
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        navigationViewY -= 5;
        self.qyParm_liveTopNavView.frame = CGRectMake(0, navigationViewY, self.view.width, kScaleWidth(75));
        self.pageControl.top = navigationViewY + kScaleWidth(45);
    }else{
        CGFloat navigationViewX = 0;
        CGFloat navigationViewW = self.view.width;
        CGFloat navigationViewH = kScaleWidth(37);
        self.qyParm_navigationView.frame = CGRectMake(navigationViewX, navigationViewY, navigationViewW, navigationViewH);
        
        self.pageControl.top = navigationViewY + kScaleWidth(40);
    }
    
    
    self.pageControl.centerX = self.view.width * 0.5;
    
    
    CGFloat scrollViewX = 0;
    CGFloat scrollViewY = 0;//self.pageControl.bottom ;//+ kScaleWidth(0);

    CGFloat scrollViewW = self.view.width;
    CGFloat scrollViewH = self.view.height - scrollViewY;
    self.scrollView.frame = CGRectMake(scrollViewX, scrollViewY, scrollViewW, scrollViewH);
}







- (void)qyFunc_resetRoomSuccess:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_forbidden_flg = [data valueForKey:kHMD("room_forbidden_flg")];
    
    
    
    if ([room_forbidden_flg isEqualToString:@"Y"]) {

        
        
        
        
        [Toast showTipsViewWithString:@"当前房间已被禁用"];
        
        [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];
        
        return;
    }
    
    if ([[data valueForKey:kHMD("room_open_flg")] isEqualToString:@"N"] && ![self.qyParm_baseModel.room_owner_info.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {

        
        
        
        [Toast showTipsViewWithString:@"当前房间已被关闭"];
        
        [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];
        
        return;
    }
    
    NSString *room_background = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background"]];
    NSString *room_category = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_category"]];
    
    
    NSArray *qyParm_categoryArray = [QYCLA_YZEGlobalTool qyFunc_getRoomCategoryTypeArray];
    
    BOOL needOut = YES;
    for (YZERoomCategoryTypeModel *model in qyParm_categoryArray) {
        
        if ([model.type isEqualToString:room_category]) {
            
            needOut = NO;
            
        }
    }
    
    if (needOut == YES) {
        
        [Toast showTipsViewWithString:@"版本过低！请升级版本体验房间新玩法"];
        
        [QYCLA_MGJRouter openURL:qyParm_MCOQuitRoomRouter];
        
        return;
    }
    
    
    
    if (![room_category isEqualToString:self.qyParm_baseModel.room_category] && [room_category isEqualToString:qyParm_MCORoomTagRadio]) {
        
        NSArray *array = self.qyParm_baseModel.room_seat;
        
        for (NSInteger i = 0; i < array.count; i++) {
            
            if (i >= 1) {
                
                YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = array[i];
                
                qyParm_seatModel.user_id = @"0";

                qyParm_seatModel.user_avatar = @"";

                qyParm_seatModel.user_avatar_frame = @"0";

                qyParm_seatModel.user_nickname = @"";

                qyParm_seatModel.user_gender = @"";

                qyParm_seatModel.room_seat_heart_value = @"0";

                qyParm_seatModel.room_seat_like_number = @"0";

                qyParm_seatModel.room_seat_count_down_duration = 0;
                qyParm_seatModel.is_last_month_super_user = @"";

            }
        }
        self.qyParm_baseModel.is_onSeat = NO;
        self.qyParm_baseModel.room_seat = array;
        
    }
    
    
    if (([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend] && ![room_category isEqualToString:qyParm_MCORoomTagFriend]) || (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend] && [room_category isEqualToString:qyParm_MCORoomTagFriend])) {
        
        NSArray *array = self.qyParm_baseModel.room_seat;
        
        for (NSInteger i = 0; i < array.count; i++) {
            
            
            YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = array[i];
            qyParm_seatModel.room_seat_heart_value = @"0";

            
            
            
            qyParm_seatModel.room_seat_count_down_duration = 0;
            
        }
        
        if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend] && [room_category isEqualToString:qyParm_MCORoomTagFriend]) {
            self.qyParm_baseModel.is_onSeat = NO;
        }
        self.qyParm_baseModel.room_seat = array;
        
    }
    
    self.qyParm_baseModel.room_step = YZEVoiceRoomStepOne;
    
    
    self.qyParm_baseModel.room_background = room_background;
    NSString *room_background_img = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background_img"]];
    NSString *room_background_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_background_source"]];
    self.qyParm_baseModel.room_background_img = room_background_img;
    self.qyParm_baseModel.room_background_source = room_background_source;
    

    self.qyParm_baseModel.room_category = room_category;
    self.qyParm_baseModel.room_live_model = [data valueForKey:kHMD("room_live_model")];
    
    self.qyParm_baseModel.room_name = [data valueForKey:kHMD("room_name")];
    
    self.qyParm_baseModel.room_cover = [data valueForKey:kHMD("room_cover")];
    
    self.qyParm_baseModel.room_auth_flg = [data valueForKey:kHMD("room_auth_flg")];;
    
    self.qyParm_baseModel.room_heart_stat_open_flg = [data valueForKey:kHMD("room_heart_stat_open_flg")];;
    
    
    [self qyFunc_setBackgroundImage];
    
    YZEVoiceRoomBaseDatingHatModel *hatModel = self.qyParm_baseModel.room_friend_hat_info;
    hatModel.female_hat_seat_number = @"0";

    hatModel.female_hat_flg = @"0";
    
    hatModel.male_hat_seat_number = @"0";

    hatModel.male_hat_flg = @"0";

    
    self.qyParm_baseModel.room_friend_hat_info = hatModel;
    
    
    [self updateNavView];
    [self reloadSubVCModel];

    
    NSDictionary *info = [self.qyParm_baseModel yy_modelToJSONObject];
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOUpdateRoomInfoNotification object:info];
    
}

- (void)qyFunc_kickOutRoom:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    NSString *action_black_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"action_black_flg"]];
    
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        
        kLog(@"---%@---%@", user_id, [QYCLA_UserDefaults qyFunc_getUserModel].user_id);
        
        if ([user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            
            
            [self  qyFunc_closeRoomWithNeedRequestLeave:NO];
            
            if ([data valueForKey:kHMD("show_msg")]) {
                
                [Toast showTipsViewWithString:[data valueForKey:kHMD("show_msg")]];
                
            }else{
                if ([action_black_flg isEqualToString:@"Y"]) {

                    [Toast showTipsViewWithString:@"你已经被拉黑"];
                    
                } else {
                    [Toast showTipsViewWithString:@"你已被踢出房间"];
                }
            }
        }
    }
    
    NSString *qyParm_room_online_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_online_count"]];
    
    self.qyParm_baseModel.room_online_count = qyParm_room_online_count;
    
    [self updateNavView];
}

- (void)qyFunc_joinRoom:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *qyParm_room_online_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_online_count"]];
    
    self.qyParm_baseModel.room_online_count = qyParm_room_online_count;
    
    [self updateNavView];
    
    
    /// 入场特效

    NSDictionary *wecomle = [data valueForKey:kHMD("welcome_user")];

    
    NSString *user_radio_guard_top_flg = [data valueForKey:kHMD("user_radio_guard_top_flg")];

    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];

    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    qyParm_userModel.user_radio_guard_top_flg = user_radio_guard_top_flg;
    NSString *userId = kstrForMat([wecomle objectForKey:@"user_id"], @"");


    if (userId.isNotBlank && userId.intValue != 0) {
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("wecomle") object:@{kHMD("wecomle"):wecomle,kHMD("userName"):qyParm_userModel.user_nickname,@"user_id":qyParm_userModel.user_id}];

    }

    if ((qyParm_userModel.user_mount.isNotBlank && ![qyParm_userModel.user_mount isEqualToString:@"0"])) {

//        if ([self canShowAnim]) {
//            return;
//        }
//        [self.view bringSubviewToFront:self.qyParm_mountView];
        [self.qyParm_mountView qyFunc_addNewEnterWithUserInfo:qyParm_userModel];
    }
}


- (BOOL)canShowAnim {
    return [QYCLA_UserDefaults qyFunc_needCloseEffects] || self.qyParm_baseModel.isInGame;
}



- (void)qyFunc_leaveRoom:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *qyParm_room_online_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_online_count"]];
    
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];

    
    
    QYCLA_VoiceRoomBaseUserModel *qyParm_userModel = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:qyParm_fuser];
    
    if ([qyParm_userModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        [self qyFunc_closeRoomWithNeedRequestLeave:NO];
        
    }else{
        NSString *seat_flg = [data valueForKey:kHMD("seat_flg")];
        if ([seat_flg isEqualToString:@"Y"]) {

            NSInteger seat_number = [[data valueForKey:@"seat_number"] integerValue];
            if (seat_number == 0) {
                [self hidewings];
            }
        }
    }
    
    self.qyParm_baseModel.room_online_count = qyParm_room_online_count;
    
    [self updateNavView];
    
}

- (void)qyFunc_roomForbidden:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        
        if (self.qyParm_baseModel.is_MyLive){
            [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/live/end") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
            } qyFiaHandler:^(NSError * _Nonnull error) {
            }];
        }

        
        [self qyFunc_closeRoomWithNeedRequestLeave:NO];
        [Toast showTipsViewWithString:@"房间被封锁"];
    }
}


- (void)qyFunc_roomAddAdmin:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [data valueForKey:@"user_id"];

    if ([user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.qyParm_baseModel.user_role_flg = kHMD("admin");
        
        
        
        [self updateNavView];
    }
}

- (void)qyFunc_roomCancelAdmin:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [data valueForKey:@"user_id"];

    if ([user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.qyParm_baseModel.user_role_flg = kHMD("normal");
        [self updateNavView];
    }
}


- (void)qyFunc_userNotInRoom {
    
    [Toast showTipsViewWithString:@"您当前已不在房间，请重新进入!"];
    [self qyFunc_closeRoomWithNeedRequestLeave:NO];
    
}

- (void)pkVoiceChange:(NSNotification *)center {
//    self.qyParm_pkBaseView.hidden = true;

    NSString *pk_voice_flg = center.userInfo[kHMD("pk_voice_flg")];
    NSString *pk_room_id = kstrForMat(center.userInfo[kHMD("pk_room_id")], @"");

    if ([pk_voice_flg isEqualToString:@"Y"]) {
        [[ZegoExpressEngine sharedEngine] loginRoom:pk_room_id user:[ZegoUser userWithUserID:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]];
        self.qyParm_pkBaseView.rightView.qyParm_micClosedImageView.hidden = true;
    } else {
        [[ZegoExpressEngine sharedEngine] logoutRoom:pk_room_id];
        [self.qyParm_moreRoom enumerateObjectsUsingBlock:^(ZegoStream *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            [[ZegoExpressEngine sharedEngine] stopPlayingStream:obj.streamID];
        }];
        self.qyParm_pkBaseView.rightView.qyParm_micClosedImageView.hidden = false;
    }
    
}




- (void)showViolationPrompt:(NSDictionary *)userInfo {
    NSString *str = [userInfo objectForKey:@"content"];
    NSString *room_id = [userInfo objectForKey:@"room_id"];

    UIView *view = [UIView new];
    view.size = CGSizeMake(kScaleWidth(290), kScaleWidth(110 + 40));
    
    UILabel *titleLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    titleLab.text = @"违规提醒";
    [view addSubview:titleLab];
    
    
    UIView *tex  = [UIView new];
//    tex.font = kGlobelRegularFont(14);
//    tex.textColor = kTitleColor666;
//    tex.placeholderText = content.isNotBlank?content:@"请填写";

    [view addSubview:tex];
    tex.backgroundColor = kLineColor;
    tex.layer.cornerRadius = 10;
    
    UILabel *contLab = [UILabel new];
    NSString *cont = [NSString stringWithFormat:@"您的房间（ID:%@）由于“%@”违规，请规范直播行为，多次违规可能被升级处罚！" ,self.qyParm_baseModel.room_number,str];
    NSMutableAttributedString *string = [QYCLA_YZEGlobalTool qyFunc_markString:cont color:kTitleColor666 font:kGlobelRegularFont(12)];
    [string yy_setColor:kColor(0xEB6A78) range:[cont rangeOfString:str]];
    string.yy_lineSpacing = 8;
    contLab.attributedText = string;
    contLab.numberOfLines = 0;
    [tex addSubview:contLab];
//    [contLab whc_AutoSize:7 top:7 right:7 bottom:7];
    
    UIImageView *rightImg = [UIImageView qyFunc_markImageByName:@"room_mw_wg_icon"];
    [view addSubview:rightImg];
    
    rightImg.whc_BottomSpaceToView(0, tex).whc_RightSpace(kScaleWidth(23));
    
    
    titleLab.whc_CenterX(0).whc_TopSpace(0).whc_Height(kScaleWidth(48));
    [tex whc_AutoSize:15 top:kScaleWidth(45) right:15 bottom:0];
    contLab.whc_LeftSpace(7).whc_RightSpace(7).whc_TopSpace(7).whc_HeightAuto();

    LEEAlert.alert.config
    .LeeHeaderInsets(UIEdgeInsetsZero)
    .LeeItemInsets(UIEdgeInsetsZero)
    .LeeAddCustomView(^(LEECustomView * _Nonnull custom) {
        custom.view = view;
    })
    .LeeMaxWidth(kScaleWidth(295))
    .LeeAddAction(^(LEEAction * _Nonnull action) {
        action.insets = UIEdgeInsetsMake(20, kScaleWidth(60), 20, kScaleWidth(60));
        action.height = 40;
        action.cornerRadius = 20;
        action.borderColor = kThemeColor;
        action.title = @"我已了解";
        action.backgroundImage = [UIImage backGradualImageBySize:CGSizeMake(160, 40)];
        action.titleColor = kWhiteColor;
        action.font = kGlobelMediumFont(14);
        action.clickBlock = ^{
        };
    })
    .LeeQueue(true)
    .LeePriority(100)
    .LeeShow();

}

- (void)shoNewUserGift:(NSDictionary *)userInfo {
    MJWeakSelf
    if (userInfo) {
        weakSelf.qyParm_newCardGiftData = userInfo;
    }
    
    BOOL qyParm_do_not_need_newbie_guide = [[NSUserDefaults standardUserDefaults] boolForKey:DO_NOT_NEED_NEWBIE_GUIDE];
    if (qyParm_do_not_need_newbie_guide || [weakSelf.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        if (!weakSelf.qyParm_newCardGiftData) {
            return;
        }
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(290), kScaleWidth(350))];
        view.backgroundColor = [UIColor clearColor];
        UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("top_card_newuserb")];

        
        UIImageView *lisghtimg = [UIImageView qyFunc_markImageByName:kHMD("top_card_new_light")];

        CABasicAnimation *rotateAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation")];
        rotateAnimation.fromValue = [NSNumber numberWithFloat:0.0];
        rotateAnimation.toValue = [NSNumber numberWithFloat:M_PI * 2];
        rotateAnimation.duration = 3;
        rotateAnimation.removedOnCompletion = NO;
        rotateAnimation.fillMode = kCAFillModeForwards;
        rotateAnimation.repeatCount = MAXFLOAT;
        [lisghtimg.layer addAnimation:rotateAnimation forKey:@""];

        
        UIImageView *staImg = [UIImageView qyFunc_markImageByName:kHMD("top_card_new_start")];

        UIButton *but = [UIButton newBtnByPram:kThemeColor font:kGlobelMediumFont(14) title:@"立即使用"];
        but.backgroundColor = kWhiteColor;
        kCornerViewBorderRadius(but, 20, 0, kWhiteColor);
        
        UIImageView *cenImg = [UIImageView new];
        [cenImg qyFunc_setImageWithUrl:[weakSelf.qyParm_newCardGiftData objectForKey:kHMD("gift_logo")]];

        
        UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
        UILabel *lab2 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(14)];
        [view addSubview:img];
        img.whc_CenterX(0).whc_TopSpace(5).whc_Height(kScaleWidth(28));
        
        [view addSubview:lisghtimg];
        lisghtimg.whc_Center(0, 0);
        [view addSubview:staImg];
        staImg.whc_Center(0, -20);
        
        [view addSubview:but];
        but.whc_CenterX(0).whc_BottomSpace(0).whc_Size(kScaleWidth(168), 40);
        
        [view addSubview:lab1];
        [view addSubview:lab2];
        [view addSubview:cenImg];
        
        cenImg.whc_CenterToView(CGPointZero, staImg).whc_Size(kScaleWidth(160), kScaleWidth(160));
        
        lab1.whc_TopSpaceToView(0, img).whc_CenterX(0).whc_BottomSpaceToView(0, cenImg);
        lab2.whc_TopSpaceToView(0, cenImg).whc_CenterX(0).whc_BottomSpaceToView(0, but);

        
        if ([QYCLA_UserDefaults qyFunc_getUserDetailModel].gender_type == YZEUserGenderMale) {
            img.image = kIMAGEMake(kHMD("top_card_newuserg"));

            lab1.text = @"使用撒娇卡让麦上的小姐姐对你撒娇";
        }else{
            img.image = kIMAGEMake(kHMD("top_card_newuserb"));

            lab1.text = @"使用表白卡让麦上的小哥哥对你表白";
        }
        lab2.text = [NSString stringWithFormat:@"%@x%@",[weakSelf.qyParm_newCardGiftData objectForKey:@"gift_name"],[weakSelf.qyParm_newCardGiftData objectForKey:@"gift_num"]];
        
        
        [LEEAlert alert].config
        .LeeBackGroundColor([UIColor clearColor])
        .LeeHeaderColor([UIColor clearColor])
        .LeeAddCustomView(^(LEECustomView * _Nonnull custom) {
            custom.view = view;
        })
        .LeeClickBackgroundClose(true)
        .LeeShow();
        
        [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [LEEAlert closeWithCompletionBlock:^{
                [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchGiftRouter];
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    UIView *newbiewView = [UIView new];
                    [weakSelf.view addSubview:newbiewView];
                    newbiewView.userInteractionEnabled = true;
                    [newbiewView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
                        [newbiewView removeFromSuperview];
                    }]];
                    [newbiewView whc_AutoSize:0 top:0 right:0 bottom:0];
                    
                    UIView *view1 = [UIView new];
                    view1.backgroundColor = kRGBColor(0x000000, 0.7);
                    
                    UIView *view2 = [UIView new];
                    view2.backgroundColor = kRGBColor(0x000000, 0.7);
                    
                    UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("top_card_new_newbie")];

                    
                    [newbiewView addSubview:view1];
                    view1.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(weakSelf.qyParm_giftView.containerView.mj_y);
                    
                    [newbiewView addSubview:view2];
                    view2.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(weakSelf.qyParm_giftView.qyParm_listView.height, view1);
                    
                    [newbiewView addSubview:img];
                    img.whc_BottomSpaceEqualView(view1).whc_CenterX(30);
                });
            }];
        }];
    }

}



- (void)qyFunc_closeRoomWithNeedRequestLeave:(BOOL)needRequest {
    
    [self qyFunc_removeHeartBeatTimer];
    
    [self qyFunc_destroy];
    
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
            [self.navigationController popToViewController:popVc animated:NO];
        } else {
            [self.navigationController popViewControllerAnimated:NO];
        }
        
    } else {
        [self.navigationController popViewControllerAnimated:NO];
    }
    
    if (needRequest) {
        [QYCLA_VoiceRoomTool qyFunc_closeSuspensionWithSuccessHandler:^{
            
        } needRequest:needRequest];
    }
    
    [self removeFromParentViewController];
    
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        return;
    }
    return;
    [self showCollection];
}
/// 废弃
- (void)showCollection {
    QYCLA_XZCollectionManager *qyParm_baseModel = [QYCLA_XZCollectionManager qyFunc_getUserModelWithRoomId:kstrForMat(self.qyParm_baseModel.room_id, kHMD("-Collection"))];
    if (qyParm_baseModel.isCollection || qyParm_baseModel.isNotRemind || _qyParm_mengxinTime < 180) {
        return;
    }
    QYCLA_XZCollectionRoomView *view = [[QYCLA_XZCollectionRoomView alloc] init];
    view.model = qyParm_baseModel;
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
    LeeHeaderColor([UIColor clearColor])
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = view;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeMaxWidth(view.width)
    .LeeClickBackgroundClose(YES)
    .LeeShow();
}


#pragma mark - 心跳
- (void)qyFunc_addHeartBeat {
    
    self.qyParm_heartTime = qyParm_heartTime;
//    [self qyFunc_heartBeat];
    
    CGFloat perTime = 1.0;
    if (!self.qyParm_roomTimer) {
        dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
        self.qyParm_roomTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
        dispatch_time_t start = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC));
        uint64_t interval = (uint64_t)(perTime * NSEC_PER_SEC);
        dispatch_source_set_timer(self.qyParm_roomTimer, start, interval, 0.0 * NSEC_PER_SEC);
        dispatch_source_set_event_handler(self.qyParm_roomTimer, ^{
            
            self.qyParm_heartTime -= perTime;
            self.qyParm_followTime  += 1;
            self.qyParm_mengxinTime += 1;
            
            if (self.qyParm_redPacketEndTime > 0) {
                self.qyParm_redPacketEndTime--;
            }
            
            dispatch_async(dispatch_get_main_queue(), ^{
                if (self.qyParm_mengxinTime > qyParm_mengxinTime && !self.qyParm_isOpen && [QYCLA_UserDefaults qyFunc_getUserModel].device_first_recharge_url.isNotBlank) {
                    self.qyParm_isOpen = YES;
                    [self mengxinPop];
                }
                [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomTimerNotification object:nil];
                if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
                    if (self.qyParm_mengxinTime == qyParm_mengxinTime){
                        if (!self.qyParm_baseModel.is_MyLive && [self.qyParm_baseModel.on_live_flg isEqualToString:@"Y"]) {
                            [self requestInSeat];
                        }
                    }
                    if ([self.qyParm_baseModel.user_follow_flg isEqualToString:@"N"]) {
                        if (self.qyParm_followTime == qyParm_followTime) {
                            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomDoNotFollowNotification object:nil];
                        }
                    }
                }else{
                    if (self.qyParm_baseModel.is_collect == NO) {
                        if (self.qyParm_followTime == qyParm_followTime) {
                            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomDoNotFollowNotification object:nil];
                        }
                    }
                }
                
                if (self.qyParm_redPacketEndTime >= 0 && self.qyParm_redPacket) {
                    [self.qyParm_redPacket qyFunc_setEndDuration:self.qyParm_redPacketEndTime];
                }
                
                if (self.qyParm_heartTime <= 0) {
                    self.qyParm_heartTime = qyParm_heartTime;
                    [self qyFunc_heartBeat];
                }
                
            });
        });
        dispatch_resume(self.qyParm_roomTimer);
    }
    
    
    
}

- (void)requestInSeat {
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/sendInviteOnSeat") pamameters:@{@"room_id":self.qyParm_baseModel.room_id} qySucHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)qyFunc_heartBeat {
    
    if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive] && !self.qyParm_baseModel.is_onSeat &&!self.qyParm_baseModel.is_onHost) {
        if (_qyParm_mengxinTime == 20) {
            [[NSNotificationCenter defaultCenter] postNotificationName:@"Up" object:nil];
        }
    }
    MJWeakSelf
    if (KwsMgr.status == HXSocketStatusConnected) {
        NSDictionary *dic = @{@"r":kHMD("room_heartbeat"),@"p":@{kHMD("public_app_os"):@"ios",@"room_id":self.qyParm_baseModel.room_id,@"fans_group_flg":self.qyParm_baseModel.fans_group_flg}};

        [KwsMgr sendMessage:[dic yy_modelToJSONString]];
        [KwsMgr setBackMsg:^(NSDictionary * _Nonnull data) {
            if ([data objectForKey:@"data"]) {
                [weakSelf heartData:[data objectForKey:@"data"]];
            }
        }];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/heartbeat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        [weakSelf heartData:data];
        kLog(@"---房间心跳");
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        NSInteger code = [[responseObject valueForKey:@"c"] integerValue];
        if (code == 10031) {
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

- (void)heartData:(NSDictionary *)data {
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        NSString *live_hot_rank = [data objectForKey:kHMD("live_hot_rank")];

        if (live_hot_rank.isNotBlank) {
            [self.qyParm_live qyFunc_refreshRank:live_hot_rank];
        }
        NSString *fans_group_gift_flg = [NSString stringWithFormat:@"%@",[data objectForKey:@"fans_group_gift_flg"]];;
        if (fans_group_gift_flg.isNotBlank) {
            [QYCLA_MGJRouter openURL:kHMD("fanstFreegiftViewshow") withUserInfo:@{} completion:nil];
        }else{
            if ([self.qyParm_baseModel.fans_group_flg isEqualToString:@"Y"]) {
                [QYCLA_MGJRouter openURL:kHMD("fanstFreegiftViewshow") withUserInfo:@{} completion:nil];
            }
        }
        
        if (self.qyParm_baseModel.is_MyLive) {
            NSString *qyParm_can = [NSString stringWithFormat:@"%@",[data objectForKey:kHMD("can_use_seat_count")]];
            if (![self.qyParm_baseModel.can_use_seat_count isEqualToString:qyParm_can]) {
                self.qyParm_baseModel.can_use_seat_count = qyParm_can;
                [self.qyParm_live qyFunc_refreshSeatContainerView:self.qyParm_baseModel];
            }
        }
        NSString *on_live = [data objectForKey:kHMD("on_live_flg")];
        if (![on_live isEqualToString:self.qyParm_on_live_flg]) {
            self.qyParm_on_live_flg = on_live;
            if ([on_live isEqualToString:@"N"]) {

                [[ZegoExpressEngine sharedEngine] stopPublishingStream];
                [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
            }
        }
    }
    self.qyParm_lastNetStatus = [QYCLA_YZEUIKit sharedInstance].qyParm_netStatus;
}


- (void)qyFunc_requestNewestBaseInfo {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/detail") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *d = [responseObject valueForKey:@"d"];
        
        QYCLA_VoiceRoomBaseModel *qyParm_baseModel = [QYCLA_VoiceRoomBaseModel qyFunc_modelWithJson:d];
        NSArray *array = qyParm_baseModel.room_seat;
        for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in array) {
            qyParm_seatModel.room_friend_hat_info = qyParm_baseModel.room_friend_hat_info;
            if ([qyParm_seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
                if ([qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
                    self.qyParm_baseModel.is_onHost = YES;
                } else {
                    self.qyParm_baseModel.is_onSeat = YES;
                }
                break;
            }
        }
        
        
        self.qyParm_baseModel.room_total_radio_guard = qyParm_baseModel.room_total_radio_guard;
        self.qyParm_baseModel.user_radio_guard_top_flg = qyParm_baseModel.user_radio_guard_top_flg;
        self.qyParm_baseModel.room_friend_hat_info = qyParm_baseModel.room_friend_hat_info;
        self.qyParm_baseModel.battle_result = qyParm_baseModel.battle_result;
        self.qyParm_baseModel.room_team_battles_value = qyParm_baseModel.room_team_battles_value;
        self.qyParm_baseModel.room_step_duration = qyParm_baseModel.room_step_duration;
        self.qyParm_baseModel.room_step = qyParm_baseModel.room_step;
        self.qyParm_baseModel.count_down_list = qyParm_baseModel.count_down_list;
        self.qyParm_baseModel.share = qyParm_baseModel.share;
        self.qyParm_baseModel.room_owner_info = qyParm_baseModel.room_owner_info;
        self.qyParm_baseModel.room_seat = array;
        self.qyParm_baseModel.fast_chat = qyParm_baseModel.fast_chat;
        self.qyParm_baseModel.collect_flg = qyParm_baseModel.collect_flg;
        self.qyParm_baseModel.user_role_flg = qyParm_baseModel.user_role_flg;
        self.qyParm_baseModel.system_notice = qyParm_baseModel.system_notice;
        self.qyParm_baseModel.room_seat_wait_count = qyParm_baseModel.room_seat_wait_count;
        self.qyParm_baseModel.room_total_rich = qyParm_baseModel.room_total_rich;
        self.qyParm_baseModel.room_total_coin = qyParm_baseModel.room_total_coin;
        self.qyParm_baseModel.room_welcome_word = qyParm_baseModel.room_welcome_word;
        self.qyParm_baseModel.room_notice_title = qyParm_baseModel.room_notice_title;
        self.qyParm_baseModel.room_notice_word = qyParm_baseModel.room_notice_word;
        self.qyParm_baseModel.room_live_model = qyParm_baseModel.room_live_model;
        self.qyParm_baseModel.room_cover = qyParm_baseModel.room_cover;
        self.qyParm_baseModel.egg_open_flg = qyParm_baseModel.egg_open_flg;
        self.qyParm_baseModel.room_heart_stat_open_flg = qyParm_baseModel.room_heart_stat_open_flg;
        self.qyParm_baseModel.room_auth_flg = qyParm_baseModel.room_auth_flg;
        self.qyParm_baseModel.room_category = qyParm_baseModel.room_category;
        self.qyParm_baseModel.room_background = qyParm_baseModel.room_background;
        self.qyParm_baseModel.room_background_img = qyParm_baseModel.room_background_img;
        self.qyParm_baseModel.room_background_source = qyParm_baseModel.room_background_source;
        self.qyParm_baseModel.room_online_count = qyParm_baseModel.room_online_count;
        self.qyParm_baseModel.room_number = qyParm_baseModel.room_number;
        self.qyParm_baseModel.room_name = qyParm_baseModel.room_name;
        self.qyParm_baseModel.rand_reward_start_duration = qyParm_baseModel.rand_reward_start_duration;
        self.qyParm_baseModel.rand_reward_end_duration = qyParm_baseModel.rand_reward_end_duration;
        self.qyParm_baseModel.rand_reward_id = qyParm_baseModel.rand_reward_id;
        self.qyParm_baseModel.msg_show = qyParm_baseModel.msg_show;
        self.qyParm_baseModel.game_status = qyParm_baseModel.game_status;
        
        [self qyFunc_setBackgroundImage];
        
        [self updateNavView];
        [self reloadSubVCModel];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)reloadSubVCModel {
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        [self.qyParm_live qyFunc_setInteractControllerDataWithModel:self.qyParm_baseModel];
    }else{
        [self.qyParm_interact qyFunc_setInteractControllerDataWithModel:self.qyParm_baseModel];
    }
}

- (void)qyFunc_removeHeartBeatTimer {
    
    if (self.qyParm_roomTimer) {
        dispatch_cancel(self.qyParm_roomTimer);
        self.qyParm_roomTimer = nil;
    }
    
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOCloseRoomNotification object:nil];
}







- (void)qyFunc_getNewToken {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/getAgoraToken") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}



#pragma mark - 浮窗
- (BOOL)jp_isHideNavigationBar {
    return YES;
}

- (NSString *)jp_suspensionTitle {
    return self.qyParm_baseModel.room_name;
}


- (void)jp_clickToClose {
    [self qyFunc_closeRoomWithNeedRequestLeave:YES];
}

- (void)jp_requestSuspensionLogoImageWithLogoView:(UIImageView *)qyParm_logoView {
    
    [qyParm_logoView qyFunc_setImageWithUrl:self.qyParm_baseModel.room_cover];
    
}
- (void)jp_remoteVoiceSwitchWithVoiceButton:(UIButton *)qyParm_voiceButton {
    if (self.qyParm_baseModel.isCloseRemoteVoice == YES) {
        [qyParm_voiceButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_suspension_remote_voice_closed")] forState:UIControlStateNormal];
    } else {
        [qyParm_voiceButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_suspension_remote_voice_opened")] forState:UIControlStateNormal];
    }
}
- (void)jp_remoteVoiceSwitchOperationWithVoiceButton:(UIButton *)qyParm_voiceButton {
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        [self.qyParm_live qyFunc_closeOrOpenRemoteVoice];
    }else{
        [self.qyParm_interact qyFunc_closeOrOpenRemoteVoice];
    }
    if (self.qyParm_baseModel.isCloseRemoteVoice == YES) {
        [qyParm_voiceButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_suspension_remote_voice_closed")] forState:UIControlStateNormal];
        
    } else {
        [qyParm_voiceButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_suspension_remote_voice_opened")] forState:UIControlStateNormal];
        
    }
    
}

#pragma mark - 首冲

- (void)mengxinPop {
    
    NSString *mxKey = kHMD("mxnowDate");
    
    
    NSUserDefaults *userDefault = [NSUserDefaults standardUserDefaults];
    NSDate *now = [NSDate date];
    NSDate *agoDate = [userDefault objectForKey:mxKey];
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"yyyy-MM-dd"];
    
    NSString *ageDateString = [dateFormatter stringFromDate:agoDate];
    NSString *nowDateString = [dateFormatter stringFromDate:now];
    
    if (![ageDateString isEqualToString:nowDateString]) {
        
        NSDate *nowDate = [NSDate date];
        NSUserDefaults *dataUser = [NSUserDefaults standardUserDefaults];
        [dataUser setObject:nowDate forKey:mxKey];
        [dataUser synchronize];
        
//        [self shoRechargePop];
    }
    
}
- (void)shoRechargePop {
    QYCLA_XZMengxinChargePopView *popView = [[QYCLA_XZMengxinChargePopView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(315), kScaleWidth(370))];
    popView.qyParm_pushWebAction = ^{
        [LEEAlert closeWithCompletionBlock:^{
            [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
            }];
        }];
    };
    [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:popView isClickClose:true];
}

- (void)qyFunc_live_hostLeave {
    NSString *showStr = @"主播掉线啦，亲亲耐心等待下哦~";
    [self showTips:showStr];
}

- (void)qyFunc_live_hostEnter {
    [QYCLA_MGJRouter openURL:kHMD("LiveBackCannle")];
}

- (void)showTips:(NSString *)showStr {
    CGRect rect = [self.qyParm_liveTopNavView convertRect:self.qyParm_liveTopNavView.containerView.frame toView:self.view];
    CGRect rect2 = [self.qyParm_liveTopNavView convertRect:self.qyParm_liveTopNavView.qyParm_hostImageView.frame toView:self.view];
    
    QYCLA_AnnouncementAlertView *announcement = [[QYCLA_AnnouncementAlertView alloc]initWithFrame:self.view.bounds title:showStr origin:CGPointMake(rect.origin.x+rect2.origin.x + rect2.size.width*0.5, CGRectGetMaxY(rect) + kScaleWidth(10))];
    [self.view addSubview:announcement];
}


#pragma mark - 红包
- (void)eiliao_setUpRedPacket {
    
    if ([self.qyParm_baseModel.rand_reward_start_duration integerValue] > 0) {
        return;
    }
    if (self.qyParm_baseModel.rand_reward_id.isNotBlank && ![self.qyParm_baseModel.rand_reward_id isEqualToString:@"0"]) {
        if ([self.qyParm_baseModel.rand_reward_id isEqualToString:self.qyParm_redPacket.qyParm_rand_reward_id]) {
            return;
        }
        [self qyFunc_redPacketEnd];
        
        NSInteger time = [self.qyParm_baseModel.rand_reward_end_duration integerValue];
        if (time > 0) {
            self.qyParm_redPacketEndTime = time;
        }
        
        QYCLA_RedPacketAnimationView *qyParm_redPacket = [[QYCLA_RedPacketAnimationView alloc] initWithFrame:self.view.bounds];
        qyParm_redPacket.room_id = self.qyParm_baseModel.room_id;
        qyParm_redPacket.qyParm_rand_reward_id = self.qyParm_baseModel.rand_reward_id;
        [self.view addSubview:qyParm_redPacket];
        self.qyParm_redPacket = qyParm_redPacket;
        
        [qyParm_redPacket qyFunc_setEndDuration:self.qyParm_redPacketEndTime];
    }
}
- (void)qyFunc_redPacketWillStart:(NSNotification *)noti {
    
}
- (void)qyFunc_redPacketStart:(NSNotification *)noti {
    
    NSDictionary *d = noti.object;
    QYCLA_RedPacketModel *model = [QYCLA_RedPacketModel qyFunc_modelWithJson:d];
    
    self.qyParm_baseModel.rand_reward_id = model.rand_reward_id;
    self.qyParm_baseModel.rand_reward_end_duration = model.end_duration;
    self.qyParm_baseModel.rand_reward_start_duration = @"0";
    [self eiliao_setUpRedPacket];
}

- (void)qyFunc_redPacketEnd {
    if (self.qyParm_redPacket) {
        [self.qyParm_redPacket qyFunc_hideView];
        self.qyParm_redPacket = nil;
    }
}


#pragma mark - im信号
- (void)qyFunc_imNetStatus {
    
    if (self.qyParm_lastNetStatus != TNet_Status_Succ && [QYCLA_YZEUIKit sharedInstance].qyParm_netStatus == TNet_Status_Succ) {
        [self qyFunc_requestNewestBaseInfo];
    }
    self.qyParm_lastNetStatus = [QYCLA_YZEUIKit sharedInstance].qyParm_netStatus;
    
    
    [self qyFunc_updateNetStatus];
}

- (void)qyFunc_updateNetStatus {
    
    UIColor *defaultColor = kGreenColor;
    if (self.qyParm_lastNetStatus == TNet_Status_Succ) {
        defaultColor = kGreenColor;
    } else if (self.qyParm_lastNetStatus == TNet_Status_Connecting) {
        defaultColor = kColor(0xFFCE37);
    } else {
        defaultColor = [UIColor redColor];
    }
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        self.qyParm_liveTopNavView.qyParm_imNetStatusImageView.backgroundColor = defaultColor;
    }else{
        self.qyParm_imNetStatusImageView.backgroundColor = defaultColor;
    }
}


- (QYCLA_VoiceRoomInputMaskView *)qyParm_maskView {
    
    if (!_qyParm_maskView) {
        QYCLA_VoiceRoomInputMaskView *qyParm_maskView = [[QYCLA_VoiceRoomInputMaskView alloc] initWithFrame:self.view.bounds];
        [qyParm_maskView qyFunc_setCellDataWithModel:self.qyParm_baseModel];
        [self.view addSubview:qyParm_maskView];
        _qyParm_maskView = qyParm_maskView;
    }
    return _qyParm_maskView;
}

- (QYCLA_VoiceRoomGiftMaskView *)qyParm_giftView {
    
        if (!_qyParm_giftView) {
            if (self.qyParm_maskView == nil) {
            }
            QYCLA_VoiceRoomGiftMaskView *qyParm_giftView = [[QYCLA_VoiceRoomGiftMaskView alloc] initWithFrameInRoom:self.view.bounds roomId:self.qyParm_baseModel.room_id];
            qyParm_giftView.showRedBagGift = [self.qyParm_baseModel.red_envelope_flg isEqualToString:@"Y"];
            qyParm_giftView.delegate = self;
    
            if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
                self.qyParm_live.animatedView.frame = self.view.bounds;
                self.qyParm_live.qyParm_giftSpreadView.qyParm_liveTopNavView = self.qyParm_liveTopNavView;
                [self.view addSubview:self.qyParm_live.qyParm_giftSpreadView];
                [self.view addSubview:self.qyParm_live.animatedView];
            }else{
                self.qyParm_interact.qyParm_datingResultView.frame = self.view.bounds;
                [self.view addSubview:self.qyParm_interact.qyParm_datingResultView];
                self.qyParm_interact.animatedView.frame = self.view.bounds;
                [self.view addSubview:self.qyParm_interact.animatedView];
            }
    
            [self.view addSubview:qyParm_giftView];
            _qyParm_giftView = qyParm_giftView;
        }
    return _qyParm_giftView;
}

- (QYCLA_VoiceRoomGiftDrawView *)qyParm_giftDrawView{
    if (!_qyParm_giftDrawView) {
        QYCLA_VoiceRoomGiftDrawView *view = [[QYCLA_VoiceRoomGiftDrawView alloc]initWithFrame:self.view.bounds];
        view.hidden = true;
        [self.view addSubview:view];
        _qyParm_giftDrawView = view;
    }
    return _qyParm_giftDrawView;
}

- (SVGAPlayer *)qyParm_backWingsImage{
    if (!_qyParm_backWingsImage) {
        SVGAPlayer *ple = [SVGAPlayer new];
        _qyParm_backWingsImage = ple;
    }
    return _qyParm_backWingsImage;
}

- (void)qyFunc_roomGiftMaskShowDarwViewBySelectGiftId:(NSString *)giftId{
    self.qyParm_giftDrawView.hidden = false;
    [self.qyParm_giftDrawView qyFunc_updateSelectUserID:self.qyParm_giftView.qyParm_select_user_id];
    self.qyParm_giftDrawView.qyParm_select_gift_id = giftId;
    [self.qyParm_giftDrawView qyFunc_showView];
}


- (QYCLA_VoiceRoomPrivateChatListView *)qyParm_chatListView {
    
    if (!_qyParm_chatListView) {
        QYCLA_VoiceRoomPrivateChatListView *qyParm_chatListView = [[QYCLA_VoiceRoomPrivateChatListView alloc] init];
        qyParm_chatListView.view.frame = self.view.bounds;
        [self addChildViewController:qyParm_chatListView];
        [self.view addSubview:qyParm_chatListView.view];
        _qyParm_chatListView = qyParm_chatListView;
    }
    return _qyParm_chatListView;
}

- (void)qyFunc_destroy {
//    [self closeGame];
    [self.qyParm_pkBaseView removeSelf];
    
    if (self.qyParm_pkBaseView.qyParm_resultModel.pk_room_id.isNotBlank) {
        [[ZegoExpressEngine sharedEngine] logoutRoom:self.qyParm_pkBaseView.qyParm_resultModel.pk_room_id];
    }
    
    [[ZegoExpressEngine sharedEngine] logoutRoom:self.qyParm_baseModel.room_id];
    [[ZegoExpressEngine sharedEngine] setEventHandler:nil];
    
    
    [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        [self.qyParm_live qyFunc_deallocOpration];
        [self.qyParm_liveTopNavView qyFunc_deallocView];
    }else{
        [self.qyParm_interact qyFunc_deallocOpration];
    }
    [self.qyParm_navigationView qyFunc_deallocView];
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


- (void)dealloc {
    
    kLog(@"---%@房间销毁了", self);
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (QYCLA_LiveTopNavView *)qyParm_liveTopNavView{
    if (!_qyParm_liveTopNavView) {
        QYCLA_LiveTopNavView *voew  = [[QYCLA_LiveTopNavView alloc]init];
        _qyParm_liveTopNavView = voew;
    }
    return _qyParm_liveTopNavView;
}

- (CGRect)qyFunc_getHostSeatFrame {
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        CGRect rect = [self.qyParm_liveTopNavView convertRect:self.qyParm_liveTopNavView.containerView.frame toView:self.view];
        CGRect rect2 = [self.qyParm_liveTopNavView convertRect:self.qyParm_liveTopNavView.qyParm_hostImageView.frame toView:self.view];
        
        return CGRectMake(rect.origin.x+rect2.origin.x , rect.origin.y+rect2.origin.y , rect2.size.width, rect2.size.height);
    }else{
        return [self.qyParm_interact.qyParm_giftSpreadView.qyParm_hostView qyFunc_getHostSeatFrame];
    }
    
}


- (QYCLA_XZRoomHotDetailView *)qyParm_hotDetailView {
    if (!_qyParm_hotDetailView) {
        _qyParm_hotDetailView = [[QYCLA_XZRoomHotDetailView alloc] init];
        _qyParm_hotDetailView.view.frame = self.view.bounds;
        [self addChildViewController:_qyParm_hotDetailView];
        [self.view addSubview:_qyParm_hotDetailView.view];
    }
    return _qyParm_hotDetailView;
}


- (QYCLA_PKSmallBaseView *)qyParm_pkBaseView {
    if (!_qyParm_pkBaseView) {
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
            _qyParm_pkBaseView = [[QYCLA_PKSmallBaseView alloc] initLive];
            [self.qyParm_live.view addSubview:self.qyParm_allNoitceView];
            [self.qyParm_live.view addSubview:_qyParm_pkBaseView];
        }else{
            _qyParm_pkBaseView = [[QYCLA_PKSmallBaseView alloc] init];
            [self.qyParm_interact.view addSubview:self.qyParm_allNoitceView];
            [self.qyParm_interact.view addSubview:_qyParm_pkBaseView];
        }
        
//        _qyParm_pkBaseView.qyParm_baseModel = self.qyParm_baseModel;
    }
    return _qyParm_pkBaseView;
}

- (QYCLA_WQWRoomAllNoticeView *)qyParm_allNoitceView{
    if (!_qyParm_allNoitceView) {
        _qyParm_allNoitceView = [QYCLA_WQWRoomAllNoticeView new];
        _qyParm_allNoitceView.qyParm_baseModel = self.qyParm_baseModel;
        _qyParm_allNoitceView.hidden = true;
    }
    return _qyParm_allNoitceView;
}



- (void)onRoomStateUpdate:(ZegoRoomState)state errorCode:(int)errorCode extendedData:(NSDictionary *)extendedData roomID:(NSString *)roomID {
    if (state == ZegoRoomStateConnected && errorCode == 0) {
        if ([roomID isEqualToString:self.qyParm_baseModel.room_id]) {
            if (!self.qyParm_interact.qyParm_baseModel.isCloseRemoteVoice) {
                [[ZegoExpressEngine sharedEngine] muteSpeaker:false];
            }
            [[ZegoExpressEngine sharedEngine] setAudioRouteToSpeaker:true];
        }
        kLog(@"🚩 🚪 Login room success");
        
        if (self.qyParm_baseModel.is_onHost) {
            NSString *qyParm_defaultId = [NSString backRoomId:self.qyParm_baseModel.room_id userId:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
            ZegoPublisherConfig *confg = [ZegoPublisherConfig new];
            confg.roomID = _qyParm_baseModel.room_id;
            [[ZegoExpressEngine sharedEngine] startPublishingStream:qyParm_defaultId config:confg channel:(ZegoPublishChannelMain)];
        }
        
        MJWeakSelf;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (weakSelf.qyParm_playMusicPath) {
                [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_playMusicByPath:weakSelf.qyParm_playMusicPath];
            }
        });
        
        
        
    }
}

- (void)onRoomStateChanged:(ZegoRoomStateChangedReason)reason
                 errorCode:(int)errorCode
              extendedData:(NSDictionary *)extendedData
                    roomID:(NSString *)roomID{
    self.defaltReason = reason;
   if (reason == ZegoRoomStateChangedReasonReconnecting){
        AsyncRunAfter(^{
            if (self && self.defaltReason == ZegoRoomStateChangedReasonReconnecting) {
                [self qyFunc_closeRoomWithNeedRequestLeave:YES];
            }
        }, 10);
       kLog(@"机构重连中");
    }
}

- (void)onRemoteSoundLevelUpdate:(NSDictionary<NSString *, NSNumber *> *)soundLevels {
    kLog(@"说话的回调流---%@",soundLevels);
    
    
    MJWeakSelf;
    
    [soundLevels enumerateKeysAndObjectsUsingBlock:^(NSString * _Nonnull key, NSNumber * _Nonnull obj, BOOL * _Nonnull stop) {
        
        if (obj.floatValue <= 0.1) {
            return;
        }
        
        [weakSelf.qyParm_baseModel.room_seat enumerateObjectsUsingBlock:^(YZEVoiceRoomBaseRoomSeatModel * _Nonnull qyParm_seatModel, NSUInteger idx, BOOL * _Nonnull stop) {
            
            NSString *user = [NSString backRoomId:_qyParm_baseModel.room_id userId:qyParm_seatModel.user_id];
            
            if (qyParm_seatModel.user_id == 0 || ![key isEqualToString:user]) return;
            
            NSMutableDictionary *data = [NSMutableDictionary dictionary];
            data[@"seat_number"] = qyParm_seatModel.room_seat_number;
            
            data[@"user_id"] = qyParm_seatModel.user_id;

            
            
            data[kHMD("user_sound_wave_source")] = qyParm_seatModel.user_sound_wave_source;
            
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSeatRippleNotification object:[data copy]];
        }];
    }];
    
}




- (void)onCapturedSoundLevelUpdate:(NSNumber *)soundLevel {
    kLog(@"自己的回调流---%@",soundLevel);
    
    if (soundLevel.floatValue <= 0.000001) {
        return;
    }
    
    for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
        if (![[QYCLA_UserDefaults qyFunc_getUserModel].user_id isEqualToString:qyParm_seatModel.user_id]) continue;
        
        if (self.qyParm_baseModel.is_micCloseBySelf) {
            return;
        }
        
        NSMutableDictionary *data = [NSMutableDictionary dictionary];
        data[@"seat_number"] = qyParm_seatModel.room_seat_number;
        
        
        
        data[@"user_id"] = qyParm_seatModel.user_id;

        
        
        data[kHMD("user_sound_wave_source")] = qyParm_seatModel.user_sound_wave_source;
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSeatRippleNotification object:[data copy]];
    }
    
    
}


- (void)onPlayerStateUpdate:(ZegoPlayerState)state errorCode:(int)errorCode extendedData:(NSDictionary *)extendedData streamID:(NSString *)streamID {
    if (state == ZegoPlayerStatePlaying && errorCode == 0) {
        kLog(@"🚩 📥 Playing stream success");
    }
}

- (void)onPublisherStateUpdate:(ZegoPublisherState)state errorCode:(int)errorCode extendedData:(NSDictionary *)extendedData streamID:(NSString *)streamID {
    if (state == ZegoPublisherStatePublishing && errorCode == 0) {
        kLog(@"🚩 📤 Publishing stream success");
    }
    
}

- (void)onRoomUserUpdate:(ZegoUpdateType)updateType userList:(NSArray<ZegoUser *> *)userList roomID:(NSString *)roomID {
    
    kLog(@"房间状态改变---,人%@,房间id-%@",userList,roomID);
}

- (void)onRoomStreamUpdate:(ZegoUpdateType)updateType streamList:(NSArray<ZegoStream *> *)streamList extendedData:(nullable NSDictionary *)extendedData roomID:(NSString *)roomID {
    
    kLog(@"房间流回调----%@ -----%@",streamList,roomID);
    
    [streamList enumerateObjectsUsingBlock:^(ZegoStream * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (updateType == ZegoUpdateTypeAdd) {
            if (![roomID isEqualToString:self.qyParm_baseModel.room_id]) {
                [self.qyParm_moreRoom addObject:obj];
            }
            
            if ([obj.user.userID isEqualToString: [QYCLA_UserDefaults qyFunc_getUserModel].user_id]) return;
            ZegoPlayerConfig *confg1 = [ZegoPlayerConfig new];
            confg1.roomID = roomID;
            [[ZegoExpressEngine sharedEngine] startPlayingStream:obj.streamID config:confg1];
        } else {
            [[ZegoExpressEngine sharedEngine] stopPlayingStream:obj.streamID];
            if (![roomID isEqualToString:self.qyParm_baseModel.room_id]) {
                [self.qyParm_moreRoom removeObject:obj];
            }
        }
    }];
}

- (NSMutableArray *)qyParm_moreRoom {
    if (!_qyParm_moreRoom) {
        _qyParm_moreRoom = @[].mutableCopy;
    }
    return _qyParm_moreRoom;
}


- (QYCLA_UserMountView *)qyParm_mountView {
    
    if (!_qyParm_mountView) {
        QYCLA_UserMountView *qyParm_mountView = [[QYCLA_UserMountView alloc] init];
        qyParm_mountView.userInteractionEnabled = false;
        [self.view addSubview:qyParm_mountView];
        _qyParm_mountView = qyParm_mountView;
    }
    return _qyParm_mountView;
}

-(QYCLA_PatterSeleteRetionView *)seleteRetionView{
    if (!_seleteRetionView){
        _seleteRetionView = [[QYCLA_PatterSeleteRetionView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
        [self.view addSubview:_seleteRetionView];
    }
    return _seleteRetionView;
}
-(QYCLA_PatterResultView *)patterResultView{
    if (!_patterResultView){
        _patterResultView = [[QYCLA_PatterResultView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
        [self.view addSubview:self.patterResultView];

    }
    return _patterResultView;
}

-(SaleResultView *)bidingResultView{
    if (!_bidingResultView){
        _bidingResultView = [[SaleResultView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
        [self.view addSubview:_bidingResultView];
    }
    return _bidingResultView;
}
@end

