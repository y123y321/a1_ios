
#import "QYCLA_PKSmallBaseView.h"
#import "QYCLA_PKProgressView.h"
#import "QYCLA_SVGPas.h"
#import "LEEAlert.h"
#import "QYCLA_PKResultPopView.h"
#import <ZegoExpressEngine/ZegoExpressEngine.h>
#import "QYCLA_VoiceRoomTool.h"
#import "WHC_AutoLayout.h"
#import <POP.h>
#import "QYCLA_PKRewardView.h"

@interface QYCLA_PKSmallBaseView (){
    CGPoint qyParm_startLocation;
}

@property (strong, nonatomic) UIImageView *qyParm_bgImgView;

@property (strong, nonatomic) UIImageView *qyParm_titleImgView;

@property (strong, nonatomic) QYCLA_PKProgressView *progressView;


@property (strong, nonatomic) UILabel *qyParm_timeLab;



@property (strong, nonatomic) YYTimer *qyParm_countTimer;

@property (assign, nonatomic) NSInteger qyParm_timeCount;

@property (assign, nonatomic) NSInteger room_pk_step;

@property (nonatomic, strong) SVGAPlayer *player;

@property (nonatomic, assign) BOOL qyParm_isPunishment;


@property(nonatomic, assign) CGFloat qyParm_topHeight;

@property (strong, nonatomic) UILabel *qyParm_leftNameLab;
@property (strong, nonatomic) UILabel *qyParm_rightNameLab;
@property(nonatomic, assign) BOOL qyParm_isUpan;

@property (strong, nonatomic) UIView *centerTimeBg;

@property(nonatomic, copy) NSString *timeStr1;
@property(nonatomic, copy) NSString *timeStr2;


@property(nonatomic, strong) UIView *qyParm_leftValueView;
@property(nonatomic, strong) UIView *qyParm_rightValueView;

@property(nonatomic, assign) BOOL qyParm_inLive;

@property(nonatomic, strong) NSArray *qyParm_leftArr;
@property(nonatomic, strong) NSArray *qyParm_rightArr;

@end

@implementation QYCLA_PKSmallBaseView

- (instancetype)initLive{
    if (self == [super init]) {
        float qyParm_popW = kScaleWidth(375);
        float qyParm_popH = kScaleWidth(157);
        
        self.frame = CGRectMake((kWidth - qyParm_popW)/2, kHeight * 0.6, qyParm_popW, qyParm_popH);
        
        [self initUI2];
        
        [self addMonitor];
        self.hidden = true;
    }
    return self;
}

- (void)initUI2 {
    self.qyParm_inLive = true;

    UIImageView *qyParm_bgImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("live_pk_bg"))];

    [self addSubview:qyParm_bgImgView];
    self.qyParm_bgImgView = qyParm_bgImgView;
    
    [qyParm_bgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.centerX.bottom.equalTo(self);
        make.width.mas_equalTo(kScaleWidth(367));
    }];
    
    UIImageView *topBg = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("room_pk_centerBtn_bg"))];
    
    [self addSubview:topBg];
    topBg.whc_TopSpaceEqualView(qyParm_bgImgView).whc_CenterX(0).whc_Size(kScaleWidth(94), kScaleWidth(20));
    
        
    _qyParm_timeLab = [[UILabel alloc] init];
    _qyParm_timeLab.textAlignment = NSTextAlignmentCenter;
    _qyParm_timeLab.text = @"进行中";
    _qyParm_timeLab.textColor = [UIColor whiteColor];
    _qyParm_timeLab.font = kGlobelRegularFont(10);
//    [_qyParm_timeLab setBackgroundColor:kRGBColor(0x000000, 0.3)];
    _qyParm_timeLab.numberOfLines = 0;
    [self addSubview:_qyParm_timeLab];
    self.qyParm_timeLab.whc_CenterX(0).whc_TopSpace(kScaleWidth(2)).whc_Height(kScaleWidth(16));

     

    UIImageView *centerImg = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("live_pk_center_icon"))];
    
    [self addSubview:centerImg];
    centerImg.whc_TopSpaceEqualViewOffset(qyParm_bgImgView, kScaleWidth(16.5)).whc_CenterX(0).whc_Size(kScaleWidth(154), kScaleWidth(81));
    
    _progressView = [[QYCLA_PKProgressView alloc] init];
    _progressView.islive = true;
    [self addSubview:_progressView];
    _progressView.whc_CenterX(0).whc_Size(kScaleWidth(332), kScaleWidth(15));


    MJWeakSelf;
    for (int i = 0; i < 2; i++) {
        QYCLA_PKRoomBaseView *qyParm_baseView = [[QYCLA_PKRoomBaseView alloc] init2:self.qyParm_inLive];
        qyParm_baseView.qyParm_roomType = i;
        qyParm_baseView.qyParm_roomstaus = XZPKRoomStausWait;
        [self addSubview:qyParm_baseView];
        qyParm_baseView.whc_TopSpace(kScaleWidth(25)).whc_Size(kScaleWidth(64), kScaleWidth(64));

        
        UILabel *qyParm_leftLab = [[UILabel alloc] init];
        qyParm_leftLab.textAlignment = NSTextAlignmentCenter;
        qyParm_leftLab.textColor = kRGBColor(0xffffff,0.9);
        qyParm_leftLab.font = kGlobelRegularFont(12);
        [self addSubview:qyParm_leftLab];
        
        qyParm_leftLab.whc_Width(kScaleWidth(130)).whc_TopSpaceToView(6, qyParm_baseView).whc_CenterXToView(0, qyParm_baseView);

        if (i==0) {
            self.leftView = qyParm_baseView;
            qyParm_baseView.whc_LeftSpace(kScaleWidth(46));
            self.qyParm_leftNameLab = qyParm_leftLab;
        } else {
            qyParm_baseView.whc_RightSpace(kScaleWidth(46));
            self.qyParm_rightNameLab = qyParm_leftLab;
            self.rightView = qyParm_baseView;
            
            [self.rightView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
                
                if (!self.qyParm_baseModel.is_onHost) {
                    
                    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:self.qyParm_resultModel.pk_room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {


                    }];
                    return;
                }
                [weakSelf sqBringNewWorkIsAgree:!weakSelf.rightView.qyParm_micClosedImageView.hidden step:100];
            }]];
        }
    }
    
    _progressView.whc_TopSpaceToView(kScaleWidth(14), self.qyParm_leftNameLab);
    


}

- (instancetype)init {
    if (self == [super init]) {
        
        float qyParm_popW = kScaleWidth(367);
        float qyParm_popH = kScaleWidth(133);
        
        self.frame = CGRectMake((kWidth - qyParm_popW)/2, kHeight * 0.6, qyParm_popW, qyParm_popH);
        
        [self initUI];
        
        [self addMonitor];
        self.hidden = true;
    }
    return self;
}





- (void)addMonitor {
    kAdd_Observer(kHMD("PK-TypeAction"), self, ProgressChange:, nil);

    kAdd_Observer(kHMD("room_pk_value_change"), self, valueChange:, nil);

    kAdd_Observer(kHMD("room_pk_apply_skip"), self, jumpOver:, nil);

    kAdd_Observer(kHMD("room_pk_cut_short"), self, pkBringAction:, nil);

    kAdd_Observer(kHMD("send_pk_reward_notify"), self, pkRewardNotify:, nil);

    kAdd_Observer(kHMD("send_pk_live_status"), self, pkLiveStatus:, nil);


    
    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/endPK") toHandler:^(NSDictionary *routerParameters) {


        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"是否申请提前结束pk？" content:@"需对方经过同意" leftTitle:@"取消" rightRititle:@"申请" rightAction:^{
            [weakSelf sqBringNewWorkIsAgree:true step:-1];
        }];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/updateOnSeat") toHandler:^(NSDictionary *routerParameters) {


        
        if (weakSelf.qyParm_isPunishment && weakSelf.qyParm_baseModel.is_onHost) {
        } else if (!weakSelf.qyParm_baseModel.is_onHost && weakSelf.qyParm_isPunishment) {
        }
    }];
}

- (void)initDataSouce {
    
    if ([self.qyParm_baseModel.in_room_pk_flg isEqualToString:@"N"]) return;



    
    NSMutableDictionary *qyParm_dict = @{}.mutableCopy;
    qyParm_dict[@"room_id"] = self.qyParm_baseModel.room_id;


    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/pk/info") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        weakSelf.qyParm_resultModel = [QYCLA_PKBaseModel yy_modelWithDictionary:responseObject[@"d"]];


        weakSelf.qyParm_resultModel.isMidway = true;
        [weakSelf ProgressAlter:responseObject[@"d"]];



        if ([weakSelf.qyParm_resultModel.pk_voice_flg isEqualToString:@"Y"]) {
            [[ZegoExpressEngine sharedEngine] loginRoom:weakSelf.qyParm_resultModel.pk_room_id user:[ZegoUser userWithUserID:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]];

            weakSelf.rightView.qyParm_micClosedImageView.hidden = true;
        } else {
            weakSelf.rightView.qyParm_micClosedImageView.hidden = false;
            [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_pk_voice_change") object:nil userInfo:@{kHMD("pk_voice_flg"):@"N",kHMD("pk_room_id"):weakSelf.qyParm_resultModel.pk_room_id}];
        }
        
        if (weakSelf.qyParm_inLive) {
            weakSelf.rightView.qyParm_offlineImgView.hidden = [weakSelf.qyParm_resultModel.pk_live_status isEqualToString:@"Y"];
        }
        
//        [QYCLA_MGJRouter openURL:qyParm_WQWPKViewChangeHeight withUserInfo:[parameters copy] completion:^(id result) {
//        }];

        
        [weakSelf.rightView.qyParm_iconImgView qyFunc_setImageWithUrl:weakSelf.qyParm_resultModel.pk_room_cover];
        [weakSelf.qyParm_rightNameLab setText:weakSelf.qyParm_resultModel.pk_room_name];
        
        [weakSelf.progressView updatePKRoomType:XZPKRoomTypeLeft value:weakSelf.qyParm_resultModel.my_value.floatValue];
        [weakSelf.progressView updatePKRoomType:XZPKRoomTypeRight value:weakSelf.qyParm_resultModel.pk_value.floatValue];
        
        [weakSelf updateUserValue:XZPKRoomTypeLeft :weakSelf.qyParm_resultModel.room_three_avatar];
        [weakSelf updateUserValue:XZPKRoomTypeRight :weakSelf.qyParm_resultModel.pk_room_three_avatar];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)ProgressChange:(NSNotification *)infoCenter {
    [self ProgressAlter:infoCenter.userInfo];
    
    NSInteger room_pk_step = [infoCenter.userInfo[kHMD("room_pk_step")] intValue];

    if (room_pk_step == 0) {
        
        /// 处理麦位
        [[ZegoExpressEngine sharedEngine] loginRoom:infoCenter.userInfo[kHMD("pk_room_id")] user:[ZegoUser userWithUserID:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]];


    }
}

- (void)ProgressAlter:(NSDictionary *)jsonModel {
    [self setHidden:false];
    
    QYCLA_PKBaseModel *qyParm_baseModel = [QYCLA_PKBaseModel yy_modelWithDictionary:jsonModel];
    self.qyParm_pk_id = qyParm_baseModel.room_pk_id;
    
    NSInteger room_pk_step = qyParm_baseModel.room_pk_step;
    self.room_pk_step = room_pk_step;
    
    NSString *pk_room_name = qyParm_baseModel.pk_room_name;
    NSString *pk_room_cover = qyParm_baseModel.pk_room_cover;
    
    NSString *success_room_id = qyParm_baseModel.success_room_id;
    
    _qyParm_timeCount = qyParm_baseModel.pk_duration;
    
    [self qyParm_countTimer];
    
    self.player.hidden = true;
    self.progressView.hidden = false;
    self.qyParm_isPunishment = false;
    self.qyParm_titleImgView.hidden = false;
    
    self.qyParm_baseModel.in_room_pk_flg = @"Y";



    
    MJWeakSelf;
    if (room_pk_step == 0) {
        
        [self.rightView.qyParm_iconImgView qyFunc_setImageWithUrl:pk_room_cover];
        [self.qyParm_rightNameLab setText:pk_room_name];

        _qyParm_resultModel = qyParm_baseModel;
    } else if (room_pk_step == 1) {
        
        if (self.qyParm_resultModel.isMidway) {
            weakSelf.leftView.qyParm_roomstaus = XZPKRoomStausPKIn;
            weakSelf.rightView.qyParm_roomstaus = XZPKRoomStausPKIn;
            self.player.hidden= true;
        } else {
            self.leftView.qyParm_roomstaus = XZPKRoomStausPKIn;
            self.rightView.qyParm_roomstaus = XZPKRoomStausPKIn;
            self.player.hidden= true;
        }
    
    } else if (room_pk_step == 2) { 
        
        self.qyParm_isPunishment = true;
        
        if (self.qyParm_inLive) {
            if (success_room_id.intValue == 0) {
                [self showLeftStatus:XZPKRoomStausDraw andRightStatus:XZPKRoomStausDraw];
                return;
            }
            UIImageView *headimg = [UIImageView qyFunc_markImageByName:@"live_pk_win_head"];
            [self addSubview:headimg];
            headimg.whc_SizeWH(kScaleWidth(29)).whc_TopSpaceEqualViewOffset(self.leftView, -kScaleWidth(8));
            if ([success_room_id isEqualToString:self.qyParm_baseModel.room_id]) {
                [self showLeftStatus:XZPKRoomStausWin andRightStatus:XZPKRoomStausLose];
                [self.progressView changeLoseByRoomType:XZPKRoomTypeRight];
                
                headimg.whc_LeftSpaceEqualViewOffset(self.leftView, -kScaleWidth(8));
            } else {
                [self showLeftStatus:XZPKRoomStausLose andRightStatus:XZPKRoomStausWin];
                [self.progressView changeLoseByRoomType:XZPKRoomTypeLeft];
            
                headimg.whc_LeftSpaceEqualViewOffset(self.rightView, -kScaleWidth(8));
            }
            
        }else{
            if (success_room_id.intValue == 0) {
                self.leftView.qyParm_roomstaus = XZPKRoomStausDraw;
                self.rightView.qyParm_roomstaus = XZPKRoomStausDraw;
                return;
            }
            
            if ([success_room_id isEqualToString:self.qyParm_baseModel.room_id]) {
                self.leftView.qyParm_roomstaus = XZPKRoomStausWin;
                self.rightView.qyParm_roomstaus = XZPKRoomStausLose;
                
                [self.progressView changeLoseByRoomType:XZPKRoomTypeRight];
            } else {
                self.leftView.qyParm_roomstaus = XZPKRoomStausLose;
                self.rightView.qyParm_roomstaus = XZPKRoomStausWin;
                
                [self.progressView changeLoseByRoomType:XZPKRoomTypeLeft];
            }
        }
        
        
    } else {
        self.timeStr1 = @"即将开始";
        if (!self.qyParm_inLive && self.qyParm_isUpan) {
            [self upClick:[self viewWithTag:9999999]];
        }
        [self setHidden:true];
        self.leftView.qyParm_roomstaus = XZPKRoomStausWait;
        self.rightView.qyParm_roomstaus = XZPKRoomStausWait;
        [self.progressView updatePKRoomType:XZPKRoomTypeLeft value:0];
        [self.progressView updatePKRoomType:XZPKRoomTypeRight value:0];
        [self.qyParm_countTimer timeInterval];
        [self.qyParm_countTimer fire];
        
        self.qyParm_countTimer = nil;
        
        qyParm_baseModel.pk_room_cover = _qyParm_resultModel.pk_room_cover;
        qyParm_baseModel.pk_room_name = _qyParm_resultModel.pk_room_name;
        _qyParm_resultModel = qyParm_baseModel;

        if (self.qyParm_inLive) {
            if ([self viewWithTag:9999]) {
                UIImageView *img111 = [self viewWithTag:9999];
                UIImageView *img1112 = [self viewWithTag:8888];
                [img111 setImage:[UIImage new]];
                [img1112 setImage:[UIImage new]];
                [img111 setMj_x:-200];
                [img1112 setMj_x:200 + kScaleWidth(367)];
            }
            self.rightView.qyParm_offlineImgView.hidden = true;
//            [self showSucc];
            [self pushAlert];
        }else{
            
            for (int idx = 0; idx < 3; idx++) {
                [self.qyParm_rightValueView viewWithTag:idx+1000].hidden = true;
                [self.qyParm_leftValueView viewWithTag:idx+1000].hidden = true;
                UIImageView *img = [self.qyParm_rightValueView viewWithTag:idx + 100];
                [img setImage:[UIImage imageNamed:@"room_pk_rank_value_seat_blue"]];
                UILabel *lab = [self.qyParm_rightValueView viewWithTag:idx + 10000];
                [lab setText:@""];




                UIImageView *img2 = [self.qyParm_leftValueView viewWithTag:idx + 100];
                [img2 setImage:[UIImage imageNamed:@"room_pk_rank_value_seat_red"]];
                UILabel *lab2 = [self.qyParm_leftValueView viewWithTag:idx + 10000];
                [lab2 setText:@""];



            }
            self.qyParm_leftArr = @[];
            self.qyParm_rightArr = @[];
            [self pushAlert];
        }
        
        self.qyParm_baseModel.in_room_pk_flg = @"N";



        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("room_pk_voice_change") object:nil userInfo:@{kHMD("pk_voice_flg"):@"N",kHMD("pk_room_id"):self.qyParm_resultModel.pk_room_id}];



        
        self.rightView.qyParm_micClosedImageView.hidden = true;
    }
}



- (void)showLeftStatus:(XZPKRoomStaus)left andRightStatus:(XZPKRoomStaus)right {
    CGSize size = CGSizeMake(kScaleWidth(59), kScaleWidth(37));
    if (![self viewWithTag:9999]) {
        UIImageView *img1 = [UIImageView new];
        UIImageView *img2 = [UIImageView new];
        img1.origin = CGPointMake(-200, kScaleWidth(56.5));
        img2.origin = CGPointMake(200 + kScaleWidth(375), kScaleWidth(56.5));
        img1.size = size;
        img2.size = size;
        [self addSubview:img1];
        [self addSubview:img2];
        img1.tag = 9999;
        img2.tag = 8888;
    }
    UIImageView *img111 = [self viewWithTag:9999];
    [img111 setImage:kIMAGEMake([self returnByStaus:left])];

    UIImageView *img1112 = [self viewWithTag:8888];
    [img1112 setImage:kIMAGEMake([self returnByStaus:right])];

    
    POPSpringAnimation *springAnimaiton = [POPSpringAnimation animationWithPropertyNamed:kPOPLayerPositionX];
    springAnimaiton.springBounciness = 20;
    springAnimaiton.springSpeed = 10;
    springAnimaiton.toValue = @(kScaleWidth(48.5) + size.width/2);
    [img111.layer pop_addAnimation:springAnimaiton forKey:kHMD("left2")];


    POPSpringAnimation *springAnimaiton2 = [POPSpringAnimation animationWithPropertyNamed:kPOPLayerPositionX];
    springAnimaiton2.springBounciness = 20;
    springAnimaiton2.springSpeed = 10;
    springAnimaiton2.toValue = @(kScaleWidth(375 - 48.5) - size.width/2);
    [img1112.layer pop_addAnimation:springAnimaiton2 forKey:kHMD("right2")];

}

- (NSString *)returnByStaus:(XZPKRoomStaus)status {
    if (status == XZPKRoomStausWin) {
        return kHMD("live_pk_win");

    }else if (status == XZPKRoomStausLose) {
        return kHMD("live_pk_lose");

    }else if (status == XZPKRoomStausDraw) {
        return kHMD("live_pk_ping");

    }
    return @"";



}

- (void)valueChange:(NSNotification *)infoCenter {
    
    XZPKRoomType qyParm_roomType = [infoCenter.userInfo[kHMD("change_category")] intValue];

    float pk_value = [infoCenter.userInfo[kHMD("pk_value")] intValue];

    [self.progressView updatePKRoomType:qyParm_roomType value:pk_value];
    
    if (!self.qyParm_inLive && infoCenter.userInfo[kHMD("send_gift_avatar")]) {

        [self updateUserValue:qyParm_roomType :infoCenter.userInfo[kHMD("send_gift_avatar")]];

    }
}

- (void)jumpOver:(NSNotification *)infoCenter {
    
    NSString *success_room_id = @([infoCenter.userInfo[@"room_id"] intValue]).stringValue;


    NSInteger room_pk_step = [infoCenter.userInfo[kHMD("room_pk_step")] intValue];

    
    if (![success_room_id isEqualToString:self.qyParm_baseModel.room_id]) return;
    MJWeakSelf;
    if (room_pk_step == 2 && self.qyParm_baseModel.is_onHost) {
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"对方申请提前结束PK" content:@"确定将退出PK" leftTitle:@"取消" leftAction:^{
            [weakSelf sqBringNewWorkIsAgree:false step:room_pk_step];
        } rightRititle:@"确定" rightAction:^{
            [weakSelf sqBringNewWorkIsAgree:true step:room_pk_step];
        }];
    } else if (room_pk_step == 0) {
        self.rightView.qyParm_roomstaus = XZPKRoomStausReady;
    }
}


- (NSString *)upDateTime {
    
    NSInteger hour = self.qyParm_timeCount / 3600;
    NSInteger m = (self.qyParm_timeCount - hour * 3600) / 60;
    NSInteger s = self.qyParm_timeCount - hour * 3600 - m * 60;
    
        NSString *time = [NSString stringWithFormat:kHMD("%.2d:%.2d"), m, s];

    
    if (self.qyParm_isPunishment) {
        time = [NSString stringWithFormat:kHMD("%.2ds"), self.qyParm_timeCount];

    }
    
    return time;
}

- (void)initUI {
    
    

    UIImageView *qyParm_bgImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("room_pk_bg_view"))];

    [self addSubview:qyParm_bgImgView];
    self.qyParm_bgImgView = qyParm_bgImgView;
    
    qyParm_bgImgView.whc_TopSpace(0).whc_LeftSpace(0).whc_BottomSpace(0).whc_RightSpace(0);


    _progressView = [[QYCLA_PKProgressView alloc] init];
    _progressView.hidden = true;
    [self addSubview:_progressView];
    _progressView.whc_CenterX(0).whc_Size(kScaleWidth(332), kScaleWidth(15));
    _progressView.whc_TopSpaceEqualViewOffset(qyParm_bgImgView, kScaleWidth(45.5));

    UIView *view = [UIView new];
    self.centerTimeBg = view;
    [self addSubview:view];
    [view setBackgroundColor:kRGBColor(0x000000, 0.12)];
    view.whc_TopSpaceToView(0, _progressView).whc_CenterX(0).whc_Size(kScaleWidth(78), kScaleWidth(20));




    MJWeakSelf;
    for (int i = 0; i < 2; i++) {
        QYCLA_PKRoomBaseView *qyParm_baseView = [[QYCLA_PKRoomBaseView alloc] init2:self.qyParm_inLive];
        qyParm_baseView.qyParm_roomType = i;
        qyParm_baseView.qyParm_roomstaus = XZPKRoomStausWait;
        [self addSubview:qyParm_baseView];
        
        
        UILabel *qyParm_leftLab = [[UILabel alloc] init];
        qyParm_leftLab.textColor = kColor(0xffffff);
        qyParm_leftLab.font = kGlobelMediumFont(10);
        [self addSubview:qyParm_leftLab];
        
        qyParm_baseView.whc_CenterYToView(0, _progressView).whc_Size(kScaleWidth(28), kScaleWidth(28));

        qyParm_leftLab.whc_Width(kScaleWidth(128)).whc_TopSpaceEqualViewOffset(qyParm_bgImgView, kScaleWidth(22.5));

        if (i==0) {
            self.leftView = qyParm_baseView;
            qyParm_baseView.whc_LeftSpaceEqualViewOffset(qyParm_bgImgView, kScaleWidth(14));
            qyParm_leftLab.whc_LeftSpaceEqualViewOffset(qyParm_baseView,kScaleWidth(0));
            qyParm_leftLab.textAlignment = NSTextAlignmentLeft;
            self.qyParm_leftNameLab = qyParm_leftLab;
        } else {
            qyParm_baseView.whc_RightSpaceEqualViewOffset(qyParm_bgImgView, kScaleWidth(14));
            qyParm_leftLab.whc_RightSpaceEqualViewOffset(qyParm_baseView,kScaleWidth(0));
            qyParm_leftLab.textAlignment = NSTextAlignmentRight;
            self.qyParm_rightNameLab = qyParm_leftLab;

            self.rightView = qyParm_baseView;
            [self.rightView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
                
                if (!self.qyParm_baseModel.is_onHost) {
                    
                    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:self.qyParm_resultModel.pk_room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




                    }];
                    return;
                }
                [weakSelf sqBringNewWorkIsAgree:!weakSelf.rightView.qyParm_micClosedImageView.hidden step:100];
            }]];
        }
    }
    
    
    
    _qyParm_timeLab = [[UILabel alloc] init];
    _qyParm_timeLab.textAlignment = NSTextAlignmentCenter;
    _qyParm_timeLab.text = @"进行中";
    _qyParm_timeLab.textColor = kRGBColor(0xffffff, 0.6);
    _qyParm_timeLab.font = kGlobelRegularFont(10);
    _qyParm_timeLab.numberOfLines = 0;
    [self addSubview:_qyParm_timeLab];
    self.qyParm_timeLab.whc_CenterX(0).whc_TopSpaceEqualViewOffset(view, 3);

    
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [view qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft|UIRectCornerBottomRight cornerRadius:3];
    });
    
    
    for (int i = 0; i < 2; i++) {
        UIView *view = [UIView new];
        [self addSubview:view];
        view.whc_Size(kScaleWidth(150), kScaleWidth(56.5)).whc_TopSpaceToView(kScaleWidth(16.5), _progressView);
        
        UILabel *qyParm_descLab = [[UILabel alloc] init];
        qyParm_descLab.textColor = kRGBColor(0xffffff, 0.5);
        qyParm_descLab.font = kGlobelMediumFont(8);
        qyParm_descLab.text = @"本场贡献前三";
        [view addSubview:qyParm_descLab];
        
        qyParm_descLab.whc_Height(kScaleWidth(11)).whc_TopSpaceEqualView(view);
        
        if (i == 0) {
            self.qyParm_leftValueView = view;
            view.whc_LeftSpaceEqualView(self.qyParm_leftNameLab);
            qyParm_descLab.whc_LeftSpaceEqualView(self.qyParm_leftNameLab);
        }else{
            self.qyParm_rightValueView = view;
            view.whc_RightSpaceEqualView(self.qyParm_rightNameLab);
            qyParm_descLab.whc_RightSpaceEqualView(self.qyParm_rightNameLab);
        }
        
        NSArray *colorArr = @[kColor(0xF3B246),kColor(0xC7DAF7),kColor(0xFFA791)];
        
        UIImage *seatImg = [UIImage imageNamed:i == 0 ? kHMD("room_pk_rank_value_seat_red") : kHMD("room_pk_rank_value_seat_blue")];
        
        CGFloat space = kScaleWidth(2);
        for (int k = 0; k < 3; k++) {
            
            UIImage *bgimg = [UIImage imageWithColor:colorArr[k] size:CGSizeMake(kScaleWidth(26), kScaleWidth(10)) cornerRadius:QQRadiusMakeSame(kScaleWidth(5))];
            
            UIImage *img2 = kIMAGEMake(kstrForMat(kHMD("room_pk_rank_value_bg"), @(k+1).stringValue));

            if (i == 1) {
                img2 = [UIImage imageWithCGImage:img2.CGImage
                                                scale:img2.scale
                                          orientation:UIImageOrientationUpMirrored];
            }

            UIImageView *img = [[UIImageView alloc]initWithImage:img2];
            [view addSubview:img];
            img.whc_TopSpaceEqualViewOffset(view, kScaleWidth(16)).whc_Size(kScaleWidth(22.5), kScaleWidth(27));
            if (i == 0) {
                img.whc_LeftSpace(space);
            }else{
                img.whc_RightSpace(space);
            }
            space += kScaleWidth(8 + 22);
            
            UIImageView *iconImg = [[UIImageView alloc] initWithImage:seatImg];
            iconImg.layer.masksToBounds = true;
            iconImg.layer.cornerRadius = kScaleWidth(11);
            [view insertSubview:iconImg belowSubview:img];//头像,插入头像框下方
            iconImg.whc_BottomSpaceEqualViewOffset(img, kScaleWidth(0)).whc_Size(kScaleWidth(22), kScaleWidth(22));
            iconImg.tag = k+ 100;
            
            iconImg.userInteractionEnabled = true;
            if (i == 0) {
                iconImg.whc_CenterXToView(0, img);
                [iconImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(touchUserIcon:)]];
            }else{
                iconImg.whc_CenterXToView(0, img);
                [iconImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(touchUserIcon2:)]];
            }
            
            
            UIImageView *bgimgView55 = [[UIImageView alloc]initWithImage:bgimg];
            [view addSubview:bgimgView55];;
            bgimgView55.whc_CenterXToView(0, img).whc_BottomSpaceEqualView(img);
            bgimgView55.hidden = true;
            
            bgimgView55.tag = k+ 1000;
            UILabel *valielab = [UILabel new];
            valielab.textAlignment = NSTextAlignmentCenter;
            valielab.textColor = [UIColor whiteColor];
            valielab.font = kGlobelRegularFont(8);

            [view addSubview:valielab];
            valielab.whc_CenterToView(CGPointZero, bgimgView55);
            
            valielab.tag = k+ 10000;
        }
    }
    
    
    UIButton *qyParm_upBtn = [UIButton new];
    qyParm_upBtn.tag = 9999999;
    
    [qyParm_upBtn setBackgroundImage:kIMAGEMake(kHMD("room_pk_centerBtn_bg")) forState:UIControlStateNormal];
    
    [qyParm_upBtn setImage:kIMAGEMake(kHMD("room_pk_centerBtn_up")) forState:UIControlStateNormal];

    [qyParm_upBtn setImage:kIMAGEMake(kHMD("room_pk_centerBtn_down")) forState:UIControlStateSelected];

    [self addSubview:qyParm_upBtn];
    qyParm_upBtn.whc_TopSpaceEqualView(qyParm_bgImgView).whc_CenterX(0).whc_Size(kScaleWidth(94), kScaleWidth(20));
    [qyParm_upBtn addTarget:self action:@selector(upClick:) forControlEvents:UIControlEventTouchUpInside];
    
    _progressView.userInteractionEnabled = true;
    [_progressView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf upClick:qyParm_upBtn];
    }]];

}

- (void)updateUserValue:(XZPKRoomType)qyParm_roomType :(NSArray *)arr {
    if (arr) {
        UIView *view = qyParm_roomType == XZPKRoomTypeLeft?self.qyParm_leftValueView:self.qyParm_rightValueView;
        if (qyParm_roomType == XZPKRoomTypeLeft) {
            self.qyParm_leftArr = arr;
        }else{
            self.qyParm_rightArr = arr;
        }
        [arr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if (idx > 2) {
                *stop = true;
                return;
            }
            NSDictionary *dic = obj;
            [view viewWithTag:idx+1000].hidden = false;
            UIImageView *img = [view viewWithTag:idx + 100];
            [img qyFunc_setImageWithUrl:[dic objectForKey:@"user_avatar"]];


            UILabel *lab = [view viewWithTag:idx + 10000];
            [lab setText:[[NSString stringWithFormat:@"%@",[dic objectForKey:@"user_pk_value"]] backHeartValue]];
        }];
    }
    
}


- (void)touchUserIcon:(UITapGestureRecognizer *)recognizer{
    NSInteger length = recognizer.view.tag - 100;
    if (self.qyParm_leftArr.count <= length) {
        return;
    }
    NSDictionary *dic = self.qyParm_leftArr[length];
    [self showCard:dic :false];
}
- (void)touchUserIcon2:(UITapGestureRecognizer *)recognizer{
    NSInteger length = recognizer.view.tag - 100;
    if (self.qyParm_rightArr.count <= length) {
        return;
    }
    NSDictionary *dic = self.qyParm_rightArr[length];
    [self showCard:dic :true];
}
- (void)showCard:(NSDictionary *)dic :(BOOL)isRight {
    if (![dic objectForKey:@"user_id"]) {


        return;
    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = [NSString stringWithFormat:@"%@",[dic objectForKey:@"user_id"]];
    if (isRight) {
        parameters[kHMD("needBtn")] = @"N";



    }
    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
}


- (void)upClick:(UIButton *)sender {
    sender.selected = !sender.selected;
    self.qyParm_isUpan = sender.selected;
    [self updateTimeText];
    MJWeakSelf
    [UIView animateWithDuration:0.2 animations:^{
        if (sender.selected) {
            [weakSelf.qyParm_bgImgView setImage:kIMAGEMake(kHMD("room_pk_bg_view_shouqi"))];
            [weakSelf qyParm_changeHeight:kScaleWidth(91)];
        }else{
            [weakSelf.qyParm_bgImgView setImage:kIMAGEMake(kHMD("room_pk_bg_view"))];
            [weakSelf qyParm_changeHeight:kScaleWidth(133)];
        }
        CGFloat alpht = sender.selected?0:1;
        weakSelf.qyParm_leftValueView.alpha = alpht;
        weakSelf.qyParm_rightValueView.alpha = alpht;
//        weakSelf.qyParm_leftNameLab.alpha = alpht;
//        weakSelf.qyParm_rightNameLab.alpha = alpht;
//        sender.alpha = alpht;
    }];
}

- (void)setHidden:(BOOL)hidden{
    if (self.hidden != hidden) {
        [self qyParm_changeHeight:hidden?0:(self.qyParm_inLive?kScaleWidth(157):kScaleWidth(133))];
    }
    [super setHidden:hidden];
}

- (void)qyParm_changeHeight:(CGFloat )height {
    MJWeakSelf
    self.height = height;
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("height")] = @(MIN(height, kScaleWidth(self.qyParm_inLive?157:91))).stringValue;

    
    parameters[kHMD("block")] = ^(CGFloat y){

        [weakSelf setMj_y:y + 5];
    };
    [QYCLA_MGJRouter openURL:qyParm_WQWPKViewChangeHeight withUserInfo:[parameters copy] completion:^(id result) {
    }];
}


- (void)setQyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    _qyParm_baseModel = qyParm_baseModel;
    if (self.qyParm_inLive) {
        [self.leftView.qyParm_iconImgView qyFunc_setImageWithUrl:self.qyParm_baseModel.room_owner_info.user_avatar];
        [self.qyParm_leftNameLab setText:self.qyParm_baseModel.room_owner_info.user_nickname];
    }else{
        [self.leftView.qyParm_iconImgView qyFunc_setImageWithUrl:self.qyParm_baseModel.room_cover];
        [self.qyParm_leftNameLab setText:self.qyParm_baseModel.room_name];
    }
    [self initDataSouce];
}



- (void)jumpReady:(UIButton *)btn {
    
    MJWeakSelf;
    [weakSelf sqBringNewWorkIsAgree:true step:0];
}


- (void)sqBringNewWorkIsAgree:(BOOL)isAgree step:(NSInteger)step {
    
    NSMutableDictionary *qyParm_dict = @{}.mutableCopy;
    qyParm_dict[kHMD("room_pk_id")] = self.qyParm_pk_id;

    qyParm_dict[@"room_id"] = self.qyParm_baseModel.room_id;


    
    NSString *url = isAgree ? kHMD("room/pk/cutShort") : kHMD("room/pk/refuseCutShort");

    
    if (step == 100) {
        qyParm_dict[kHMD("open_flg")] = isAgree ? @"Y" : @"N";



        url = kHMD("room/pk/changePkVoice");
        self.rightView.qyParm_micClosedImageView.hidden = isAgree;
    } else if (step >= 0) {
        qyParm_dict[kHMD("step")] = @(step);

        url = isAgree ? kHMD("room/pk/skipStep") : kHMD("room/pk/refuseSkipStep");

    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        
        if (step == 0) {
            self.leftView.qyParm_roomstaus = XZPKRoomStausReady;
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

- (void)pkBringAction:(NSNotification *)centerInfo {
    
    if (!self.qyParm_baseModel.is_onHost) return;
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"对方申请提前结束PK" content:@"确定将退出PK" leftTitle:@"取消" leftAction:^{
        [self sqBringNewWorkIsAgree:false step:-1];
    } rightRititle:@"同意" rightAction:^{
        [self sqBringNewWorkIsAgree:true step:-1];
    }];

}


- (void)pkRewardNotify:(NSNotification *)infoCenter {
    
    if (infoCenter.userInfo[kHMD("gift_list")]) {

        NSArray *arr = infoCenter.userInfo[kHMD("gift_list")];

        if (arr.count > 0) {
            QYCLA_PKRewardView *view = [[QYCLA_PKRewardView alloc] init];
            view.data = arr;
            [LEEAlert alert].config
            .LeeBackGroundColor([UIColor clearColor])
            .LeeHeaderColor([UIColor clearColor])
            .LeeAddCustomView(^(LEECustomView *custom) {
                custom.view = view;
                custom.positionType = LEECustomViewPositionTypeCenter;
            })
            .LeeMaxWidth(view.width)
            .LeeClickBackgroundClose(YES)
            .LeeQueue(true)
            .LeePriority(100)
            .LeeShow();
        }

    }

}
- (void)pkLiveStatus:(NSNotification *)infoCenter {
    
    if (infoCenter.userInfo[kHMD("live_status")]) {

        NSString *arr = infoCenter.userInfo[kHMD("live_status")];

        if (self.qyParm_inLive) {
            self.rightView.qyParm_offlineImgView.hidden = [arr isEqualToString:@"Y"];



        }
    }

}





- (void)countDown {
    if (_qyParm_timeCount <= 0) return;
    _qyParm_timeCount--;
    if (self.room_pk_step == 0) {
        self.timeStr1 = @" 进行中 " ;
    } else if (self.room_pk_step == 1) {
        self.timeStr1 = @" 进行中 " ;
    } else if (self.room_pk_step == 2) { 
        self.timeStr1 = @" 惩罚 " ;
    }
    self.timeStr2 = [self upDateTime];
    [self updateTimeText];
}

- (void)updateTimeText{
    NSString *leftStr = self.timeStr1;
    NSString *rightStr = self.timeStr2;
    if (self.qyParm_inLive) {
        self.qyParm_timeLab.text = kstrForMat(leftStr, rightStr);
        return;
    }
    MJWeakSelf
    [UIView animateWithDuration:0.2 animations:^{
        if (weakSelf.qyParm_isUpan) {
            if (weakSelf.centerTimeBg.alpha > 0) {
                weakSelf.centerTimeBg.alpha = 0;
                weakSelf.qyParm_timeLab.alpha = 1;
            }
            [weakSelf.qyParm_timeLab setAttributedText:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(leftStr, rightStr) color:kRGBColor(0xffffff, 0.6) font:kGlobelRegularFont(10)]];
        }else{
            if (weakSelf.centerTimeBg.alpha < 1) {
                weakSelf.centerTimeBg.alpha = 1;
                weakSelf.qyParm_timeLab.alpha = 1;
            }
            NSMutableAttributedString *str = [QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(leftStr, @"\n") color:kRGBColor(0xffffff, 0.6) font:kGlobelRegularFont(10)];



            [str appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:rightStr color:kYellowColor font:[UIFont fontWithName:kHMD("HelveticaNeue-Bold") size:16]]];

            str.yy_lineSpacing = kScaleWidth(20.5);
            str.yy_alignment = NSTextAlignmentCenter;
            [weakSelf.qyParm_timeLab setAttributedText:str];
        }
        
    }];
}


- (void)begainAnmationCountdownCompletion:(void (^)())completion {
    
    UIImageView *qyParm_bgImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("pk_bg_countDown"))];

    [self addSubview:qyParm_bgImgView];
    
    [qyParm_bgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.qyParm_bgImgView);
    }];
    
    
    UIImageView *countImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("pk_3"))];

    [qyParm_bgImgView addSubview:countImgView];
    
    [countImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(qyParm_bgImgView);
    }];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [UIView transitionWithView:countImgView duration:0.5 options:UIViewAnimationOptionTransitionFlipFromLeft animations:^{
            
            countImgView.image = kIMAGEMake(kHMD("pk_2"));

        } completion:^(BOOL finished) {
            
        }];
    });
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [UIView transitionWithView:countImgView duration:0.5 options:UIViewAnimationOptionTransitionFlipFromLeft animations:^{
            countImgView.image = kIMAGEMake(kHMD("pk_1"));

        } completion:^(BOOL finished) {
            qyParm_bgImgView.hidden = true;
            [qyParm_bgImgView removeAllSubviews];
            [qyParm_bgImgView removeFromSuperview];
            
            if (completion) {
                completion();
            }
        }];
    });
}

- (void)pushAlert {
    
    
    QYCLA_PKResultPopView *view = [[QYCLA_PKResultPopView alloc] init];
    view.qyParm_baseModel = self.qyParm_baseModel;
    view.qyParm_pkModel = self.qyParm_resultModel;
    
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .LeeHeaderColor([UIColor clearColor])
    .LeeCustomView(view)
    .LeeMaxWidth(view.width)
    .LeeClickBackgroundClose(true)
    .LeeQueue(true)
    .LeePriority(101)
    .LeeIdentifier(@"PKResultPopView")
    .LeeShow();
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [LEEAlert closeWithIdentifier:@"PKResultPopView" completionBlock:^{
            
        }];
    });
    
}
- (void)showSucc {
    UIView *sucView = [UIView new];
    sucView.size = CGSizeMake(kWidth, kHeight);
    [sucView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_closeLee];
    }]];
    NSString *str = @"pk_pingju";
    if (self.qyParm_resultModel.success_room_id.integerValue != 0) {
        if ([self.qyParm_resultModel.success_room_id isEqualToString:self.qyParm_baseModel.room_id]) {
            str = @"pk_win";
        }else{
            str = @"pk_lose";
        }
    }
    
    SVGAPlayer *svgp = [SVGAPlayer new];
    svgp.contentMode = UIViewContentModeScaleAspectFit;
    svgp.loops = 1;
    svgp.clearsAfterStop = false;
    [sucView addSubview:svgp];
    [svgp whc_AutoSize:0 top:0 right:0 bottom:0];
    
    [KKPSVG playByName2:str completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        svgp.videoItem = videoItem;
        [svgp startAnimation];
    }];
    [svgp setImageWithURL:[NSURL URLWithString:self.qyParm_baseModel.room_owner_info.user_avatar] forKey:@"psd_46"];
    
    
    
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .LeeHeaderColor([UIColor clearColor])
    .LeeCustomView(sucView)
    .LeeMaxWidth(sucView.width)
    .LeeClickBackgroundClose(true)
    .LeeQueue(true)
    .LeePriority(102)
    .LeeShow();
}


- (YYTimer *)qyParm_countTimer {
    if (!_qyParm_countTimer) {
        _qyParm_countTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(countDown) repeats:true];
    }
    return _qyParm_countTimer;
}





- (NSArray *)qyParm_leftArr{
    if (!_qyParm_leftArr) {
        _qyParm_leftArr = @[];
    }
    return _qyParm_leftArr;
}
- (NSArray *)qyParm_rightArr{
    if (!_qyParm_rightArr) {
        _qyParm_rightArr = @[];
    }
    return _qyParm_rightArr;
}

- (void)removeSelf {
    kRemove_Observer(self);
}

@end
