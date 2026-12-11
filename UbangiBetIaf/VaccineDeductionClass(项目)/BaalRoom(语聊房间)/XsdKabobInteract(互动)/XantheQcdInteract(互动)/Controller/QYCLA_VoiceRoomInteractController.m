
#import "QYCLA_VoiceRoomInteractController.h"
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
#import "QYCLA_XZDispatchRoomHostView.h"
#import "QYCLA_XZBossDemandView.h"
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
#import "QYCLA_XZSingerGuideView.h"
#import "QYCLA_WOnSeatSvgaView.h"
#import "QYCLA_JPTreasureShowManager.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "QYCLA_VoiceRoomMessageDragon.h"


@interface QYCLA_VoiceRoomInteractController ()<XZDispatchRoomHostViewDelegate, YZEVoiceRoomFunctionViewDelegate, YZEVoiceRoomSeatContainerViewDelegate, YZEBattleChooseTeamViewDelegate, YZERadioChooseGuardTypeViewDelegate,
UIPopoverPresentationControllerDelegate>
@property (nonatomic, strong) QYCLA_XZDispatchRoomHostView *qyParm_hostView;
@property (nonatomic, weak) QYCLA_VoiceRoomFunctionView *qyParm_functionView;
@property (nonatomic, strong) QYCLA_VoiceRoomSeatContainerView *qyParm_seatContainerView;

//消息的分类
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) NSMutableArray *messageVCs;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;


@property (nonatomic, copy) NSString *qyParm_wait_count;

@property (nonatomic, copy) NSString *qyParm_bossWait_count;


@property (nonatomic, strong) QYCLA_VoiceRoomRedBagAnimationView *qyParm_redBagView;

@property (nonatomic, strong) QYCLA_GifFaceView *qyParm_faceView;
@property (nonatomic, weak) QYCLA_VoiceRoomHitEggGetGiftView *qyParm_eggGiftView;

//个人的入场特效
@property (nonatomic, strong) QYCLA_EnterRoomAnimationView *qyParm_enterView;
////爵位的入场特效
//@property (nonatomic, weak) QYCLA_XZSvgaEenterRoomView *qyParm_goRoomView;
////爵位等级的动画图  nobility_level_up_notify_source
@property (nonatomic, weak) QYCLA_XZSvgaEenterRoomView *qyParm_jwCongratulationsView;
//关系列表的动画图
@property (nonatomic, weak) QYCLA_WOnSeatSvgaView *qyParm_btwOnseatAnimView;

@property (nonatomic, weak) SDAnimatedImageView *qyParm_eggButton;

@property (nonatomic, assign) BOOL qyParm_isFirstTimeOnSeat;

@property (nonatomic, assign) BOOL qyParm_isConnected;
//活动的View
@property (nonatomic, strong) QYCLA_ActivityView *qyParm_activityView;
//茶会
@property (nonatomic, strong) SDAnimatedImageView * teamBtn;

@property (nonatomic, strong) QYCLA_XZOrderPopView *qyParm_orderPopView;

@property (nonatomic, copy) NSString *qyParm_orderSeatNum;


@property (nonatomic, strong) UILabel *qyParm_redBagCountLabel;
@property (nonatomic, strong) UILabel *qyParm_redBagTimeLabel;
@property (nonatomic, weak) UIImageView *qyParm_redBagBgImageView;
@property (nonatomic, strong) QYCLA_XZTimeCountdown *qyParm_redTimer;
@property (nonatomic, strong) YZEVoiceRoomBaseRedEnvelopeModel *qyParm_redBagModel;
@property (nonatomic, strong) NSMutableArray *qyParm_giftArr;

@property (nonatomic, strong) QYCLA_XZFreeHeartView *qyParm_heartView;

@property (nonatomic, strong) XZRankPopView *qyParm_rankPopView;

@property (nonatomic, strong) QYCLA_YCMenuView *qyParm_menuView;

@property (nonatomic, assign) BOOL qyParm_isShowUserGuildView;

@property(nonatomic, copy) NSString *qyParm_pkHeight;
@property(nonatomic, copy) NSString *qyParm_noticeHeight;
@property(nonatomic, copy) void (^allnoticeBlock)(CGFloat y);



@end
static NSString *const EGG_ANIMATION_KEY = @"EGG_ANIMATION_KEY";
@implementation QYCLA_VoiceRoomInteractController

- (void)qyFunc_viewWillAppear{
}

- (void)qyFunc_viewWillDisappear {
}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];

    self.qyParm_isFirstTimeOnSeat = YES;
    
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
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/activity/list") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *d = [responseObject valueForKey:@"d"];
        NSArray *list = [d valueForKey:@"list"];
        if (list.count > 0) {
            weakSelf.qyParm_activityView.hidden = NO;
            [weakSelf.qyParm_activityView qyFunc_setActivityDataWithArray:list];
        } else {
            weakSelf.qyParm_activityView.hidden = YES;
            if ([weakSelf.qyParm_baseModel.egg_open_flg isEqualToString:@"Y"]) {
                weakSelf.qyParm_activityView.whc_Size(0, 0).whc_BottomSpaceToView(0,weakSelf.qyParm_eggButton);
            }else{
                weakSelf.qyParm_activityView.whc_Size(0, 0).whc_BottomSpaceToView(0,weakSelf.qyParm_redBagBgImageView );
            }
        }
       
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


- (void)qyFunc_addNotification {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateNotice:) name:qyParm_MCOUpdateNoticeSuccessNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterHostSeat:) name:qyParm_MCOEnterHostSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveHostSeat:) name:qyParm_MCOLeaveHostSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterNormalSeat:) name:qyParm_MCOEnterNoramlSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveNormalSeat:) name:qyParm_MCOLeaveNormalSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_changeNormalSeat:) name:qyParm_MCOChangeSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveRoom:) name:qyParm_MCOLeaveRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterSeatQueue:) name:qyParm_MCOEnterSeatQueueNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_changeSeatMicStatus:) name:qyParm_MCOChangeSeatMicStatusNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveSeatQueue:) name:qyParm_MCOLeaveSeatQueueNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_clearSeatQueue:) name:qyParm_MCOClearSeatQueueNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(prohibitTalk:) name:qyParm_MCOProhibitTalkNotification object:nil];
    
    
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
        
        //礼物心动值更新
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] && self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo){
            
            NSDictionary * dic = [userInfo valueForKey:kHMD("room_patted_info")];
            if (dic.allKeys.count >0){
                [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshIntimacyNotification object:[userInfo valueForKey:kHMD("room_patted_info")]];
            }
        }
        //拍卖房心动值更新
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding] && self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree){
            
            NSDictionary * dic = [userInfo valueForKey:kHMD("room_intimacys")];
            if (dic.allKeys.count >0){
                [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshIntimacyNotification object:[userInfo valueForKey:kHMD("room_intimacys")]];
            }
        }
        
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomSendGiftNotification2 toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        if ([userInfo valueForKey:kHMD("room_hot_value")]) {

            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_XZRoomHotChangeNotification object:[userInfo valueForKey:kHMD("room_hot_value")]];
        }
        
        //礼物心动值更新
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] && self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo){
            
            NSDictionary * dic = [userInfo valueForKey:kHMD("room_patted_info")];
            if (dic.allKeys.count >0){
                [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshIntimacyNotification object:[userInfo valueForKey:kHMD("room_patted_info")]];
            }
        }
        //拍卖房心动值更新
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding] && self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree){
            NSDictionary * dic = [userInfo valueForKey:kHMD("room_intimacys")];
            if (dic.allKeys.count >0){
                [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshIntimacyNotification object:[userInfo valueForKey:kHMD("room_intimacys")]];
            }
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
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomPattedBatchChangeRoomSeat:) name:qyParm_MCOVoiceRoomBatchChangeRoomSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomBidingBatchChangeRoomSeat:) name:qyParm_MCOVoiceRoomBidingBatchChangeRoomSeatNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomNextStep:) name:qyParm_MCOVoiceRoomNextStepNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomBidingConfigSet:) name:qyParm_MCOVoiceRoomBidingConfigSetNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomPattedHostSeleteRelation:) name:qyParm_MCOVoiceRoomHostSelectionRelationshipNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomPattedBingdingInfo:) name:qyParm_MCOVoiceRoomPattedBindingInfoNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomBingBingdingInfo:) name:qyParm_MCOVoiceRoomBidingBindingInfoNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomBingApplyQuit:) name:qyParm_MCOVoiceRoomBidingApplyQuitNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomBingRefuseQuit:) name:qyParm_MCOVoiceRoomBidingRefuseQuitNotification object:nil];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_roomPattetStep:) name:qyParm_MCOVoiceRoomChangePattedStepNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_chooseCouple:) name:qyParm_MCOVoiceRoomChooseCoupleNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_announceDatingResult:) name:qyParm_MCOVoiceRoomAnnounceDatingResultNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_announceBattleResult:) name:qyParm_MCOVoiceRoomAnnounceBattleResultNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_guardSuccess:) name:qyParm_MCOBuyGuardSuccessNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(XZ_jwShowView:) name:qyParm_XZKnighthoodNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(orderDemandPush:) name:qyParm_MCORoomOrderDemandMsgNotification object:nil];
    
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(changgeVoice) name:kHMD("room_more_function_voice_changge") object:nil];

    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_redBagComing:) name:qyParm_MCORoomRedBagComingMsgNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_showFullRedBag:) name:kHMD("YZERoomFullRedBagNotification") object:nil];

    

    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(xz_showHotSettlemente:) name:qyParm_XZRoomHotSettlementeNotification object:nil];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_XZDemandPopExpression toHandler:^(NSDictionary *routerParameters) {
        [weakSelf qyFunc_showEmoticon];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_XZUpWheat toHandler:^(NSDictionary *routerParameters) {
        
        if ([weakSelf.qyParm_baseModel.room_live_model isEqualToString:kHMD("free")]) {

            [weakSelf qyFunc_enterSeatWithSeat_number:@""];
            
        } else {
            
            if (weakSelf.qyParm_baseModel.is_applySeat) {
                [Toast showTipsViewWithString:@"您已申请上麦，等待主持同意"];
                return;
            }
            weakSelf.qyParm_baseModel.is_applySeat = true;
            
            
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否确定上麦？" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
                [weakSelf qyFunc_enterSeatWithSeat_number:@""];
            }];
        }
        
        
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_XZTipGift toHandler:^(NSDictionary *routerParameters) {
        [weakSelf showMenuView:@"点击可在背包内赠送小心心给麦上主播" showImage:[UIImage imageNamed:@"gift_pop_icon"] showView:weakSelf.qyParm_functionView.qyParm_giftButton qyParm_bgColor:[UIColor whiteColor] textColor:kColor(0x2b273a) menuH:kScaleWidth(38) radius:kScaleWidth(6) loginBlock:^{
            [weakSelf.qyParm_menuView dismiss];
        }];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [weakSelf.qyParm_menuView dismiss];
        });
        
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:@"xz://openMore-Pk" toHandler:^(NSDictionary *routerParameters) {

        [weakSelf qyFunc_functionView:weakSelf.qyParm_functionView didTouchButtonWithType:(YZEVoiceRoomFunctionViewMore) button:nil];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_WQWPKViewChangeHeight toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        weakSelf.qyParm_pkHeight = data[kHMD("height")];
        if (weakSelf.qyParm_pkHeight.isNotBlank && ![weakSelf.qyParm_pkHeight isEqualToString:@"0"]) {

            weakSelf.qyParm_pkHeight = @(weakSelf.qyParm_pkHeight.integerValue - kScaleWidth(15)).stringValue;
        }
        [weakSelf.view setNeedsLayout];
        [weakSelf.view layoutIfNeeded];
        
        void (^blockb)(CGFloat y) = data[kHMD("block")];

        blockb(weakSelf.qyParm_seatContainerView.bottom +5);
        if(weakSelf.allnoticeBlock){
            weakSelf.allnoticeBlock(weakSelf.qyParm_categoryView.mj_y - weakSelf.qyParm_noticeHeight.integerValue);
        }
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_WQWAllNoticeViewChangeHeight") toHandler:^(NSDictionary *routerParameters) {

        NSDictionary *data = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        weakSelf.qyParm_noticeHeight = data[kHMD("height")];

        [weakSelf.view setNeedsLayout];
        [weakSelf.view layoutIfNeeded];
        
        weakSelf.allnoticeBlock = data[kHMD("block")];
        @try {
            if (weakSelf.qyParm_categoryView) {
                CGFloat hei = weakSelf.qyParm_categoryView.mj_y - weakSelf.qyParm_noticeHeight.integerValue;
                weakSelf.allnoticeBlock(hei);
            }
        } @catch (NSException *exception) {
            kLog(@"fa");
        } @finally {
        }
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_WQWbossDeamand") toHandler:^(NSDictionary *routerParameters) {

        [weakSelf xz_bossDeamand];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("qyParm_WQWbossDiandan") toHandler:^(NSDictionary *routerParameters) {

        [weakSelf qyFunc_functionView:nil didTouchButtonWithType:YZEVoiceRoomFunctionViewOrder button:nil];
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

    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:@(seat_number).stringValue]];
    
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
            if ([self.qyParm_baseModel.can_pk_flg isEqualToString:@"Y"]) {
//                [XZPKRoomGameView qyFunc_homeNewbieGuidanceView];
            }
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
        
        [[ZegoExpressEngine sharedEngine] muteSpeaker:false];
        [[ZegoExpressEngine sharedEngine] muteMicrophone:false];
        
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
        
        //音乐按钮
        if (self.qyParm_baseModel.is_onHost) {
            self.qyParm_hostView.qyParm_musicBtn.hidden = false;
        }
      
    }
    [self qyFunc_setData];
    [QYCLA_MGJRouter openURL:qyParm_MCORoomUpdateGiftListRouter];
    [QYCLA_MGJRouter openURL:@"xz://updateOnSeat"];


}


- (void)qyFunc_leaveSeatWithIsHost:(BOOL)qyParm_isHost data:(NSDictionary *)data {
    NSInteger seat_number = [[data valueForKey:@"seat_number"] integerValue];

    if (seat_number == 0) {
        qyParm_isHost = YES;
        self.qyParm_baseModel.room_total_radio_guard = @"0";

        self.qyParm_hostView.qyParm_guardBtn.hidden = YES;
    } else {
        qyParm_isHost = NO;
    }
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:@(seat_number).stringValue]];
    
    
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
        
        //音乐按钮
        if (self.qyParm_baseModel.is_onHost) {
            self.qyParm_hostView.qyParm_musicBtn.hidden = true;
        }

    }
    qyParm_seatModel.user_id = @"0";

    qyParm_seatModel.user_nickname = @"";

    qyParm_seatModel.user_avatar = @"";
    qyParm_seatModel.user_avatar_frame = @"";

    qyParm_seatModel.isMuteBySelf = NO;
    qyParm_seatModel.user_frame_source = @"";
    qyParm_seatModel.user_avatar_frame_svga = @"";

    qyParm_seatModel.isShowingEmoticon = NO;
    qyParm_seatModel.is_last_month_super_user = @"";

    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder] && seat_number == 7){
        self.qyParm_baseModel.room_step = 0;
    }
    [self qyFunc_setData];
    [QYCLA_MGJRouter openURL:qyParm_MCORoomUpdateGiftListRouter];
    [QYCLA_MGJRouter openURL:@"xz://updateOnSeat"];
    
}


- (void)qyFunc_changeGameDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    self.qyParm_baseModel.room_play_game = qyParm_baseModel.room_play_game;
    self.qyParm_baseModel.isInGame = qyParm_baseModel.isInGame;
    
    [self.qyParm_hostView qyFunc_changeGameDataWithModel:self.qyParm_baseModel];
    [self.qyParm_seatContainerView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    [self.qyParm_functionView qyFunc_setViewDataWithModel:self.qyParm_baseModel];

    [self refreshHeartView];
    
    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
}

- (void)refreshHeartView {
    if (self.qyParm_baseModel.isInGame) {
        self.qyParm_heartView.hidden = true;
    }else{
        if ([self.qyParm_baseModel.room_party_flg isEqualToString:@"N"]) {
            self.qyParm_heartView.hidden = true;
        } else {
//            self.qyParm_heartView.hidden = false;
            self.qyParm_heartView.hidden = true;
        }
    }
}

- (void)qyFunc_setInteractControllerDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    [self refreshHeartView];
    
    self.qyParm_heartView.time = qyParm_baseModel.heart_gift_duration;
    self.qyParm_heartView.roomId = qyParm_baseModel.room_id;
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        if ([qyParm_baseModel.wait_location isEqualToString:kHMD("boss")]) {
            self.qyParm_baseModel.is_applyBossSeat = YES;
        } else if ([qyParm_baseModel.wait_location isEqualToString:kHMD("ordinary")]){
            self.qyParm_baseModel.is_applySeat = YES;
        }
    }
    [self.qyParm_functionView qyFunc_setViewDataWithModel:qyParm_baseModel];
    self.qyParm_giftSpreadView.qyParm_baseModel = qyParm_baseModel;
    [self qyFunc_setData];
    
    [QYCLA_MGJRouter openURL:qyParm_MCOLiveRoomRefreshHeadRankRouter withUserInfo:@{kHMD("topHead"):self.qyParm_baseModel.week_rank_top_avatar,kHMD("total_rich"):self.qyParm_baseModel.room_total_rich} completion:nil];

    [self qyFunc_dSetredBagModel:self.qyParm_baseModel.red_envelope];
    
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (qyParm_baseModel.inviteUserId.isNotBlank) {
            __block YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = nil;
            [qyParm_baseModel.room_seat enumerateObjectsUsingBlock:^(YZEVoiceRoomBaseRoomSeatModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                if ([obj.user_id isEqualToString:qyParm_baseModel.inviteUserId]) {
                    qyParm_seatModel = obj;
                    *stop = true;
                    return;
                }
            }];
            if (qyParm_seatModel != nil) {
                if (qyParm_seatModel.room_seat_number.intValue == 0 || qyParm_seatModel.room_seat_number.intValue == qyParm_ROOM_BOSSINDEX) {
                    [weakSelf helloActionWithView:qyParm_seatModel.room_seat_number.intValue == 0 ? weakSelf.qyParm_hostView.qyParm_hostImageView : weakSelf.qyParm_hostView.qyParm_bossdecorationImageView];
                } else {
                    UIView *qyParm_baseView = [weakSelf.qyParm_seatContainerView qyFunc_getSeatAvatarWithSeatNumber:qyParm_seatModel.room_seat_number];
                    [weakSelf helloActionWithView:qyParm_baseView];
                }
            }
        }
        
    });
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted]){
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshPatterTimeNotification object:nil];
        }
    }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]){
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshSaleTimeNotification object:nil];
        }
    }
}


- (void)qyFunc_redBagComing:(NSNotification *)noti{
    NSDictionary *data = noti.object;
//    if (![[data objectForKey:kHMD("get_type")] isEqualToString:kHMD("all")]) {
//        return;
//    }
    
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


- (void)qyFunc_setUpView {
    
    //主持的View
    [self.view addSubview:self.qyParm_hostView];
    
    QYCLA_VoiceRoomFunctionView *qyParm_functionView = [[QYCLA_VoiceRoomFunctionView alloc] init];
    qyParm_functionView.delegate = self;
    [self.view addSubview:qyParm_functionView];
    self.qyParm_functionView = qyParm_functionView;
    
    //中间座位View
    [self.view addSubview:self.qyParm_seatContainerView];
    
    // 预加载所有子控制器的视图
    for (UIViewController *vc in self.messageVCs) {
        [vc.view layoutIfNeeded];
    }
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_categoryView reloadData];
    
    
    if ([self.qyParm_baseModel.egg_open_flg isEqualToString:@"Y"]) {

        SDAnimatedImageView *qyParm_eggButton = [SDAnimatedImageView new];
        [qyParm_eggButton setImage:[UIImage imageNamed:@"game_icon"]];
        qyParm_eggButton.userInteractionEnabled = true;
        [qyParm_eggButton addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(qyFunc_showEggView)]];
        [self.view addSubview:qyParm_eggButton];
        self.qyParm_eggButton = qyParm_eggButton;
    }
    
//    QYCLA_XZSvgaEenterRoomView *view = [[QYCLA_XZSvgaEenterRoomView alloc] init];
//    view.userInteractionEnabled = false;
//    [self.view addSubview:view];
//    self.qyParm_goRoomView = view;
//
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
    
    if ([self.qyParm_baseModel.egg_open_flg isEqualToString:@"Y"]) {
        
        self.qyParm_eggButton.whc_Size(kScaleWidth(50), kScaleWidth(50)).whc_CenterXToView(0, redBImageView).whc_BottomSpaceToView(-20, redBImageView);
        self.qyParm_activityView.whc_BottomSpaceToView(-20, self.qyParm_eggButton);
    }else{
        self.qyParm_activityView.whc_BottomSpaceToView(-20, redBImageView);
    }
    self.qyParm_activityView.whc_Size(kScaleWidth(56), kScaleWidth(56)).whc_CenterXToView(0, redBImageView);
    self.teamBtn.whc_Size(kScaleWidth(64), kScaleWidth(64)).whc_CenterXToView(0, redBImageView).whc_BottomSpaceToView(-20, self.qyParm_activityView);
    
    [self.view addSubview:self.qyParm_heartView];
    self.qyParm_heartView.frame = CGRectMake(25, 40, kScaleWidth(47), kScaleWidth(43));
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
    [QYCLA_MGJRouter openURL:qyParm_MCORoomCheckRoomGiftRouter];
}

- (void)xz_bossDeamand {
    
    BOOL qyParm_ishost = self.qyParm_baseModel.is_onHost;
    BOOL qyParm_bossInSeat = ![self.qyParm_baseModel.room_seat.lastObject.user_id isEqualToString:@"0"] && self.qyParm_baseModel.room_seat.lastObject.user_id.isNotBlank;



    QYCLA_XZBossDemandView *view = [[QYCLA_XZBossDemandView alloc] init];
    view.qyParm_roomModel = self.qyParm_baseModel;
    if ((!self.qyParm_baseModel.order_demand.orderId.isNotBlank || [self.qyParm_baseModel.order_demand.orderId isEqualToString:@"-1"]) && qyParm_ishost && qyParm_bossInSeat) {

    }else{
        view.qyParm_demandModel = self.qyParm_baseModel.order_demand;
    }
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
    LeeHeaderColor([UIColor clearColor])
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = view;
    })
    .LeeMaxWidth(view.width)
    .LeeClickBackgroundClose(YES)
    .LeeShow();

}

- (void)popoverPresentationControllerDidDismissPopover:(UIPopoverPresentationController *)popoverPresentationController{
    if (self.qyParm_isShowUserGuildView) {
        self.qyParm_isShowUserGuildView = false;
    }
}


- (void)qyFunc_showEggAnimation {

    CAKeyframeAnimation *qyParm_anim = [CAKeyframeAnimation animation];
    qyParm_anim.keyPath = @"transform";

    NSValue *value4 = [NSValue valueWithCATransform3D:CATransform3DMakeScale(1.0, 1.0, 1.0)];
    NSValue *value5 = [NSValue valueWithCATransform3D:CATransform3DMakeScale(0.95, 0.95, 1.0)];
    NSValue *value6 = [NSValue valueWithCATransform3D:CATransform3DMakeScale(1.0, 1.0, 1.0)];
    NSValue *value7 = [NSValue valueWithCATransform3D:CATransform3DMakeScale(1.05, 1.05, 1.0)];
    NSValue *value8 = [NSValue valueWithCATransform3D:CATransform3DMakeScale(1.0, 1.0, 1.0)];
    
    qyParm_anim.values = @[ value4, value5, value6, value7, value8];
    
    
    CAAnimationGroup *group = [CAAnimationGroup animation];
    group.animations = @[qyParm_anim,];
    group.repeatCount = MAXFLOAT;
    group.duration = 1.0;
    group.removedOnCompletion = NO;
    group.fillMode = kCAFillModeForwards;
    [self.qyParm_eggButton.layer addAnimation:group forKey:EGG_ANIMATION_KEY];
}


- (void)qyFunc_removeEggAnimation {
    [self.qyParm_eggButton.layer removeAnimationForKey:EGG_ANIMATION_KEY];
}

- (void)qyFunc_setData {
    
    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
    
    [self.qyParm_hostView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    
    if (self.qyParm_baseModel.is_onHost) {
        self.qyParm_hostView.qyParm_musicBtn.hidden = false;
    } else {
        self.qyParm_hostView.qyParm_musicBtn.hidden = true;
    }
    
    [self.qyParm_seatContainerView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        if (!self.qyParm_baseModel.skill_array) {
            [self getSkilldata];
        }
    }
    
//    if ([self.qyParm_baseModel.game_status.forest_game_switch_0 isEqualToString:@"1"]){
//        self.teamBtn.hidden = NO;
//    }else{
        self.teamBtn.hidden = YES;
//    }
    [[NSUserDefaults standardUserDefaults] setObject:self.qyParm_baseModel.game_status.forest_game_switch_0 forKey:@"forest_game_switch_0"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}



- (void)getSkilldata {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:qyParm_MCOTechnicianSkillAll pamameters:@{@"category":kHMD("order_demand")} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr1 = responseObject[@"d"][@"list"];

        weakSelf.qyParm_baseModel.skill_array = arr1;
        [weakSelf.qyParm_seatContainerView qyFunc_setViewDataWithModel:weakSelf.qyParm_baseModel];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)qyFunc_updateFounctionView {
    
    [self.qyParm_functionView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
    
}


- (void)qyFunc_didTouchToEnterHostSeatWithHostView {
    
    [self qyFunc_enterHostSeat];
    
}
- (void)qyFunc_didTouchToLeaveHostSeatWithHostView:(QYCLA_XZDispatchRoomHostView *)qyParm_hostView {
    [self qyFunc_leaveHostSeatNeedUpdate:YES];
}

- (void)qyFunc_didTouchToNormalSwitchToHostSeatWithHostView{
    
    kWeakObj(self);
    [self qyFunc_leaveNormalSeatNeedUpdate:YES qySucHandler:^(id  _Nonnull responseObject) {
        kStrongObj(self);
        [self qyFunc_enterHostSeat];
    }];
    
}

- (void)qyFunc_hostViewDidTouchToViewCardWithParameters:(nonnull NSMutableDictionary *)parameters {
    
    [self qyFunc_viewCardWithParameters:parameters];
    
}

- (NSInteger)backSeatIndex:(NSString *)numb {
    for (NSInteger i =0; i<self.qyParm_baseModel.room_seat.count; i++) {
        YZEVoiceRoomBaseRoomSeatModel *model = self.qyParm_baseModel.room_seat[i];
        if ([model.room_seat_number isEqualToString:numb]) {
            return i;
        }
    }
    return 0;
}

- (void)qyFunc_didTouchToInviteSeatWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView seat_number:(nonnull NSString *)seat_number {
    
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:seat_number]];


    NSMutableArray *tittArr = [NSMutableArray array];
    NSMutableArray *blockArr = [NSMutableArray array];

    MJWeakSelf
    if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
        NSString *openTitle;
        if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"Y"]) {

            openTitle = @"锁麦";
        } else {
            openTitle = @"解除锁麦";
        }
        [tittArr addObject:openTitle];
        [blockArr addObject:^void() {
            NSMutableDictionary *qyParm_parameter = [NSMutableDictionary dictionary];
            qyParm_parameter[@"seat_number"] = seat_number;
            qyParm_parameter[@"room_id"] = weakSelf.qyParm_baseModel.room_id;

            if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"Y"]) {

                [QYCLA_CommonRequestManager qyFunc_closeSeatWithParameter:qyParm_parameter qySucHandler:^(id  _Nonnull responseObject) {
                }];
            } else {
                [weakSelf qyFunc_openSeatWithParameter:qyParm_parameter];
            }
        }];
    }
    
    
    
    if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("free")] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]) {
        
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding] && self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
           
        }else{
            [tittArr addObject:@"抱用户上麦"];
            [blockArr addObject:^void() {
                NSMutableDictionary *qyParm_parameter = [NSMutableDictionary dictionary];
                qyParm_parameter[@"seat_number"] = seat_number;
                [QYCLA_MGJRouter openURL:qyParm_MCORoomInviteListRouter withUserInfo:[qyParm_parameter copy] completion:nil];
            }];
        }
     
    }
    
  
    if ([self.qyParm_baseModel.room_heart_stat_open_flg isEqualToString:@"Y"]) {
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding] && self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
           
        }else{
            [tittArr addObject:@"清空甜心值"];
            [blockArr addObject:^void() {
                [QYCLA_YZEGlobalTool qyFunc_clearSeatHoneyWithSeat_number:seat_number room_id:weakSelf.qyParm_baseModel.room_id];
            }];
        }
      
    }
    
    NSString *countdownString;
    if (qyParm_seatModel.room_seat_count_down_duration > 0) {
        countdownString = @"取消倒计时";
    } else {
        countdownString = @"开始倒计时";
    }
    [tittArr addObject:countdownString];
    [blockArr addObject:^void() {
        [QYCLA_YZEGlobalTool qyFunc_showCountDownOptionWithArray:weakSelf.qyParm_baseModel.count_down_list seat_number:qyParm_seatModel.room_seat_number room_id:weakSelf.qyParm_baseModel.room_id qyParm_room_seat_count_down_duration:qyParm_seatModel.room_seat_count_down_duration];
    }];
    [QYCLA_YZEGlobalTool qyFunc_showSheet:tittArr blockArray:blockArr];
}

- (void)qyFunc_openSeatWithParameter:(NSMutableDictionary *)qyParm_parameter  {
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认解除锁麦？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
        [QYCLA_CommonRequestManager qyFunc_openSeatWithParameter:qyParm_parameter qySucHandler:^(id  _Nonnull responseObject) {
        }];
    }];
}

- (void)qyFunc_didTouchToCheckQuqueWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView {
    [self qyFunc_viewWaitQueueIsOrder:NO];
}
- (void)qyFunc_seatViewDidTouchToViewCardWithParameters:(nonnull NSMutableDictionary *)parameters {
    
    [self qyFunc_viewCardWithParameters:parameters];
}

- (void)qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:(NSString *)seat_number {
    
    if ([self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {
        
        if([self.qyParm_baseModel.room_category isEqualToString:@"normal"] && (self.qyParm_baseModel.roleType == YZEUserRoleAdmin || self.qyParm_baseModel.roleType == YZEUserRoleOwner)){
            [self qyFunc_shangMaiWithNumber:seat_number];
        }else{
            if (self.qyParm_baseModel.is_applySeat == YES || self.qyParm_baseModel.is_applyBossSeat == YES) {
                [Toast showTipsViewWithString:@"您已申请上麦，等待主持同意"];
            } else {
                [self qyFunc_shangMaiWithNumber:seat_number];
            }
        }
    } else {
        [self qyFunc_enterSeatWithSeat_number:seat_number];
    }
}

- (void)qyFunc_shangMaiWithNumber:(NSString *)seat_number{
    if (seat_number.intValue == qyParm_ROOM_BOSSINDEX) {
        [self qyFunc_enterSeatWithSeat_number:seat_number];
        return;
    }
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        self.qyParm_orderSeatNum = seat_number;
        self.qyParm_orderPopView.viewType = XZOrderPopViewTypeTrial;
        [self.qyParm_orderPopView presentInView:nil];
        return;
    }
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否确定上麦？" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
        [weakSelf qyFunc_enterSeatWithSeat_number:seat_number];
    }];
}

- (void)qyFunc_didTouchToChooseBattleTeamWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_BattleChooseTeamView *teamView = [[QYCLA_BattleChooseTeamView alloc] initWithFrame:vc.view.bounds];
    teamView.delegate = self;
    [vc.view addSubview:teamView];
}




- (void)qyFunc_viewDidTouchToChooseTeamWithSeatNumber:(NSString *)seatNumber {
    
    [self qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:seatNumber];
    
}

- (void)qyFunc_didTouchToChooseGuardTypeWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    parameters[kHMD("guard_user_id")] = qyParm_hostModel.user_id;

    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_guardInfoWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        QYCLA_RadioChooseGuardTypeView *view = [[QYCLA_RadioChooseGuardTypeView alloc] initWithFrame:vc.view.bounds data:[responseObject valueForKey:@"d"]];





        view.delegate = weakSelf;
        [vc.view addSubview:view];
    }];
    
}


- (void)qyFunc_guardViewDidSelectSeatWithSeat_number:(NSString *)seat_number {
    
    [self qyFunc_seatViewDidTouchToEnterSeatWithSeat_number:seat_number];
    
}

- (void)qyFunc_guardViewDidBuyGuardWithGuardType:(YZEGuardType)qyParm_guardType {
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_RadioBuyGuardView *view = [[QYCLA_RadioBuyGuardView alloc] initWithFrame:vc.view.bounds];
    [vc.view addSubview:view];
    
    [view qyFunc_selectDeFaultGuardType:qyParm_guardType];
    
    [view qyFunc_setHostDataWithModel:qyParm_hostModel room_id:self.qyParm_baseModel.room_id];
}

- (void)qyParm_seatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView didTouchToChangeSeatWithSeat_number:(NSString *)seat_number {
    
    [self qyFunc_changeSeatWithSeat_number:seat_number];
}


- (void)qyFunc_didTouchToLeaveSeatWithSeatView:(QYCLA_VoiceRoomSeatContainerView *)qyParm_seatView {
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        if ([qyParm_seatView isKindOfClass:[QYCLA_XZDispatchRoomHostView class]]) {
            self.qyParm_orderPopView.viewType = XZOrderPopViewTypeBossCancel;
        } else {
            self.qyParm_orderPopView.viewType = XZOrderPopViewTypeTrialCancel;
        }
        [self.qyParm_orderPopView presentInView:nil];
        return;
    }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted]){
        
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo || self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree){
            [Toast showTipsViewWithString:@"心动表白阶段不能下麦哦"];
            return;
        }
    }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]){
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree){
            
            if (![self isSaler:qyParm_seatView.qyParm_baseModel]) { //除了拍卖者，其他人都不能下麦
                [Toast showTipsViewWithString:@"拍卖期间不能下麦哦"];
                return;
            }
          
        }
    }
    
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"您正在麦上，确定要下麦？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
     
        if ([weakSelf isSaler:qyParm_seatView.qyParm_baseModel] && weakSelf.qyParm_baseModel.room_step == YZEVoiceRoomStepThree){
            [weakSelf qyFunc_leaveSalerQySucHandler:^(id  _Nonnull responseObject) {
                
            }];
        }else{
            [weakSelf qyFunc_leaveNormalSeatNeedUpdate:YES qySucHandler:^(id  _Nonnull responseObject) {
                [[ZegoExpressEngine sharedEngine] stopPublishingStream];
            }];
        }
    }];

}

//拍卖房里面的 拍卖者
-(BOOL)isSaler:(QYCLA_VoiceRoomBaseModel *)model{
    
    if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding] ){
        return false;
    }
    YZEVoiceRoomBaseRoomSeatModel * seatModel =  [model.room_seat ls_objectAtIndex:7];
    if (!seatModel.user_id.isNotBlank || [seatModel.user_id isEqualToString:@"0"] ){
        return false;
    }
    if (![seatModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        return false;
    }
    return true;
}


- (void)qyFunc_functionView:(QYCLA_VoiceRoomFunctionView *)qyParm_functionView didTouchButtonWithType:(YZEVoiceRoomFunctionViewButtonType)type button:(nonnull UIButton *)button {
    
    kWeakSelf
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
            
            if (self.qyParm_baseModel.is_applyBossSeat) {
                [Toast showTipsViewWithString:@"您已申请了老板位，请退出再申请试音"];
                return;
            }
            YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = self.qyParm_baseModel.room_seat.firstObject;
            
            if ([qyParm_hostModel.user_id isEqualToString:@"0"] && [self.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {

                [Toast showTipsViewWithString:@"主持不在哦~"];
                return;
            }
            
            if (self.qyParm_baseModel.is_onHost || self.qyParm_baseModel.is_applySeat) {
                [self qyFunc_viewWaitQueueIsOrder:NO];
                return;
            }
            
            if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
                
                self.qyParm_orderPopView.viewType = XZOrderPopViewTypeTrial;
                [self.qyParm_orderPopView presentInView:nil];
                return;
            }
 
            
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"是否确定要上麦？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
                if ([weakSelf.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
                    [weakSelf qyFunc_didTouchToChooseBattleTeamWithSeatView:weakSelf.qyParm_seatContainerView];
                } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
                    [weakSelf qyFunc_didTouchToChooseGuardTypeWithSeatView:weakSelf.qyParm_seatContainerView];
                } else {
                    [weakSelf qyFunc_enterSeatWithSeat_number:@""];
                }
            }];
            break;
        }
        case YZEVoiceRoomFunctionViewOffMic:
        {
            
            [self qyFunc_didTouchToLeaveSeatWithSeatView:self.qyParm_seatContainerView];
            
            break;
        }
        case YZEVoiceRoomFunctionViewQueue:
        {
            
            [self qyFunc_viewWaitQueueIsOrder:NO];
            break;
        }
            
        case YZEVoiceRoomFunctionViewOrder:
            
            if (self.qyParm_baseModel.is_applySeat) {
                [Toast showTipsViewWithString:@"您已申请了试音，请退出再申请老板位"];
                return;
            }
            
            if (self.qyParm_baseModel.is_applyBossSeat || self.qyParm_baseModel.is_onHost) {
                [self qyFunc_viewWaitQueueIsOrder:YES];
                return;
            }
            
            [self.qyParm_hostView qyFunc_bossTapOrder:true];
            break;
            
        default:
            break;
    }
}

-(BOOL)isSeatFull{
    BOOL seat = true;
    NSArray *seatArray = [self.qyParm_baseModel.room_seat subarrayWithRange:NSMakeRange(1, 6)];
    for (YZEVoiceRoomBaseRoomSeatModel *model in seatArray) {
        if (!model.user_id.isNotBlank || [model.user_id isEqualToString:@"0"]) {
            seat = false;
            break;
        }
    }
    return seat;
}
- (void)changgeVoice {
    [self qyFunc_functionView:self.qyParm_functionView didTouchButtonWithType:YZEVoiceRoomFunctionViewCloseRemoteVoice button:self.qyParm_functionView.qyParm_remoteVoiceButton];
}

- (void)qyFunc_showEmoticon {
    
    [self.qyParm_faceView qyFunc_showView];
    
}

- (void)qyFunc_showEggView {
    [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewGameEntce")];
}

- (void)qyFunc_viewWaitQueueIsOrder:(BOOL)qyParm_isOrder {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_VoiceRoomWaitQueueView *queueView = [[QYCLA_VoiceRoomWaitQueueView alloc] initWithFrame:vc.view.bounds qyParm_baseModel:self.qyParm_baseModel withOrder:qyParm_isOrder];
    [vc.view addSubview:queueView];
    
}


- (void)qyFunc_viewCardWithParameters:(NSMutableDictionary *)parameters {
    
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
    
}


- (void)qyFunc_enterHostSeat {
    
    if (self.qyParm_baseModel.isClickingSeat == YES) {
        return;
    }
    self.qyParm_baseModel.isClickingSeat = NO;
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_enterHostSeatWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];


        NSString *qyParm_wait_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"wait_count"]];
        
        weakSelf.qyParm_wait_count = qyParm_wait_count;
        
        [weakSelf.qyParm_functionView qyFunc_updateQueueCount:qyParm_wait_count];
        
        [weakSelf.qyParm_seatContainerView qyFunc_updateQueueCount:qyParm_wait_count];
    } qyParm_endRefresh:^{
        weakSelf.qyParm_baseModel.isClickingSeat = NO;
    }];
    
    
    
}

- (void)qyFunc_leaveHostSeatNeedUpdate:(BOOL)needUpdate {
    
    [QYCLA_CommonRequestManager qyFunc_leaveSeatWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
        
        
    }];
}


- (void)qyFunc_enterSeatWithSeat_number:(NSString *)seat_number {
    
    if (self.qyParm_baseModel.isClickingSeat == YES) {
        return;
    }
    
    self.qyParm_baseModel.isClickingSeat = YES;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;

    if (seat_number.isNotBlank) {
        parameters[@"seat_number"] = seat_number;

    }
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_enterSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        
    } qyParm_endRefresh:^{
        weakSelf.qyParm_baseModel.isClickingSeat = NO;
    }];
}




- (void)qyFunc_leaveNormalSeatNeedUpdate:(BOOL)needUpdate qySucHandler:(void (^)(id  _Nonnull responseObject))qySucHandler {

    [QYCLA_CommonRequestManager qyFunc_leaveSeatWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    }];
}
- (void)qyFunc_leaveSalerQySucHandler:(void (^)(id  _Nonnull responseObject))qySucHandler {

    [QYCLA_CommonRequestManager qyFunc_leaveSeatSalerWithRoom_id:self.qyParm_baseModel.room_id qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
        
    }];
}

- (void)qyFunc_changeSeatWithSeat_number:(NSString *)seat_number {
    
    if (self.qyParm_baseModel.isClickingSeat == YES) {
        return;
    }
    self.qyParm_baseModel.isClickingSeat = YES;
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;
    parameters[kHMD("new_seat_number")] = seat_number;

    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/changeSeat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        weakSelf.qyParm_baseModel.isClickingSeat = NO;
    } showLoading:NO];
}



- (void)qyFunc_updateNotice:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    self.qyParm_baseModel.room_notice_word = [data valueForKey:kHMD("room_notice_word")];

    self.qyParm_baseModel.room_notice_title = [data valueForKey:kHMD("room_notice_title")];

    
    [self qyFunc_setData];
    
}

- (void)qyFunc_enterHostSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    [self qyFunc_enterSeatWithIsHost:YES data:data];
    
    NSString *room_total_radio_guard = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_total_radio_guard"]];
    
    self.qyParm_baseModel.room_total_radio_guard = room_total_radio_guard;
    
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
        
        self.qyParm_hostView.qyParm_guardBtn.hidden = NO;
    } else {
        self.qyParm_hostView.qyParm_guardBtn.hidden = YES;
    }
    //席位变化的时候 实时更新弹框里面的任务列表
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}

- (void)qyFunc_leaveHostSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    [self qyFunc_leaveSeatWithIsHost:YES data:data];
    
    //席位变化的时候 实时更新弹框里面的任务列表
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}

- (void)qyFunc_enterNormalSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *wait_user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"wait_user_id"]];
    
    NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
    
    if (![wait_user_id isEqualToString:@"0"]) {

        
        NSInteger bossCount = [self.qyParm_bossWait_count integerValue];
        NSInteger count = [self.qyParm_wait_count integerValue];
        if (seat_number.intValue == qyParm_ROOM_BOSSINDEX) {
            bossCount--;
        } else {
            count--;
        }
        
        if (count <= 0) {
            count = 0;
        }
        
        if (bossCount <= 0) {
            bossCount = 0;
        }
        
        self.qyParm_wait_count = [NSString stringWithFormat:kHMD("%ld"), count];
        self.qyParm_bossWait_count = [NSString stringWithFormat:kHMD("%ld"), bossCount];
        NSDictionary *qyParm_dict = @{kHMD("boss"):self.qyParm_bossWait_count,kHMD("ordinary") : self.qyParm_wait_count};


        if (self.qyParm_baseModel.is_applySeat && seat_number.intValue == qyParm_ROOM_BOSSINDEX) {
            qyParm_dict = @{kHMD("boss"):self.qyParm_bossWait_count};
        } else if (self.qyParm_baseModel.is_applyBossSeat && seat_number.intValue != qyParm_ROOM_BOSSINDEX) {
            qyParm_dict = @{kHMD("ordinary"):self.qyParm_wait_count};
        }
        
        [self.qyParm_functionView qyFunc_updateQueueBossCount:qyParm_dict];
        [self.qyParm_seatContainerView qyFunc_updateQueueCount:self.qyParm_wait_count];
        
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

    YZEVoiceRoomBaseRoomSeatModel *newSeatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:@(new_seat_number).stringValue]];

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
//    YZEVoiceRoomBaseRoomSeatModel *oldSeatModel = self.qyParm_baseModel.room_seat.firstObject;
    YZEVoiceRoomBaseRoomSeatModel *oldSeatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:@(old_seat_number).stringValue]];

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

- (void)qyFunc_enterSeatQueue:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    NSString *qyParm_wait_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"wait_count"]];
    
    NSString *wait_number = kstrForMat([data valueForKey:kHMD("wait_number")], @"");

    NSDictionary *new_wait_count = data[@"new_wait_count"];


    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        if (wait_number.intValue == qyParm_ROOM_BOSSINDEX) {
            self.qyParm_bossWait_count = kstrForMat(new_wait_count[kHMD("boss")], @"");
        } else {
            self.qyParm_wait_count =kstrForMat(new_wait_count[kHMD("ordinary")], @"");
        }
    }else{
        self.qyParm_wait_count = qyParm_wait_count;
    }
    
    if ([user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        if (wait_number.intValue == qyParm_ROOM_BOSSINDEX) {
            self.qyParm_baseModel.is_applyBossSeat = YES;
        } else {
            self.qyParm_baseModel.is_applySeat = YES;
        }
        
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {


            [self.qyParm_functionView qyFunc_updateQueueBossCount:new_wait_count];
        } else {
            [self.qyParm_functionView qyFunc_updateQueueCount:qyParm_wait_count];
        }
        
        [self.qyParm_seatContainerView qyFunc_updateQueueCount:qyParm_wait_count];
        
        self.qyParm_baseModel.order_room_seat_wait_count = new_wait_count;
        [self qyFunc_updateFounctionView];
        
        return;
    }
    
    
    if (self.qyParm_baseModel.is_applyBossSeat || self.qyParm_baseModel.is_applySeat || self.qyParm_baseModel.is_onHost == YES || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            [self.qyParm_functionView qyFunc_updateQueueBossCount:data[@"new_wait_count"]];


        } else {
            [self.qyParm_functionView qyFunc_updateQueueCount:qyParm_wait_count];
        }
        [self.qyParm_seatContainerView qyFunc_updateQueueCount:qyParm_wait_count];
    }
    
}

- (void)qyFunc_leaveSeatQueue:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    NSString *qyParm_wait_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"wait_count"]];
    
    NSString *wait_number = kstrForMat([data valueForKey:kHMD("wait_number")], @"");

    NSDictionary *new_wait_count = data[@"new_wait_count"];

    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        if (wait_number.intValue == qyParm_ROOM_BOSSINDEX) {
            self.qyParm_bossWait_count = kstrForMat(new_wait_count[kHMD("boss")], @"");
        } else {
            self.qyParm_wait_count =kstrForMat(new_wait_count[kHMD("ordinary")], @"");
        }
    }else{
        self.qyParm_wait_count = qyParm_wait_count;
    }
    
    
    if ([user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        self.qyParm_baseModel.is_applyBossSeat = NO;
        self.qyParm_baseModel.is_applySeat = NO;
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {


            [self.qyParm_functionView qyFunc_updateQueueBossCount:new_wait_count];
        } else {
            [self.qyParm_functionView qyFunc_updateQueueCount:qyParm_wait_count];
        }
        [self.qyParm_seatContainerView qyFunc_updateQueueCount:qyParm_wait_count];
        self.qyParm_baseModel.order_room_seat_wait_count = new_wait_count;
        
        [self qyFunc_updateFounctionView];
        return;
    }
    
    if (self.qyParm_baseModel.is_applyBossSeat || self.qyParm_baseModel.is_applySeat ||self.qyParm_baseModel.is_onHost == YES || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            [self.qyParm_functionView qyFunc_updateQueueBossCount:data[@"new_wait_count"]];


        } else {
            [self.qyParm_functionView qyFunc_updateQueueCount:qyParm_wait_count];
        }
        [self.qyParm_seatContainerView qyFunc_updateQueueCount:qyParm_wait_count];
    }
}

- (void)qyFunc_clearSeatQueue:(NSNotification *)noti  {
    NSDictionary *data = noti.object;
    
    NSString *category = [data valueForKey:@"category"];



    NSString *room_id = [data valueForKey:@"room_id"];



    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        if ([category isEqualToString:kHMD("all")]) {



            [self.qyParm_functionView qyFunc_updateQueueCount:@"0"];





            [self.qyParm_seatContainerView qyFunc_updateQueueCount:@"0"];





            self.qyParm_baseModel.is_applySeat = false;
        }
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            NSMutableDictionary *qyParm_dict = [NSMutableDictionary dictionaryWithDictionary:@{kHMD("boss") : self.qyParm_bossWait_count,

                                                                                                        @"ordinary" : self.qyParm_wait_count}];
            if ([category isEqualToString:kHMD("boss")]) {


                [qyParm_dict setObject:@"0" forKey:kHMD("boss")];





                self.qyParm_baseModel.is_applyBossSeat = false;
            }else {
                [qyParm_dict setObject:@"0" forKey:kHMD("ordinary")];





                self.qyParm_baseModel.is_applySeat = false;
            }
            [self.qyParm_functionView qyFunc_updateQueueBossCount:qyParm_dict];
            self.qyParm_baseModel.order_room_seat_wait_count = @{kHMD("boss") : @"0",





                                                          @"ordinary" : @"0"};
            
        }
        [self qyFunc_updateFounctionView];
    }
    
}

- (void)qyFunc_changeSeatMicStatus:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        
        NSString *room_seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
        
        NSString *qyParm_room_seat_voice_flg = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_seat_voice_flg"]];
        
        
        
        
        
        YZEVoiceRoomBaseRoomSeatModel *changeModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:room_seat_number]];

        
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
    
    [self updateWaitCount:data];
}

- (void)updateWaitCount:(NSDictionary *)data {
    NSString *seat_wait_flg = [data valueForKey:kHMD("seat_wait_flg")];

    if ([seat_wait_flg isEqualToString:@"Y"]) {


        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            NSString *seat_wait_category = [data valueForKey:kHMD("seat_wait_category")];

            if ([seat_wait_category isEqualToString:kHMD("boss")]) {

                int qyParm_waitC = self.qyParm_bossWait_count.intValue - 1;
                self.qyParm_bossWait_count = @(qyParm_waitC).stringValue;
            }else{
                int qyParm_waitC = self.qyParm_wait_count.intValue - 1;
                self.qyParm_wait_count = @(qyParm_waitC).stringValue;
            }
            NSDictionary *qyParm_dict = @{kHMD("boss"):self.qyParm_bossWait_count,kHMD("ordinary") : self.qyParm_wait_count};


            [self.qyParm_functionView qyFunc_updateQueueBossCount:qyParm_dict];
        } else {
            int qyParm_waitC = self.qyParm_wait_count.intValue - 1;
            self.qyParm_wait_count = @(qyParm_waitC).stringValue;
            [self.qyParm_functionView qyFunc_updateQueueCount:self.qyParm_wait_count];
        }
        [self.qyParm_seatContainerView qyFunc_updateQueueCount:self.qyParm_wait_count];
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
        
        YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:seat_number]];

        qyParm_seatModel.room_seat_open_flg = open_flg;
        
        [self refreshNumSeatModel:qyParm_seatModel];
    }
}


- (void)refreshNumSeatModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    
    if (self.qyParm_baseModel.isInGame) {
        [self.qyParm_seatContainerView qyFunc_updateSeatUserInfoWithSeatModel:qyParm_seatModel];
        return;
    }
    
    if ([qyParm_seatModel.room_seat_number isEqualToString:@"9"]) {
        [self.qyParm_hostView qyFunc_updateSeatBossUserInfoWithSeatModel:qyParm_seatModel];
    } else if([qyParm_seatModel.room_seat_number isEqualToString:@"0"]) {
        [self.qyParm_hostView qyFunc_updateSeatUserInfoWithSeatModel:qyParm_seatModel];
    }else{
        [self.qyParm_seatContainerView qyFunc_updateSeatUserInfoWithSeatModel:qyParm_seatModel];
    }

}

- (void)prohibitTalk:(NSNotification *)noti {
    
    
    
}

- (void)refreshGiftValue:(NSDictionary *)data{
    NSString *room_total_rich = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_total_rich"]];

    NSDictionary *battleDic = [data valueForKey:kHMD("room_team_battles_value")];

    if (battleDic) {
        YZEVoiceRoomBaseTeamBattleModel *model = [YZEVoiceRoomBaseTeamBattleModel qyFunc_modelWithJson:battleDic];
        [self.qyParm_seatContainerView qyFunc_updateBattleValue:model];
    }
    
    NSDictionary *hatDic = [data valueForKey:kHMD("room_friend_hat_info")];
    YZEVoiceRoomBaseDatingHatModel *hatModel;
    if (hatDic) {
        hatModel = [YZEVoiceRoomBaseDatingHatModel qyFunc_modelWithJson:hatDic];
    }
    
    NSArray *qyParm_seatArray = [data valueForKey:@"room_seat"];

    
    if (qyParm_seatArray.count > 0) {
//        NSArray *seat = self.qyParm_baseModel.room_seat;
        for (NSDictionary *dic in qyParm_seatArray) {
            YZEVoiceRoomBaseRoomSeatModel *newSeat = [YZEVoiceRoomBaseRoomSeatModel qyFunc_modelWithJson:dic];
            NSInteger seatNumber = [newSeat.room_seat_number integerValue];
            YZEVoiceRoomBaseRoomSeatModel *originSeat = self.qyParm_baseModel.room_seat[[self backSeatIndex:newSeat.room_seat_number]];
            
            if (hatModel) {
                originSeat.room_friend_hat_info = hatModel;
            }
            
            if([newSeat.room_seat_heart_value floatValue] == 0 || [newSeat.room_seat_heart_value floatValue] >= [originSeat.room_seat_heart_value floatValue]){
                originSeat.room_seat_heart_value = newSeat.room_seat_heart_value;
            }
            
            [self refreshNumSeatModel:originSeat];

        }
//        self.qyParm_baseModel.room_seat = [seat copy];
    }
    
    
    /// 刷新排行榜
    NSString *week_rank_top_avatar = [NSString stringWithFormat:@"%@", [data valueForKey:@"week_rank_top_avatar"]];
    [QYCLA_MGJRouter openURL:qyParm_MCOLiveRoomRefreshHeadRankRouter withUserInfo:@{kHMD("topHead"):week_rank_top_avatar,kHMD("total_rich"):room_total_rich} completion:nil];

}

//普通礼物 和原来老的宝箱
- (void)qyFunc_roomGiftMessage:(NSDictionary *)noti {
    
    NSDictionary *data = noti;
    NSString *qyParm_gift_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_id"]];
    NSString *qyParm_gift_logo = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_logo"]];
    NSString *qyParm_gift_name = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_name"]];
    NSString *gift_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_source"]];
    NSString *gift_mp4_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_mp4_source"]];
    NSString *gift_magical_source = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_magical_source"]];
    NSString *qyParm_gift_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"gift_number"]];
    NSInteger single_duration = [[data valueForKey:kHMD("single_duration")] integerValue];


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
                      
                        ///  打开特效
                        if (![self needCloseEffects]) {
                            if (model.detailModel.isNotBlank) {
                                QYCLA_BaseGiftDetailModel *qyParm_giftModel = [QYCLA_BaseGiftDetailModel yy_modelWithJSON:model.detailModel];
                                [weakSelf.animatedView qyFunc_showAnimatedWithModel:qyParm_giftModel];
                            }
                        }
                        
                        if (qyParm_giftCount > 0) {
                            NSMutableDictionary *senddic = [NSMutableDictionary dictionaryWithDictionary:model.data];
                            [senddic setValue:@(qyParm_giftCount).stringValue forKey:kHMD("gift_number")];
                            [[NSNotificationCenter defaultCenter] postNotificationName:YZERoomSendGiftNotification2 object:senddic];
                        }
                        
                        if (treasure_number.isNotBlank) {
                            [weakSelf.qyParm_giftSpreadView qyFunc_showSpreadAnimationWithData:model.data];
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
                    //  打开特效
                    if (![self needCloseEffects]) {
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

- (void)xz_showHotSettlemente:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    XZHeatRoomInfo *model = [XZHeatRoomInfo yy_modelWithDictionary:data];
    [self.qyParm_rankPopView setInfo:model];
    self.qyParm_rankPopView.alpha = 1;
    POPSpringAnimation *springAnimaiton = [POPSpringAnimation animationWithPropertyNamed:kPOPLayerPositionY];
    springAnimaiton.toValue = @(100);
    springAnimaiton.springBounciness = 10;
    springAnimaiton.springSpeed = 10;
    MJWeakSelf
    [springAnimaiton setAnimationDidReachToValueBlock:^(POPAnimation *qyParm_anim) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [UIView animateWithDuration:0.3 animations:^{
                weakSelf.qyParm_rankPopView.alpha = 0;
            }];
        });
    }];
    [self.qyParm_rankPopView.layer pop_addAnimation:springAnimaiton forKey:kHMD("springAnimation")];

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
    
    NSString *title = @"是否接受主持的上麦邀请";
    
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
    
    if ([room_id isEqualToString:self.qyParm_baseModel.room_id] && [user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        MJWeakSelf
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:title leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            [weakSelf qyFunc_enterSeatWithSeat_number:seat_number];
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
            
            if (self.qyParm_baseModel.isInGame) {
                [self.qyParm_seatContainerView qyFunc_showEmoticonWithSeatNumber:seat_number emoticon_id:emoticon_id emoticon_name:seat_emoticon_name emoticon_gift:seat_emoticon_gif];
                return;;
            }
            
            if ([seat_number isEqualToString:@"0"] || seat_number.intValue == qyParm_ROOM_BOSSINDEX) {
                [self.qyParm_hostView qyFunc_showEmoticonWithSeatNumber:seat_number emoticon_id:emoticon_id emoticon_name:seat_emoticon_name emoticon_gift:seat_emoticon_gif];
            } else {
                [self.qyParm_seatContainerView qyFunc_showEmoticonWithSeatNumber:seat_number emoticon_id:emoticon_id emoticon_name:seat_emoticon_name emoticon_gift:seat_emoticon_gif];
            }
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
            
            
            YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:@(seat_number).stringValue]];


            if ([qyParm_seatModel.user_id isEqualToString:qyParm_userModel.user_id]) {
                qyParm_seatModel.user_nickname = qyParm_userModel.user_nickname;
                qyParm_seatModel.user_avatar = qyParm_userModel.user_avatar;
                qyParm_seatModel.user_avatar_frame = qyParm_userModel.user_avatar_frame;
                qyParm_seatModel.user_sound_wave_source = qyParm_userModel.user_sound_wave_source;
                
                [self refreshNumSeatModel:qyParm_seatModel];

                
            }
        }
    }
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
    
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:@(seatNumber).stringValue]];


    if ([open_flg isEqualToString:@"Y"]) {

        qyParm_seatModel.room_seat_count_down_duration = count_down_second;
    } else {
        qyParm_seatModel.room_seat_count_down_duration = 0;
    }
    
    [self refreshNumSeatModel:qyParm_seatModel];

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

        for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
            qyParm_seatModel.room_seat_heart_value = @"0";
            [self refreshNumSeatModel:qyParm_seatModel];
        }
        return;
    }
    
    NSInteger seatNumber = [seat_number integerValue];
    
    YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = self.qyParm_baseModel.room_seat[[self backSeatIndex:@(seatNumber).stringValue]];

    qyParm_seatModel.room_friend_hat_info = self.qyParm_baseModel.room_friend_hat_info;
    qyParm_seatModel.room_seat_heart_value = @"0";

    [self refreshNumSeatModel:qyParm_seatModel];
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
    
}
///批量更改更换数据 只在拍卖房中使用
-(void)qyFunc_roomBidingBatchChangeRoomSeat:(NSNotification *)noti{
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }

    NSArray *seat_number_list = [NSArray yy_modelArrayWithClass:[YZEVoiceRoomBaseRoomSeatModel class] json:[data valueForKey:kHMD("room_seat")]];
    if (seat_number_list.count == 0 || seat_number_list.count <= 7) return;
    
    
   //只针对 麦上面6个麦位
    NSArray * oldSeatArray = [self.qyParm_baseModel.room_seat subarrayWithRange:NSMakeRange(1, 6)];
    NSArray * seatArray = [seat_number_list subarrayWithRange:NSMakeRange(1, 6)];
   
    NSString *selfUserId = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;

    BOOL old_onSeat = false;
    YZEVoiceRoomBaseRoomSeatModel * oldSelfModel;
    for (YZEVoiceRoomBaseRoomSeatModel * model in oldSeatArray) {
        if ([model.user_id isEqualToString:selfUserId]){
            old_onSeat = true;
            oldSelfModel = model;
            break;
        }
    }
    
    BOOL new_onSeat = false;
    YZEVoiceRoomBaseRoomSeatModel * newSelfModel;
    for (YZEVoiceRoomBaseRoomSeatModel * model in seatArray) {
        if ([model.user_id isEqualToString:selfUserId]){
            new_onSeat = true;
            newSelfModel = model;
            break;
        }
    }
    
    //下面是关于本人一些操作流程，上下麦位
    if (old_onSeat && !new_onSeat){
        //离开麦位，并且下麦
        NSMutableDictionary *dictionaray = [NSMutableDictionary dictionary];
        dictionaray[@"seat_number"] = oldSelfModel.room_seat_number;
        [self qyFunc_leaveSeatWithIsHost:NO data:dictionaray];
        
    }else if (!old_onSeat && new_onSeat){
        //上麦的操作
//        NSMutableDictionary *dictionaray = [NSMutableDictionary dictionary];
//        dictionaray[@"seat_number"] = newSelfModel.room_seat_number;
//        dictionaray[@"fuser"] = [NSDictionary yy_modelWithJSON:newSelfModel.yy_modelToJSONString];
//        [self qyFunc_enterSeatWithIsHost:NO data:dictionaray];
        
        YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel = newSelfModel;
        self.qyParm_baseModel.is_onSeat = NO;

        [[ZegoExpressEngine sharedEngine] stopPublishingStream];
        [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
        
        qyParm_seatModel.isShowingEmoticon = NO;
        self.qyParm_baseModel.is_onSeat = YES;
        if (self.qyParm_baseModel.is_applySeat == YES) {
            self.qyParm_baseModel.is_applySeat = NO;
        }

        self.qyParm_baseModel.is_micCloseByAdmin = [qyParm_seatModel.room_seat_voice_flg isEqualToString:@"N"];
        [[ZegoExpressEngine sharedEngine] muteSpeaker:false];
        [[ZegoExpressEngine sharedEngine] muteMicrophone:false];
        
//        self.qyParm_baseModel.isCloseRemoteVoice = true;
        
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
        [self qyFunc_updateFounctionView];
        [self qyFunc_setData];
        [QYCLA_MGJRouter openURL:qyParm_MCORoomUpdateGiftListRouter];
        [QYCLA_MGJRouter openURL:@"xz://updateOnSeat"];
    }
    
    
    NSMutableArray *newArray = [[NSMutableArray alloc] init];
    [newArray addObject:[self.qyParm_baseModel.room_seat ls_objectAtIndex:0]];
    [newArray addObjectsFromArray:seatArray];
    [newArray addObject:[self.qyParm_baseModel.room_seat ls_objectAtIndex:7]];
    [newArray addObject:[self.qyParm_baseModel.room_seat ls_objectAtIndex:8]];
    [newArray addObject:[self.qyParm_baseModel.room_seat ls_objectAtIndex:9]];

    
    //1组装数组
    //2判断自己是否在麦位。场上里面有，只需要更换位置，如果没有，需要加入声望，更新麦位
    self.qyParm_baseModel.room_seat = newArray;
    self.qyParm_baseModel.room_intimacys = [RoomPattedInfo yy_modelWithDictionary:[data valueForKey:@"room_intimacys"]];
    YZEBidingSetModel * setModel = [YZEBidingSetModel yy_modelWithDictionary:[data valueForKey:@"biding_set"]];
    if (setModel != nil){
        self.qyParm_baseModel.biding_set = setModel;
    }
    [self qyFunc_setData];
    
    //席位变化的时候 实时更新弹框里面的任务列表
     [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}
///批量更改更换数据 只在拍拍房中使用
-(void)qyFunc_roomPattedBatchChangeRoomSeat:(NSNotification *)noti{
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    //先添加第0 和最后一个9 主持和老板
    NSArray *seat_number_list = [data valueForKey:kHMD("room_seat")];
    if (seat_number_list.count == 0) return;;
    
    NSMutableArray *setNumArray = [NSMutableArray array];
    for (NSInteger i = 0; i < seat_number_list.count; i++) {
        NSDictionary *dic = seat_number_list[i];
        NSString *user_id = [NSString stringWithFormat:@"%@", [dic valueForKey:@"user_id"]];
        NSString *room_seat_number = [NSString stringWithFormat:@"%@", [dic valueForKey:@"room_seat_number"]];

        YZEVoiceRoomBaseRoomSeatModel *newSeatModel;
        for (NSInteger y = 0; y<self.qyParm_baseModel.room_seat.count; y++) {
            YZEVoiceRoomBaseRoomSeatModel *oldSeatModel = self.qyParm_baseModel.room_seat[y];
            if ([user_id isEqualToString:oldSeatModel.user_id]){
                newSeatModel = oldSeatModel;
                newSeatModel.room_seat_number = room_seat_number;
                break;
            }
        }
        [setNumArray addObject:newSeatModel];
    }
    
    NSMutableArray * seatArray = [[NSMutableArray alloc] init];
    [seatArray addObject:self.qyParm_baseModel.room_seat.firstObject];
    
    //判断是否有老板位
    YZEVoiceRoomBaseRoomSeatModel *bossModel = self.qyParm_baseModel.room_seat.lastObject;
    NSInteger count = self.qyParm_baseModel.room_seat.count;
    if ([bossModel.room_seat_number isEqualToString:@"9"]){ //有老板位
        count = count-1;
    }
    
    for (NSInteger i = 1; i < count; i++) {
        YZEVoiceRoomBaseRoomSeatModel *model = [[YZEVoiceRoomBaseRoomSeatModel alloc] init];
        model.room_seat_number = [NSString stringWithFormat:@"%ld",i];
        model.user_id = @"0";
        model.user_nickname = @"";
        model.user_avatar = @"";
        model.user_avatar_frame = @"";
        model.user_gender = @"";
        model.isMuteBySelf = NO;
        model.user_frame_source = @"";
        model.user_avatar_frame_svga = @"";
        model.isShowingEmoticon = NO;
        model.is_last_month_super_user = @"";
        
        for (YZEVoiceRoomBaseRoomSeatModel * currentModel in setNumArray) {
            if ([currentModel.room_seat_number isEqualToString:model.room_seat_number]) {
                model = currentModel;
                break;
            }
        }
        [seatArray addObject:model];
    }
    if ([bossModel.room_seat_number isEqualToString:@"9"]){ //有老板位
        [seatArray addObject:bossModel];
    }
    
    self.qyParm_baseModel.room_seat = seatArray;
    self.qyParm_baseModel.room_patted_info = [RoomPattedInfo yy_modelWithDictionary:[data valueForKey:@"room_patted_info"]];
    [self qyFunc_setData];
    
    //席位变化的时候 实时更新弹框里面的任务列表
     [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPersonSeatChangeNotification object:nil];
}

//patted_express_finish 倒计时结束约会成功
-(void)qyFunc_roomPattetStep:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    NSInteger room_step = [[data valueForKey:kHMD("room_step")] integerValue];
    self.qyParm_baseModel.room_step = room_step;
    [self qyFunc_setData];
    
}
//主持人选择关系的弹框
-(void)qyFunc_roomPattedHostSeleteRelation:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    if ([self isOnHostAndOnSeat:self.qyParm_baseModel]){
        return;
    }
    [QYCLA_MGJRouter openURL:@"qyFunc_RoomPattedHostSeleteRelationURl" withUserInfo:[data copy] completion:^(id result) {
        
    }];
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

//拍卖房设置关系中
-(void)qyFunc_roomBidingConfigSet:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    NSInteger room_step = [[data valueForKey:kHMD("room_step")] integerValue];
    self.qyParm_baseModel.room_step = room_step;
    [self qyFunc_setData];
    
}
//拍卖房绑定拍卖关系结果弹框
-(void)qyFunc_roomBingBingdingInfo:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    NSInteger room_step = [[data valueForKey:kHMD("room_step")] integerValue];
    self.qyParm_baseModel.room_step = room_step;
    
    //清空魅力值，亲密值
    self.qyParm_baseModel.room_intimacys.intimacy_info = @[];
  
    [self qyFunc_setData];
    [QYCLA_MGJRouter openURL:@"qyParm_RoomBidingBingdingInfoURl" withUserInfo:[data copy] completion:^(id result) {
        
    }];
}
//拍卖房 拍卖者退出麦位
-(void)qyFunc_roomBingApplyQuit:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    NSInteger room_step = [[data valueForKey:kHMD("room_step")] integerValue];
    self.qyParm_baseModel.room_step = room_step;
    
    if (self.qyParm_baseModel.is_onHost){ //是主持 收到拍卖者的下麦通知
        kWeakObj(self)
        [QYCLA_YZEGlobalTool qyFunc_showSalerTitle:@"申请下麦" content:@"当前拍卖者申请下麦，是否同意并结束当前拍卖？" leftTitle:@"拒绝" leftAction:^{
            //主持人拒绝
            [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/biding_room/hostRefuseQuit" pamameters:@{@"room_id":self.qyParm_baseModel.room_id} qySucHandler:^(id  _Nonnull responseObject) {
            } qyFiaHandler:^(NSError * _Nonnull error) {
            }];
        } rightRititle:@"确认" rightAction:^{
            kStrongObj(self)
            [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/biding_room/endBidingCountDown" pamameters:@{@"room_id":self.qyParm_baseModel.room_id} qySucHandler:^(id  _Nonnull responseObject) {
                [QYCLA_YZEGlobalTool qyFunc_clearSeatHoneyWithSeat_number:@"-1" room_id:self.qyParm_baseModel.room_id];
            } qyFiaHandler:^(NSError * _Nonnull error) {
                
            }];
            
//            YZEVoiceRoomBaseRoomSeatModel * seatModel =  [self.qyParm_baseModel.room_seat ls_objectAtIndex:7];
//            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
//            parameters[@"room_id"] = self.qyParm_baseModel.room_id;
//            parameters[@"user_id"] = seatModel.user_id;
//            [QYCLA_CommonRequestManager qyFunc_letLeaveSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
//            }];
        }];
    }
}

//拍卖房 主持人拒绝拍卖者退出
-(void)qyFunc_roomBingRefuseQuit:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    NSInteger room_step = [[data valueForKey:kHMD("room_step")] integerValue];
    self.qyParm_baseModel.room_step = room_step;
    
   if ([self isSaler:self.qyParm_baseModel]){
       [QYCLA_YZEGlobalTool qyFunc_showSalerContent:@"主持人拒绝您的请求" leftTitle:@"确定" leftAction:^{
           
       }];
    }
}


//绑定关系的弹框
-(void)qyFunc_roomPattedBingdingInfo:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    NSInteger room_step = [[data valueForKey:kHMD("room_step")] integerValue];
    self.qyParm_baseModel.room_step = room_step;
    [self qyFunc_setData];
    
    [QYCLA_MGJRouter openURL:@"qyParm_RoomPattedBingdingInfoURl" withUserInfo:[data copy] completion:^(id result) {
        
    }];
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
        
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
            
            YZEVoiceRoomBaseTeamBattleModel *battleModel = self.qyParm_baseModel.room_team_battles_value;
            battleModel.red_value = 0;
            battleModel.blue_value = 0;
            
            self.qyParm_baseModel.room_team_battles_value = battleModel;
            
        } else if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
            self.qyParm_baseModel.room_step_duration = self.qyParm_baseModel.team_battles_duration;
        }else if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
            self.qyParm_baseModel.room_step_duration = @(qyParm_PUNISH_TOTAL_TIME).stringValue;
        }
        
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend]) {
        
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
            
            YZEVoiceRoomBaseDatingHatModel *hatModel = self.qyParm_baseModel.room_friend_hat_info;
            hatModel.female_hat_seat_number = @"0";
            hatModel.female_hat_flg = @"0";
            hatModel.male_hat_seat_number = @"0";
            hatModel.male_hat_flg = @"0";
            self.qyParm_baseModel.room_friend_hat_info = hatModel;
            for (YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel in self.qyParm_baseModel.room_seat) {
                qyParm_seatModel.room_friend_hat_info = hatModel;
                
            }
            
        } else if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
            self.qyParm_baseModel.room_step_duration = @(qyParm_CHOOSE_COUPLE_TOTAL_TIME).stringValue;
        }
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] ) {
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
            NSString *duration = [NSString stringWithFormat:@"%@",data[@"duration"]];
            self.qyParm_baseModel.patted_count_down_duration = duration;
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshPatterTimeNotification object:nil];
        }
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding] ) {
        if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
            NSString *duration = [NSString stringWithFormat:@"%@",data[@"duration"]];
            self.qyParm_baseModel.biding_count_down_duration = duration;
            [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCORefreshSaleTimeNotification object:nil];
            
            YZEBidingSetModel * setModel = [YZEBidingSetModel yy_modelWithDictionary:[data valueForKey:@"biding_set"]];
            if (setModel != nil){
                self.qyParm_baseModel.biding_set = setModel;
            }
            self.qyParm_baseModel.room_intimacys.intimacy_info = @[];
        }
    }
    
    [self qyFunc_setData];
}


- (void)qyFunc_chooseCouple:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];
    
    if (![room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        return;
    }
    
    NSString *seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"seat_number"]];
    
    NSString *like_seat_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"like_seat_number"]];
    
    [self.qyParm_seatContainerView qyFunc_updateChooseCoupleInfoWithSeat_number:seat_number like_seat_number:like_seat_number];
    
}



- (void)qyFunc_announceDatingResult:(NSNotification *)noti {
    
    self.qyParm_baseModel.room_step = YZEVoiceRoomStepThree;
    
    [self qyFunc_setData];
    
    NSDictionary *data = noti.object;
    
    NSArray *qyParm_success_list = [data valueForKey:kHMD("success_list")];

    
    if (qyParm_success_list.count <= 0) {
        
        for (UIView *view in self.view.subviews) {
            
            if ([view isKindOfClass:[QYCLA_DatingFailureView class]]) {
                [view removeFromSuperview];
            }
        }
        
        QYCLA_DatingFailureView *failure = [[QYCLA_DatingFailureView alloc] initWithFrame:self.view.bounds];
        [self.view addSubview:failure];
    } else {
        [self.view bringSubviewToFront:self.qyParm_datingResultView];
        [self.qyParm_datingResultView qyFunc_setViewDataWithDic:data];
    }
    
    
    
}

- (void)qyFunc_announceBattleResult:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *qyParm_result_flg = [data valueForKey:kHMD("result_flg")];

    
    self.qyParm_baseModel.room_step = YZEVoiceRoomStepThree;
    
    self.qyParm_baseModel.room_step_duration = @(qyParm_PUNISH_TOTAL_TIME).stringValue;
    
    self.qyParm_baseModel.battle_result = qyParm_result_flg;
    
    [self qyFunc_setData];
    
    
    for (UIView *view in self.view.subviews) {
        
        if ([view isKindOfClass:[QYCLA_BattleResultView class]]) {
            [view removeFromSuperview];
        }
    }
    
    QYCLA_BattleResultView *view = [[QYCLA_BattleResultView alloc] initWithFrame:self.view.bounds qyParm_resultData:data];
    
    [self.view addSubview:view];
    
}

- (void)qyFunc_guardSuccess:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_total_radio_guard = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_total_radio_guard"]];
    
    self.qyParm_baseModel.room_total_radio_guard = room_total_radio_guard;
    
    
}

- (void)XZ_jwShowView:(NSNotification *)noti {
    NSDictionary *qyParm_dict = noti.object;
    [self.qyParm_jwCongratulationsView qyFunc_addjwWithModel:[XZPushNobiltyModel qyFunc_modelWithJson:qyParm_dict]];
}

- (void)orderDemandPush:(NSNotification *)noti {
    NSDictionary *qyParm_dict = noti.object;
    YZERoomOrderDemandModel *model = [YZERoomOrderDemandModel qyFunc_modelWithJson:qyParm_dict];
    if ([model.state isEqualToString:kHMD("cancel")] || [model.state isEqualToString:kHMD("over")]) {
        model.orderId = @"-1";

    }
    self.qyParm_baseModel.order_demand = model;
    [self.qyParm_seatContainerView qyFunc_setViewDataWithModel:self.qyParm_baseModel];
}


- (void)qyFunc_addRouter {
    
    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCORoomShowSetWelcomeRouter toHandler:^(NSDictionary *routerParameters) {
        
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_VoiceRoomSetWelcomeView *welcomeView = [[QYCLA_VoiceRoomSetWelcomeView alloc] initWithFrame:vc.view.bounds qyParm_baseModel:weakSelf.qyParm_baseModel];
        [vc.view addSubview:welcomeView];
        
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCONeedCloseEffectsRouter toHandler:^(NSDictionary *routerParameters) {
        
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        BOOL needCloseEffects = [[userInfo valueForKey:kHMD("need_close_effects")] boolValue];

        weakSelf.animatedView.hidden = needCloseEffects;
        weakSelf.qyParm_giftSpreadView.hidden = needCloseEffects;
        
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
    [self.qyParm_hostView qyFunc_deallocView];
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    [self.animatedView qyFunc_hideView];

}
- (void)stopRedTime {
    [self.qyParm_redTimer stop];
    self.qyParm_redTimer = nil;
}



- (QYCLA_ActivityView *)qyParm_activityView {
    
    if (!_qyParm_activityView) {
        _qyParm_activityView = [[QYCLA_ActivityView alloc] init];
        [self.view addSubview:_qyParm_activityView];
    }
    return _qyParm_activityView;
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
        _qyParm_enterView.userInteractionEnabled = false;
        [self.view addSubview:_qyParm_enterView];
        [self.view insertSubview:_qyParm_enterView aboveSubview:self.qyParm_categoryView];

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
        _qyParm_redBagView.frame = CGRectMake(enterViewX, enterViewY/2, enterViewW,enterViewH);
        [self.view addSubview:_qyParm_redBagView];
    }
    return _qyParm_redBagView;
}




- (QYCLA_AnimatedGiftView *)animatedView {
    if (!_animatedView) {
        _animatedView = [[QYCLA_AnimatedGiftView alloc] init];
        _animatedView.frame = CGRectMake(0, 0, kWidth, kHeight);
        _animatedView.userInteractionEnabled = false;
    }
    return _animatedView;
}


- (QYCLA_VoiceRoomGiftSpreadView *)qyParm_giftSpreadView {
    
    if (!_qyParm_giftSpreadView) {
        _qyParm_giftSpreadView = [[QYCLA_VoiceRoomGiftSpreadView alloc] init];
        _qyParm_giftSpreadView.qyParm_baseModel = self.qyParm_baseModel;
        _qyParm_giftSpreadView.qyParm_hostView = self.qyParm_hostView;
        _qyParm_giftSpreadView.qyParm_seatView = self.qyParm_seatContainerView;
        [self.view addSubview:_qyParm_giftSpreadView];
        _qyParm_giftSpreadView.userInteractionEnabled = FALSE;
    }
    return _qyParm_giftSpreadView;
}

- (QYCLA_XZDispatchRoomHostView *)qyParm_hostView{
    if (!_qyParm_hostView) {
        _qyParm_hostView = [[QYCLA_XZDispatchRoomHostView alloc] init];
        _qyParm_hostView.delegate = self;
    }
    return _qyParm_hostView;
}

- (QYCLA_VoiceRoomSeatContainerView *)qyParm_seatContainerView{
    if (!_qyParm_seatContainerView) {
        _qyParm_seatContainerView = [[QYCLA_VoiceRoomSeatContainerView alloc] init];
        _qyParm_seatContainerView.delegate = self;
    }
    return _qyParm_seatContainerView;
}




- (QYCLA_DatingResultView *)qyParm_datingResultView {
    
    if (!_qyParm_datingResultView) {
        _qyParm_datingResultView = [[QYCLA_DatingResultView alloc] init];
        _qyParm_datingResultView.qyParm_baseModel = self.qyParm_baseModel;
        _qyParm_datingResultView.qyParm_seatView = self.qyParm_seatContainerView;
        _qyParm_datingResultView.userInteractionEnabled = false;
        [self.view addSubview:_qyParm_datingResultView];
    }
    return _qyParm_datingResultView;
}

- (QYCLA_GifFaceView *)qyParm_faceView {
    
    if (!_qyParm_faceView) {
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        _qyParm_faceView = [[QYCLA_GifFaceView alloc] initWithFrame:vc.view.bounds];
        _qyParm_faceView.baseModel = self.qyParm_baseModel;
        [vc.view addSubview:_qyParm_faceView];
    }
    return _qyParm_faceView;
}


- (void)dealloc {
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    [self.animatedView qyFunc_hideView];
    
    kLog(@"QYCLA_VoiceRoomInteractController销毁了");
}





- (QYCLA_XZOrderPopView *)qyParm_orderPopView {
    if (!_qyParm_orderPopView) {
        _qyParm_orderPopView = [[QYCLA_XZOrderPopView alloc] init];
        MJWeakSelf;
        _qyParm_orderPopView.qyParm_callBackTrial = ^(XZOrderPopViewType viewType) {
            if (viewType == XZOrderPopViewTypeTrial) {
                YZEVoiceRoomBaseRoomSeatModel *qyParm_hostModel = weakSelf.qyParm_baseModel.room_seat.firstObject;
                if ([qyParm_hostModel.user_id isEqualToString:@"0"] && [weakSelf.qyParm_baseModel.room_live_model isEqualToString:kHMD("auth")]) {
                    [Toast showTipsViewWithString:@"主持不在哦~"];
                    return;
                }
                [weakSelf qyFunc_enterSeatWithSeat_number:weakSelf.qyParm_orderSeatNum.isNotBlank ? weakSelf.qyParm_orderSeatNum : @""];
                [weakSelf.qyParm_orderPopView qyFunc_dismissAnimated:YES completion:^{
                    
                }];
            } else if (viewType == XZOrderPopViewTypeBossCancel || viewType == XZOrderPopViewTypeTrialCancel) {
                
                [weakSelf qyFunc_leaveNormalSeatNeedUpdate:YES qySucHandler:^(id  _Nonnull responseObject) {
                    [[ZegoExpressEngine sharedEngine] stopPublishingStream];
                }];
                
                [weakSelf.qyParm_orderPopView qyFunc_dismissAnimated:YES completion:^{
                }];
            }
        };
    }
    return _qyParm_orderPopView;
}

- (UIModalPresentationStyle)adaptivePresentationStyleForPresentationController:(UIPresentationController *)controller {
    return UIModalPresentationNone;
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

-(XZRankPopView *)qyParm_rankPopView {
    if (!_qyParm_rankPopView) {
        _qyParm_rankPopView = [XZRankPopView xzshare];
        [self.view addSubview:_qyParm_rankPopView];
        [_qyParm_rankPopView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(CGSizeMake(242, 165));
            make.right.offset(-20);
        }];
        _qyParm_rankPopView.top = -165;
    }
    return _qyParm_rankPopView;
}

- (NSMutableArray *)qyParm_giftArr {
    if (!_qyParm_giftArr) {
        _qyParm_giftArr = @[].mutableCopy;
    }
    return _qyParm_giftArr;
}


- (NSString *)qyParm_wait_count{
    if (!_qyParm_wait_count) {
        _qyParm_wait_count = @"0";

    }
    return _qyParm_wait_count;
}
- (NSString *)qyParm_bossWait_count{
    if (!_qyParm_bossWait_count) {
        _qyParm_bossWait_count = @"0";

    }
    return _qyParm_bossWait_count;;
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

- (NSArray *)titles{
    if (!_titles) {
        _titles = @[@"全部",@"聊天",@"宝物"];
    }
    return _titles;
}

-(NSMutableArray *)messageVCs{
    if (!_messageVCs){
        _messageVCs = [[NSMutableArray alloc] init];
        QYCLA_VoiceRoomMessageController *messageVC = [[QYCLA_VoiceRoomMessageController alloc] init];
        
        QYCLA_VoiceRoomMessageController *messageVC1 = [[QYCLA_VoiceRoomMessageController alloc] init];
        messageVC1.type = @"chat";
        
        QYCLA_VoiceRoomMessageController *messageVC2 = [[QYCLA_VoiceRoomMessageController alloc] init];
        messageVC2.type = @"game";
        
        [_messageVCs addObject:messageVC];
        [_messageVCs addObject:messageVC1];
        [_messageVCs addObject:messageVC2];
    }
    return _messageVCs;
}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}

- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth,kScaleWidth(40))];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = [UIColor clearColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedFont = kGlobelSemiboldFont(13);
        _qyParm_categoryView.titleSelectedColor = kWhiteColor;
        _qyParm_categoryView.titleColor = [kWhiteColor colorWithAlphaComponent:0.8];;
        _qyParm_categoryView.titleFont = kGlobelMediumFont(13);
        
        _qyParm_categoryView.cellWidthIncrement = 6;
        _qyParm_categoryView.cellSpacing = kScaleWidth(28);
        _qyParm_categoryView.contentEdgeInsetLeft = 20;
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kWhiteColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(12);
        qyParm_lineView.indicatorHeight = kScaleWidth(2);
        qyParm_lineView.verticalMargin = 6;
        self.qyParm_categoryView.indicators = @[qyParm_lineView];
    }
    return _qyParm_categoryView;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    QYCLA_VoiceRoomMessageController *messageVc = [self.messageVCs ls_objectAtIndex:index];
    return messageVc;
}


#pragma mark - 布局

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat hostViewX = 0;
    CGFloat hostViewY = 0;
    CGFloat hostViewW = self.view.width - hostViewX * 2;
    CGFloat hostViewH = kScaleWidth(130 - 14);
    
    if (self.qyParm_baseModel.isInGame) {
        hostViewH = kScaleWidth(24);
    }
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted] || [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted]) {
        hostViewH = kScaleWidth(100);
    }
 
    self.qyParm_hostView.frame = CGRectMake(hostViewX, hostViewY, hostViewW, hostViewH);
    
    CGFloat seatContainerViewX = 0;
    CGFloat seatContainerViewY = self.qyParm_hostView.bottom;
    CGFloat seatContainerViewW = self.view.width - seatContainerViewX * 2;
    CGFloat seatContainerViewH = kScaleWidth(180);

    if (self.qyParm_baseModel.isInGame) {
         seatContainerViewH = kScaleWidth(60);
    }else{
        seatContainerViewH = kScaleWidth(180);
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagFriend]) {
            seatContainerViewH = kScaleWidth(257 - 25);
            seatContainerViewY += kScaleWidth(7);
        }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
            seatContainerViewH = kScaleWidth(270 - 25);
        }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            seatContainerViewH = kScaleWidth(190);
            if ([self.qyParm_baseModel.room_heart_stat_open_flg isEqualToString:@"Y"]) {
                seatContainerViewH = kScaleWidth(200);
            }
        }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
            seatContainerViewH = kScaleWidth(106);
        }else if([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagCircle]){
            seatContainerViewH = kScaleWidth(110);
        }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagPatted]){
            seatContainerViewH = kScaleWidth(234);
        }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]){
            seatContainerViewH = kScaleWidth(234);
        }
    }
    self.qyParm_seatContainerView.frame = CGRectMake(seatContainerViewX,  seatContainerViewY, seatContainerViewW, seatContainerViewH);

    CGFloat functionViewH = kScaleWidth(35);
    CGFloat functionViewX = 0;
    CGFloat functionViewY = self.view.height - functionViewH - kScaleWidth(14) - kSafeAreaBottomHeight;
    CGFloat functionViewW = self.view.width;
    self.qyParm_functionView.frame = CGRectMake(functionViewX, functionViewY, functionViewW, functionViewH);
    
    CGFloat messageVcX = 0;
    CGFloat messageVcW = self.view.width;
    
    CGFloat messageVcY = self.qyParm_seatContainerView.bottom + kScaleWidth(10);
    if (self.qyParm_pkHeight.isNotBlank && ![self.qyParm_pkHeight isEqualToString:@"0"]) {
        NSInteger heightpk = self.qyParm_pkHeight.integerValue;
        messageVcY += heightpk;
    }
    if (self.qyParm_noticeHeight.isNotBlank && ![self.qyParm_noticeHeight isEqualToString:@"0"]) {
        NSInteger heightpk = self.qyParm_noticeHeight.integerValue;
        messageVcY += heightpk + 5;
    }
    CGFloat messageVcH = functionViewY  - messageVcY;
    
    if (self.qyParm_baseModel.isInGame) {
        messageVcH = kScaleWidth(124);
        messageVcY = self.qyParm_functionView.mj_y - messageVcH;
    }
    
    CGFloat cateViewH =  kScaleWidth(40);
    self.qyParm_categoryView.frame = CGRectMake(messageVcX, messageVcY, messageVcW, cateViewH);
    self.qyParm_listContainerView.frame = CGRectMake(messageVcX, messageVcY + cateViewH , messageVcW, messageVcH - cateViewH);
    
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

@end

