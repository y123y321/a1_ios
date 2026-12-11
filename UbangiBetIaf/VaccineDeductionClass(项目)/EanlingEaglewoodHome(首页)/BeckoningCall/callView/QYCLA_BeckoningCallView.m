//
//  QYCLA_BeckoningCallView.m
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BeckoningCallView.h"
#import <ZegoExpressEngine/ZegoExpressEngine.h>
#import "AppDelegate.h"

#import "QYCLA_BeckTipsView.h"
#import "QYCLA_BeckoningCallMidView.h"

#import "QYCLA_SVGPas.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_BeckoningVM.h"
#import "QYCLA_CommonProblemController.h"
#import "QYCLA_MyCoinController.h"
#import "QYCLA_ConfirmPayPopView.h"

#import "LEEAlert.h"

@interface QYCLA_BeckoningCallView()<ZegoEventHandler,BeckoningCallMidViewDelegate>

@property(nonatomic, strong) UIButton *reportBtn;

@property(nonatomic, strong) QYCLA_BeckoningCallMidView *midView;

@property (strong, nonatomic) YYTimer *callTimer;
@property(nonatomic, assign) NSInteger heartbeatDur;

@property(nonatomic, assign) XDLMState xdlmState;


@property(nonatomic, assign) BOOL isShowRemind;

@property(nonatomic, assign) BOOL isShowChange;
@property(nonatomic, assign) NSInteger changeDur;


@property (copy, nonatomic) NSString *publishStreamID;
@property (copy, nonatomic) NSString *playStreamID;
@property(nonatomic, copy) NSString *roomID;


@property (nonatomic, strong) ZegoAudioEffectPlayer *qyParm_audioEffectPlayer;

@end



@implementation QYCLA_BeckoningCallView


- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupView];
        self.reportBtn.hidden = true;
        [self addSubview:self.reportBtn];
        self.reportBtn.whc_Size(kScaleWidth(44), kScaleWidth(28)).whc_RightSpace(kMargin16).whc_TopSpace(kStatusBarHeight +kScaleWidth(18));
        
        
        [self addAllObserver];
        

    }
    return self;
}

- (void)addAllObserver {
    kAdd_Observer(@"kmatch_technician_voice_calls", self, newMatchCallsNotif:, nil);
    kAdd_Observer(@"ktechnician_accept_voice_calls", self, acceptCallsNotif:, nil);
    kAdd_Observer(@"khang_up_technician_voice_calls", self, hangupNotif:, nil);
    kAdd_Observer(@"kchange_technician_voice_calls", self, changeNotif:, nil);
    kAdd_Observer(@"krenewal_technician_order", self, renewalNotif:, nil);
}

- (void)heartbeatRequest {
    MJWeakSelf
    [QYCLA_BeckoningVM qyFunc_xdlmHeartbeatWithOrderid:self.order_id qySucHandler:^(id  _Nonnull responseObject) {
        if (weakSelf.xdlmState == XDLMStateCallin) {
            NSString *status = responseObject[@"order_status"];
            if (status.isNotBlank) {
                if (![status isEqualToString:@"2"]) {
                    [weakSelf hangupNotif:nil];
                }
            }
        }
    }];
}

///  陪陪接受订单
- (void)acceptCallsNotif:(NSNotification *)infoCenter {
    [QYCLA_YZEGlobalTool qyFunc_closeLee];
    NSDictionary *d = infoCenter.userInfo;
    QYCLA_UserModel *usermodel = [QYCLA_UserModel yy_modelWithDictionary:d];
    [self sucMatch:usermodel];
}

- (void)hangupNotif:(NSNotification *)infoCenter {
    if (self.xdlmState == XDLMStateCallin) {
        if (self.isBoss) {
            self.changeDur = 0;
            self.reportBtn.hidden = false;
            [self.reportBtn setTitle:@"投诉" forState:UIControlStateNormal];
        }
        [self endTime];
        self.xdlmState = self.midView.xdlmState = XDLMStateCallinEndAct;
        [self outRoom];
    }
    
    if (infoCenter) {
        NSDictionary *d = infoCenter.userInfo;
        NSString *star = [d objectForKey:@"hang_up_status"];
        if ([star isEqualToString:@"normal"]) {
        }else if ([star isEqualToString:@"system"]){
            self.reportBtn.hidden = true;
        }else if ([star isEqualToString:@"exception"]){
        }
    }
}



- (void)changeNotif:(NSNotification *)infoCenter {
//    NSDictionary *d = infoCenter.userInfo;
    if (!self.isBoss) {
        [self endTime];
        self.xdlmState = self.midView.xdlmState = XDLMStateCallinEndChange;
        
        [self outRoom];
    }
}

- (void)renewalNotif:(NSNotification *)infoCenter {
//    NSDictionary *d = infoCenter.userInfo;
    if (!self.isBoss) {
        [QYCLA_YZEGlobalTool qyFunc_closeLee];

        self.heartbeatDur += self.configModel.call_countdown;

        NSInteger min = self.configModel.call_countdown / 60;
        NSString *str = kstrForMat(@(min).stringValue, @" 分钟");
        QYCLA_BeckTipsView *tip = [[QYCLA_BeckTipsView alloc] initBottom];
        [tip kSetTitle:@"心动加持" withContent:[NSString stringWithFormat:@"你的声音太好听了，老板又给你续单了。\n通话时长增加 %@，继续聊天吧～",str] content2:str withBotString:@"" imageName:@"xddxh_wzdl_tp" click:^{
        }];
        [QYCLA_BeckTipsView showSheet:tip];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [LEEAlert closeWithIdentifier:@"beckTips" completionBlock:nil];
        });

        [self playTipsMusic];
    }
}

- (void)playTipsMusic {
//    AudioServicesPlaySystemSound(1007);
//    ZegoAudioEffectPlayConfig *config = [[ZegoAudioEffectPlayConfig alloc] init];
    
    [self.qyParm_audioEffectPlayer start:0 path:[[NSBundle mainBundle] pathForResource:@"call_tips" ofType:@"mp3"] config:nil];

//    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);
    
    UIImpactFeedbackGenerator *feedBackGenertor = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
    [feedBackGenertor impactOccurred];
}

- (void)newMatchCallsNotif:(NSNotification *)infoCenter {
    NSDictionary *d = infoCenter.userInfo;
    /// 陪陪新接单 新页面
    if (!self.isBoss) {
        if (self.xdlmState != XDLMStateCallinEnd) {
            return;;
        }
        QYCLA_XdlmCardOrderModel *model = [QYCLA_XdlmCardOrderModel yy_modelWithDictionary:d];
        if (![model.user_id isEqualToString:self.midView.userModel.user_id]) {
            return;
        }
        [self hideView];
        [QYCLA_BeckoningVM qyFunc_xdlmAcceptOrderWithOrder:model qySucHandler:^(id  _Nonnull responseObject) {
        }otherCodeHandler:^(id  _Nonnull responseObject) {
        }];
    }
}

/// 投诉
- (void)clickReportBtn:(UIButton *)sender {
    if (self.changeDur > 0) {
        ///  换人
        MJWeakSelf
        [QYCLA_BeckTipsView showViewByTitle:@"温馨提示" content:@"网络一线牵，珍惜这段缘!\n真的要狠心换一位小耳朵吗？" leftTitle:@"狠心换掉" leftAction:^{
            [QYCLA_BeckoningVM qyFunc_xdlmChangeTechWithOrderid:weakSelf.order_id qySucHandler:^(id  _Nonnull responseObject) {
            
                [weakSelf.midView resetView];
                weakSelf.changeDur = 0;
                
                sender.hidden = true;
                [sender setTitle:@"投诉" forState:UIControlStateNormal];

                [weakSelf changeJXDD];
                            
            }];
        } rightRititle:@"继续聊聊" rightAction:^{
        }];
    }else{
        [self hideView];
        /// push  投诉
        QYCLA_CommonProblemController *vc = [[QYCLA_CommonProblemController alloc] init];
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
    }
    
}

- (void)changeJXDD {
    [self endTime];
    [self.midView showBottomView1];
    self.xdlmState = XDLMStateJXDD;
    self.heartbeatDur = self.configModel.match_countdown2;
    [self startTime];
}


#pragma mark - 三个按钮点击

- (void)touchBkCustomBtn:(NSInteger)tag{
    if (self.isBoss) {
        if (tag == 1) {
//            if (self.xdlmState == XDLMStateWait2 || self.xdlmState == XDLMStateCallinEnd) {
            [self hideView];
//            }
//            if (self.xdlmState == XDLMStateCallin) {
//                [self hangUpCall];
//            }else{
//                [self cancelOrder];
//            }
//            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//                [self hideView];
//            });

        }else if (tag == 2){
            MJWeakSelf
            if (self.xdlmState == XDLMStateWait2) {
                [QYCLA_BeckoningVM qyFunc_xdlmContinueMatchWithOrderid:self.order_id qySucHandler:^(id  _Nonnull responseObject) {
                    
                    [weakSelf changeJXDD];
                    
                }];
            }else if(self.xdlmState == XDLMStateCallinEnd){
                ///重新拨打  判断价格
                [self touchMatchPay:^(BOOL isChange) {
                    [QYCLA_BeckoningVM qyFunc_xdlmAgainOrderWithOrderid:self.order_id isChange:isChange qySucHandler:^(id  _Nonnull responseObject) {
                        
                        NSString *ordierid = [responseObject objectForKey:@"user_release_order_id"];
                        if (ordierid.isNotBlank && ![ordierid isEqualToString:weakSelf.order_id]) {
                            weakSelf.order_id = ordierid;
                            [weakSelf outRoom];
                        }
                        
                        [weakSelf.midView resetView];
                        weakSelf.changeDur = 0;

                        [weakSelf changeJXDD];
                    }];
                    self.reportBtn.hidden = true;
                } rechSuc:^{
                }];
            }else{
                [self pushPrivate];
            }
        }else if (tag == 3){
            if (self.xdlmState == XDLMStateJXDD) {
                [self hideView];
            }
        }
    }else{
        if (tag == 1) {
            [self hideView];
        }else if (tag == 2){
            [self pushPrivate];
        }else if (tag == 3){
            if (self.xdlmState == XDLMStateCallinEnd) {
                MJWeakSelf
                [QYCLA_BeckTipsView showViewByTitle:@"温馨提示" content:@"老板正在考虑要不要续单哦，\n真的要离开吗？" leftTitle:@"狠心离开" leftAction:^{
                    [weakSelf hideView];
                } rightRititle:@"我点错了" rightAction:^{
                }];
            }else{
                [self hideView];
            }
        }
    }
}

- (void)pushPrivate {
    [self hideView];
    [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:self.midView.userModel.user_id];
}


/// 开始订单
- (void)setOrder_id:(NSString *)order_id{
    _order_id = order_id;
    
    self.heartbeatDur = self.configModel.match_countdown1;
    [self startTime];
}

- (void)startTime {
    [self updateCallDuration];
    self.callTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(updateCallDuration) repeats:true];
}



/// 匹配成功
- (void)sucMatch:(QYCLA_UserModel *)userModel {
    self.midView.userInteractionEnabled = false;
    [self endTime];
    self.midView.userModel = userModel;
    MJWeakSelf
    self.midView.sucAnimComp = ^{
        weakSelf.midView.userInteractionEnabled = true;
        
        weakSelf.xdlmState = XDLMStateCallin;
        weakSelf.heartbeatDur = weakSelf.configModel.call_countdown;
        [weakSelf startTime];

        if (!weakSelf.isShowChange) {
            weakSelf.isShowChange = true;
            weakSelf.changeDur = 90;
        }
    };
    
    [self initZego:userModel];

}


- (void)guaduan {
    MJWeakSelf
    [QYCLA_BeckTipsView showViewByTitle:@"温馨提示" content:self.isBoss?@"服务还没结束哦，真的要离开吗？":@"服务还没结束确定要离开吗，\n主动离开将会受到平台惩罚。" leftTitle:@"狠心离开" leftAction:^{
        if (weakSelf.xdlmState == XDLMStateCallin) {
            [weakSelf hangUpCall];
        }else{
            [weakSelf cancelOrder];
        }
    } rightRititle:@"我点错了" rightAction:^{
    }];

}

/// 挂掉请求
- (void)hangUpCall {
    MJWeakSelf
    [QYCLA_BeckoningVM qyFunc_xdlmHangUpWithOrderid:self.order_id qySucHandler:^(id  _Nonnull responseObject) {
        [weakSelf hideView];
    }];
}



- (void)showRemindAddTime {
    if (self.isShowRemind) {
        return;;
    }
    [self playTipsMusic];

    self.isShowRemind = true;
    
    NSInteger min = self.configModel.end_remind_countdown / 60;
    NSString *str = kstrForMat(@(min).stringValue, @" 分钟");
    
    ///续费  判断价格

    QYCLA_BeckTipsView *tip = [[QYCLA_BeckTipsView alloc] initBottom];
    MJWeakSelf
    [tip kSetTitle:@"通话即将结束" withContent:[NSString stringWithFormat:@"心动时间还剩下最后 %@，觉得TA还不错的话可以继续下单增加通话时长哦～",str] content2:str withBotString:[self returnNPrice] imageName:@"xddxh_jxth_tp" click:^{
        
        ///  续费提示
        [weakSelf touchMatchPay:^(BOOL isChange) {
            [QYCLA_BeckoningVM qyFunc_xdlmRenewalWithOrderid:weakSelf.order_id isChange:isChange qySucHandler:^(id  _Nonnull responseObject) {
                weakSelf.heartbeatDur += weakSelf.configModel.call_countdown;
                weakSelf.isShowRemind = false;
                
                [Toast showTipsViewWithString:[NSString stringWithFormat:@"通话时长增加%@分钟~",@(self.configModel.call_countdown / 60).stringValue]];
            }];
        } rechSuc:^{
            [QYCLA_YZEGlobalTool qyFunc_closeLee];
            weakSelf.isShowRemind = false;
            [weakSelf showRemindAddTime];
        }];
    }];
    [QYCLA_BeckTipsView showSheet:tip clickClose:false];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((self.configModel.end_remind_countdown - 15) * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [LEEAlert closeWithIdentifier:@"beckTips" completionBlock:nil];
//            [QYCLA_YZEGlobalTool qyFunc_closeLee];
    });
}


- (void)touchMatchPay:(void (^)(BOOL isChange))backBlock rechSuc:(void (^)(void))rechSucBlock {
    QYCLA_XdlmCardPirceModel *model = self.configModel.price[self.isXdlm?0:1];
    
    NSString *pric = model.price;

    BOOL isChnage = [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.intValue < pric.intValue;
    MJWeakSelf
    if (isChnage) {
        if (([QYCLA_UserDefaults qyFunc_getUserModel].user_coin.doubleValue/100) +  [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.doubleValue < pric.doubleValue) {
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:kstrForMat(kCoinNameTechnician, @"余额不足，是否前往充值") leftTitle:@"取消" rightRititle:@"充值" rightAction:^{
                QYCLA_MyCoinController *myCoin = [[QYCLA_MyCoinController alloc] init];
                [myCoin setBackBlock:rechSucBlock];
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:myCoin animated:true];
            }];
        }else{
            QYCLA_ConfirmPayPopView *view = [[QYCLA_ConfirmPayPopView alloc] initChangeCoin:true];
            view.coinName = pric;
            view.sumBitAciton = ^{
                backBlock(true);
            };
            [view presentInView:nil];
        }
    }else{
        backBlock(false);
    }
}



/// 倒计时结束
- (void)endHeartTime {
    [self endTime];
    
    if (self.xdlmState == XDLMStateWait) {

        self.xdlmState = self.midView.xdlmState = XDLMStateWait2;
        self.heartbeatDur = self.configModel.auto_end_countdown1;
        [self startTime];
        
    }else if (self.xdlmState == XDLMStateWait2 || self.xdlmState == XDLMStateCallinEnd){
        [self touchBkCustomBtn:1];
    }else if (self.xdlmState == XDLMStateJXDD){
        
        self.midView.xdlmState = XDLMStateJXDD;

    }else if (self.xdlmState == XDLMStateCallin){
        
        self.xdlmState = self.midView.xdlmState = XDLMStateCallinEnd;
        self.heartbeatDur = self.configModel.auto_end_countdown1;
        [self startTime];

        if (self.isBoss) {
            self.reportBtn.hidden = false;
        }
        
        [self stopPublish];
    }
}

    
/// 倒计时中
- (void)updateCallDuration {

    
    switch (self.xdlmState) {
        case XDLMStateWait:
            [self.midView ksetTopTime1:self.heartbeatDur];
            break;
        case XDLMStateWait2:
        case XDLMStateCallinEnd:
            [self.midView ksetLeftTime:self.heartbeatDur];
            break;
        case XDLMStateJXDD:
            [self.midView ksetTopTime1:self.heartbeatDur];
            break;
        case XDLMStateCallin:{
            [self.midView ksetCallinTime:self.heartbeatDur];
            
            if (self.isBoss) {
                if (self.heartbeatDur < self.configModel.end_remind_countdown) {
                    [self showRemindAddTime];
                }
                if (self.changeDur > 0) {
                    self.changeDur --;
                    self.reportBtn.hidden = false;
                    [self.reportBtn setTitle:[NSString stringWithFormat:@"换一位\n%@s",@(self.changeDur).stringValue] forState:UIControlStateNormal];
                    if (self.changeDur <= 1) {
                        self.reportBtn.hidden = true;
                        [self.reportBtn setTitle:@"投诉" forState:UIControlStateNormal];
                    }
                }
            }
        }
            break;
        default:
            break;
    }

    self.heartbeatDur --;
    
    if (self.heartbeatDur < 0) {
        [self endHeartTime];
    }
    
    if (self.xdlmState == XDLMStateCallin) {
        if (self.heartbeatDur > 9) {
            if (self.heartbeatDur % 5 ==0) {
                [self heartbeatRequest];
            }
        }
    }
}






- (NSString *)returnNPrice {
    QYCLA_XdlmCardPirceModel *model = self.configModel.price[self.isXdlm?0:1];
    return [NSString stringWithFormat:@"（%@%@）",model.price,kCoinNameTechnician];
}


- (void)endTime {
    [QYCLA_YZEGlobalTool qyFunc_closeLee];
    [self.callTimer invalidate];
    self.callTimer = nil;
}

- (void)setConfigModel:(QYCLA_XdlmCardConfigModel *)configModel{
    _configModel = configModel;
    self.midView.configModel = configModel;
}

- (void)setIsXdlm:(BOOL)isXdlm{
    _isXdlm = isXdlm;
    self.midView.isXdlm = isXdlm;
}

- (void)setIsBoss:(BOOL)isBoss{
    _isBoss = isBoss;
    self.midView.isBoss = isBoss;

}


- (void)setupView {
    UIImageView *bg = [UIImageView qyFunc_markImageByName:@"xddxh_call_bg"];
    bg.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:bg];
    [bg whc_AutoSize:0 top:0 right:0 bottom:0];

    SVGAPlayer *bgSvg = [SVGAPlayer new];
    bgSvg.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:bgSvg];
    [bgSvg whc_AutoSize:0 top:0 right:0 bottom:0];
    [KKPSVG playByName2:@"lmbg" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        bgSvg.videoItem = videoItem;
        [bgSvg startAnimation];
    }];

    
    QYCLA_BeckoningCallMidView *midView = [QYCLA_BeckoningCallMidView new];
    midView.delegate = self;
    [self addSubview:midView];
    [midView whc_AutoSize:0 top:0 right:0 bottom:0];
    self.midView = midView;
    
}


- (void)clickMuteSpeaker:(UIButton *)sender {
    [[ZegoExpressEngine sharedEngine] muteMicrophone:sender.selected];
    if (sender.selected) {
        [[ZegoExpressEngine sharedEngine] stopPublishingStream];
    } else {
        ZegoPublisherConfig *confg = [ZegoPublisherConfig new];
        confg.roomID = self.roomID;
        [[ZegoExpressEngine sharedEngine] startPublishingStream:self.publishStreamID config:confg channel:(ZegoPublishChannelMain)];
    }
}

- (void)clickBuiltInSpeaker:(UIButton *)sender {
    [[ZegoExpressEngine sharedEngine] setAudioRouteToSpeaker:sender.selected];
}



- (void)touchVoiceBtn:(UIButton *)sender {
    if (sender.tag == 1) {
        [self guaduan];
    }else{
        if (self.xdlmState == XDLMStateCallin) {
            sender.selected = !sender.selected;
            if (sender.tag == 0) {
                [self clickMuteSpeaker:sender];
            } else {
                [self clickBuiltInSpeaker:sender];
            }
        }
    }
}


- (void)dealloc {
//    [[ZegoExpressEngine sharedEngine] destroyAudioEffectPlayer:self.qyParm_audioEffectPlayer];
    kLog(@"通话页面吊销");
    [self endTime];
    kRemove_Observer(self);
}




- (void)onRoomStateUpdate:(ZegoRoomState)state errorCode:(int)errorCode extendedData:(NSDictionary *)extendedData roomID:(NSString *)roomID {
    if (state == ZegoRoomStateConnected && errorCode == 0) {
        kLog(@"🚩 🚪 Login room success");
        [self startPublish];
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

- (void)hideView {
    [self outRoom];
    [QYCLA_YZEGlobalTool qyFunc_closeLee];
    [UIView animateWithDuration:0.2 animations:^{
        self.mj_y = kHeight;
    }completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)initZego:(QYCLA_UserModel *)userModel {
    
    MJWeakSelf
    
    self.roomID = [NSString stringWithFormat:@"%@_%@",self.configModel.group_prefix,self.order_id];

    QYCLA_UserModel *myuserModel = [QYCLA_UserDefaults qyFunc_getUserModel];


    self.publishStreamID = [NSString stringWithFormat:@"%@_%@",self.roomID,myuserModel.user_id];
    NSString *playID = [NSString stringWithFormat:@"%@_%@",self.roomID,userModel.user_id];


    if (!self.playStreamID.isNotBlank) {
        self.playStreamID = playID;
    }else{
        self.playStreamID = playID;
        [self startPublish];
    }
    
    ZegoUser *user = [ZegoUser userWithUserID:myuserModel.user_id];
    [[ZegoExpressEngine sharedEngine] loginRoom:self.roomID user:user];
    [[ZegoExpressEngine sharedEngine] startSoundLevelMonitor:2000];
    [[ZegoExpressEngine sharedEngine] setAudioRouteToSpeaker:false];
    
    [[ZegoExpressEngine sharedEngine] setEventHandler:nil];
    [[ZegoExpressEngine sharedEngine] setEventHandler:self];

    
//    self.qyParm_audioEffectPlayer = [[ZegoExpressEngine sharedEngine] createAudioEffectPlayer];
}


- (void)stopPublish {
    [[ZegoExpressEngine sharedEngine] stopPublishingStream];
    [[ZegoExpressEngine sharedEngine] stopPlayingStream:self.playStreamID];
}

- (void)outRoom {
    [[ZegoExpressEngine sharedEngine] logoutRoom:self.roomID];
    [[ZegoExpressEngine sharedEngine] setEventHandler:nil];
    
    [[ZegoExpressEngine sharedEngine] destroyAudioEffectPlayer:self.qyParm_audioEffectPlayer];
}

- (void)startPublish {
    ZegoPublisherConfig *confg = [ZegoPublisherConfig new];
    confg.roomID = self.roomID;
    [[ZegoExpressEngine sharedEngine] startPublishingStream:self.publishStreamID config:confg channel:(ZegoPublishChannelMain)];
    
    ZegoPlayerConfig *confg1 = [ZegoPlayerConfig new];
    confg1.roomID = self.roomID;
    [[ZegoExpressEngine sharedEngine] startPlayingStream:self.playStreamID config:confg1];
    
    
    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);

    kLog(@"自己的流ID:%@ --- 拉流ID:%@ --- 房间ID:%@",self.publishStreamID,self.playStreamID,self.roomID);

}



- (UIButton *)reportBtn{
    if (!_reportBtn) {
        UIButton *toprightBtn = [UIButton newBtnByPram:kRGBColor(0xffffff, 0.8) font:kGlobelMediumFont(10) title:@"投诉"];
        toprightBtn.titleLabel.numberOfLines = 2;
        toprightBtn.titleLabel.textAlignment = NSTextAlignmentCenter;
        [toprightBtn addTarget:self action:@selector(clickReportBtn:) forControlEvents:UIControlEventTouchUpInside];
        
        kCornerViewBorderRadius(toprightBtn, 4, 0.5, kColor(0x7161C7));
        toprightBtn.backgroundColor = kColor(0x322D74);
        
        _reportBtn = toprightBtn;
    }
    return _reportBtn;
}






/// 取消订单
- (void)cancelOrder {
    MJWeakSelf
    [QYCLA_BeckoningVM qyFunc_xdlmCancelOrderWithOrderid:self.order_id qySucHandler:^(id  _Nonnull responseObject) {
        [weakSelf hideView];
    }];
}

- (ZegoAudioEffectPlayer *)qyParm_audioEffectPlayer{
    if (!_qyParm_audioEffectPlayer) {
        _qyParm_audioEffectPlayer = [[ZegoExpressEngine sharedEngine] createAudioEffectPlayer];
    }
    return _qyParm_audioEffectPlayer;
}

@end
