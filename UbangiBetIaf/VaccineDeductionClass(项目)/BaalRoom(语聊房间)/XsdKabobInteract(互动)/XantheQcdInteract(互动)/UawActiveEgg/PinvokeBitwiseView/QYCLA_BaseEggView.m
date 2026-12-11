
#define FUNCTION_BUTTON_WIDTH_HEIGHT  kScaleWidth(28)
#define FUNCTION_BUTTON_PADDING  kScaleWidth(16)
#define TIME_BUTTON_WIDTH   kScaleWidth(96)
#define TIME_BUTTON_HEIGHT  kScaleWidth(43)

static NSInteger const qyParm_ONE_TIME_COUNT = 1;
static NSInteger const qyParm_TEN_TIME_COUNT = 10;
static NSInteger const qyParm_HUNDRED_TIME_COUNT = 100;

typedef NS_ENUM(NSInteger, YZEBaseEggHitType) {
    
    YZEBaseEggHitOneTime = qyParm_ONE_TIME_COUNT,
    
    YZEBaseEggHitTenTime = qyParm_TEN_TIME_COUNT,
    
    YZEBaseEggHitHundredTime = qyParm_HUNDRED_TIME_COUNT
    
};

#import "QYCLA_BaseEggView.h"
#import <Lottie/Lottie.h>
#import "QYCLA_GradientButton.h"
#import "QYCLA_BaseEggHammerButton.h"
#import "QYCLA_EggSettingView.h"
#import "QYCLA_BaseEggModel.h"

#import "QYCLA_ExchangeHammerView.h"
#import "QYCLA_EggInstructionView.h"
#import "QYCLA_EggCurrentRecordView.h"
#import "QYCLA_EggTotalRecordView.h"
#import "QYCLA_EggRankView.h"
#import "QYCLA_BaseGiftDetailModel.h"
#import "UIImageView+Extension.h"

#import "QYCLA_YZEUIKit.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_SVGPas.h"

@interface QYCLA_BaseEggView ()<UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) LOTAnimationView *qyParm_eggAnimation;
@property(nonatomic, weak) SVGAPlayer *qyParm_player;
@property (nonatomic, strong) SVGAVideoEntity *qyParm_waitItem;
@property (nonatomic, weak) QYCLA_BaseEggHammerButton *addButton;
@property (nonatomic, weak) UIButton *qyParm_eggRankButton;
@property (nonatomic, weak) UIButton *qyParm_eggSettingButton;
@property (nonatomic, weak) UIButton *qyParm_eggInstructionButton;
@property (nonatomic, weak) UIButton *qyParm_eggRecordButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_oneTimeButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_tenTimeButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_hundredTimeButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_autoButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_stopButton;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, strong) QYCLA_BaseEggModel *qyParm_eggModel;
@property (nonatomic, assign) BOOL qyParm_isHitingEgg;
@property (nonatomic, assign) BOOL qyParm_isAutoHitEgg;
@end
static CGFloat const qyParm_ANIMATION_SPEED = 1.8;
static CGFloat const qyParm_ANIMATION_SPEED2 = 1.2;
@implementation QYCLA_BaseEggView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {

        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didEnterBackgroud) name:UIApplicationDidEnterBackgroundNotification object:nil];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    
    if (self.qyParm_isHitingEgg == YES || self.qyParm_isAutoHitEgg == YES) {
        return NO;
    }
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)setRoom_id:(NSString *)room_id {
    _room_id = room_id;
    
    [self qyFunc_getData];
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.room_id;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/egg/info") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        QYCLA_BaseEggModel *qyParm_eggModel = [QYCLA_BaseEggModel qyFunc_modelWithJson:data];
        self.qyParm_eggModel = qyParm_eggModel;
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_coin = qyParm_eggModel.user_coin;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        [self.addButton qyFunc_setHammerCount:qyParm_eggModel.hammer_number];
        [self qyFunc_setAutoButtonTitle];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


- (void)qyFunc_setUpView {
    
    CGFloat containerViewW = kScaleWidth(375);
    CGFloat containerViewH = kScaleWidth(398) + kSafeAreaBottomHeight;
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    
    UIImageView *bg = [UIImageView qyFunc_markImageByName:kHMD("egg_bsbg")];

    [containerView addSubview:bg];
    [bg whc_AutoSize:0 top:0 right:0 bottom:0];
    
    
    SVGAPlayer *plae = [SVGAPlayer new];
    plae.userInteractionEnabled = false;
    self.qyParm_player = plae;
    [containerView addSubview:plae];
    MJWeakSelf
    [KKPSVG play:kHMD("egg_bg") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

        weakSelf.qyParm_player.videoItem = videoItem;
        [weakSelf.qyParm_player startAnimation];
        weakSelf.qyParm_waitItem = videoItem;
    } failureBlock:^(NSError * _Nullable error) {
    }];
    plae.whc_Size(kWidth - kScaleWidth(30), kScaleWidth(256)).whc_CenterX(0).whc_TopSpace(kScaleWidth(50));
    
    
    
    QYCLA_BaseEggHammerButton *addButton = [[QYCLA_BaseEggHammerButton alloc] init];
    [addButton addTarget:self action:@selector(qyFunc_addHammer) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:addButton];
    self.addButton = addButton;
    
    
    UIButton *qyParm_eggRankButton = [[UIButton alloc] init];
    [qyParm_eggRankButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_rank")] forState:UIControlStateNormal];

    [qyParm_eggRankButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_rank")] forState:UIControlStateHighlighted];

    [qyParm_eggRankButton addTarget:self action:@selector(qyFunc_eggRank) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_eggRankButton];
    self.qyParm_eggRankButton = qyParm_eggRankButton;
    
    UIButton *qyParm_eggSettingButton = [[UIButton alloc] init];
    [qyParm_eggSettingButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_setting")] forState:UIControlStateNormal];

    [qyParm_eggSettingButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_setting")] forState:UIControlStateHighlighted];

    [qyParm_eggSettingButton addTarget:self action:@selector(qyFunc_eggSetting) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_eggSettingButton];
    self.qyParm_eggSettingButton = qyParm_eggSettingButton;
    
    UIButton *qyParm_eggInstructionButton = [[UIButton alloc] init];
    [qyParm_eggInstructionButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_instruction")] forState:UIControlStateNormal];

    [qyParm_eggInstructionButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_instruction")] forState:UIControlStateHighlighted];

    [qyParm_eggInstructionButton addTarget:self action:@selector(qyFunc_eggInstruction) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_eggInstructionButton];
    self.qyParm_eggInstructionButton = qyParm_eggInstructionButton;
    
    UIButton *qyParm_eggRecordButton = [[UIButton alloc] init];
    [qyParm_eggRecordButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_record")] forState:UIControlStateNormal];

    [qyParm_eggRecordButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("egg_base_record")] forState:UIControlStateHighlighted];

    [qyParm_eggRecordButton addTarget:self action:@selector(qyFunc_eggRecord) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_eggRecordButton];
    self.qyParm_eggRecordButton = qyParm_eggRecordButton;
    
    
    QYCLA_GradientButton *qyParm_oneTimeButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_oneTimeButton setBackgroundImage:kIMAGEMake(kHMD("egg_one")) forState:UIControlStateNormal];

    [qyParm_oneTimeButton setBackgroundImage:kIMAGEMake(kHMD("egg_one_dis")) forState:UIControlStateDisabled];

    [qyParm_oneTimeButton addTarget:self action:@selector(qyFunc_hitEgg:) forControlEvents:UIControlEventTouchUpInside];
    qyParm_oneTimeButton.tag = YZEBaseEggHitOneTime;
    [containerView addSubview:qyParm_oneTimeButton];
    self.qyParm_oneTimeButton = qyParm_oneTimeButton;
    
    QYCLA_GradientButton *qyParm_tenTimeButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_tenTimeButton setBackgroundImage:kIMAGEMake(kHMD("egg_ten")) forState:UIControlStateNormal];

    [qyParm_tenTimeButton setBackgroundImage:kIMAGEMake(kHMD("egg_ten_dis")) forState:UIControlStateDisabled];

    qyParm_tenTimeButton.tag = YZEBaseEggHitTenTime;
    [qyParm_tenTimeButton addTarget:self action:@selector(qyFunc_hitEgg:) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_tenTimeButton];
    self.qyParm_tenTimeButton = qyParm_tenTimeButton;
    
    QYCLA_GradientButton *qyParm_hundredTimeButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_hundredTimeButton setBackgroundImage:kIMAGEMake(kHMD("egg_dress")) forState:UIControlStateNormal];

    [qyParm_hundredTimeButton setBackgroundImage:kIMAGEMake(kHMD("egg_dress_dis")) forState:UIControlStateDisabled];

    qyParm_hundredTimeButton.tag = YZEBaseEggHitHundredTime;
    [qyParm_hundredTimeButton addTarget:self action:@selector(qyFunc_hitEgg:) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_hundredTimeButton];
    self.qyParm_hundredTimeButton = qyParm_hundredTimeButton;
    
    
    QYCLA_GradientButton *qyParm_autoButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_autoButton setBackgroundImage:kIMAGEMake(kHMD("egg_free")) forState:UIControlStateNormal];

    [qyParm_autoButton addTarget:self action:@selector(qyFunc_autoHit) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_autoButton];
    self.qyParm_autoButton = qyParm_autoButton;
    
    QYCLA_GradientButton *qyParm_stopButton = [[QYCLA_GradientButton alloc] init];
    qyParm_stopButton.hidden = YES;
    [qyParm_stopButton setBackgroundImage:kIMAGEMake(kHMD("egg_free_dis")) forState:UIControlStateNormal];

    [qyParm_stopButton addTarget:self action:@selector(qyFunc_stopHit) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_stopButton];
    self.qyParm_stopButton = qyParm_stopButton;

    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.text = @"理性游戏，娱乐为主，适度消费";
    qyParm_tipsLabel.textColor = [kWhiteColor colorWithAlphaComponent:0.6];
    qyParm_tipsLabel.font = kGlobelRegularFont(12);
    qyParm_tipsLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    
}

- (void)qyFunc_setAutoButtonTitle {
}


- (void)qyFunc_addHammer {
    QYCLA_ExchangeHammerView *settingView = [[QYCLA_ExchangeHammerView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
    settingView.room_id = self.room_id;
    [settingView qyFunc_singleHammerCoin:self.qyParm_eggModel.eggs_hammer_coin];
    
    [QYCLA_YZEGlobalTool showCustomView:settingView];

    kWeakObj(self);
    settingView.qyParm_exchangeSuccessHandler = ^(NSString * _Nonnull hammer_number) {
        kStrongObj(self);
        
        self.qyParm_eggModel.hammer_number = hammer_number;
        
        [self.addButton qyFunc_setHammerCount:self.qyParm_eggModel.hammer_number];
        [self qyFunc_setAutoButtonTitle];
        
    };
    
}

- (void)qyFunc_eggRank {
    
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_EggRankView *qyParm_rankView = [[QYCLA_EggRankView alloc] initWithFrame:vc.view.bounds];
    
    [qyParm_rankView qyFunc_getDataWithRoom_id:self.room_id];
    
    [vc.view addSubview:qyParm_rankView];
}

- (void)qyFunc_eggSetting {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_EggSettingView *settingView = [[QYCLA_EggSettingView alloc] initWithFrame:vc.view.bounds];
    [settingView qyFunc_setNoticeStatus:self.qyParm_eggModel.notice_gift_flg];
    [vc.view addSubview:settingView];

    kWeakObj(self);
    settingView.qyParm_noticeSuccessHandler = ^(NSString * _Nonnull notice_gift_flg) {
        
        kStrongObj(self);
        
        self.qyParm_eggModel.notice_gift_flg = notice_gift_flg;
        
    };
}


- (void)qyFunc_eggInstruction {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_EggInstructionView *instructionView = [[QYCLA_EggInstructionView alloc] initWithFrame:vc.view.bounds];
    [instructionView qyFunc_setInstructionUrl:self.qyParm_eggModel.activity_rule_url];
    [vc.view addSubview:instructionView];
    
}

- (void)qyFunc_eggRecord {
    
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_EggTotalRecordView *totalView = [[QYCLA_EggTotalRecordView alloc] initWithFrame:vc.view.bounds];
    
    [totalView qyFunc_getDataWithRoom_id:self.room_id];
    
    [vc.view addSubview:totalView];

}

- (void)qyFunc_hitEgg:(UIButton *)sender {
    
    if (self.qyParm_isHitingEgg == YES) {
        return;
    }
    
    if ([self.qyParm_eggModel.hammer_number integerValue] < sender.tag) {
        
        if (self.qyParm_isAutoHitEgg == YES) {
            self.qyParm_isAutoHitEgg = NO;
        }
        
        [self qyFunc_stopHit];
        
        [self qyFunc_checkHammerCount];
        return;
    }
    [self qyFunc_hitEggWithTime:sender.tag];
    
    
}


- (void)qyFunc_autoHit {
    
    if (self.qyParm_isHitingEgg == YES) {
        return;
    }
    
    if ([self.qyParm_eggModel.hammer_number integerValue] < qyParm_ONE_TIME_COUNT) {
        [self qyFunc_checkHammerCount];
        return;
    }
    
    self.qyParm_isAutoHitEgg = YES;
    
    [self qyFunc_hitEgg:self.qyParm_oneTimeButton];
    
    self.qyParm_autoButton.hidden = YES;
    self.qyParm_stopButton.hidden = NO;
    
    
    self.qyParm_autoButton.enabled = self.qyParm_oneTimeButton.enabled = self.qyParm_tenTimeButton.enabled = self.qyParm_hundredTimeButton.enabled = NO;
}

- (void)qyFunc_stopHit {
    
    self.qyParm_isAutoHitEgg = NO;
    
    self.qyParm_autoButton.hidden = NO;
    self.qyParm_stopButton.hidden = YES;

    
    if (self.qyParm_isHitingEgg == NO) {
        
        [self qyFunc_endHitEggChangeStatus];
        
    }
}
- (void)qyFunc_didEnterBackgroud {
    if (self.qyParm_isAutoHitEgg == YES) {
        [self qyFunc_stopHit];
    }
    self.qyParm_isHitingEgg = NO;
    self.qyParm_isAutoHitEgg = NO;
    [self qyFunc_endHitEggChangeStatus];

}


- (void)qyFunc_checkHammerCount {
    
    self.qyParm_isHitingEgg = NO;
    
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"锤子数量不足，请购买锤子" leftTitle:@"取消"  rightRititle:@"购买" rightAction:^{
        [self qyFunc_addHammer];
    }];
    
    
}

- (void)qyFunc_hitEggWithTime:(NSInteger)time {
    
    self.qyParm_isHitingEgg = YES;
    
    
    [self qyFunc_startHitEggChangeStatus];
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.room_id;



    parameters[kHMD("number")] = @(time);
    parameters[@"client_send_flg"] = @"Y";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/egg/break") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        if (data[kPushData]) {

            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:data[kPushData] groupId:self.room_id];

        }

        NSString *hammer_number = [NSString stringWithFormat:@"%@", [data valueForKey:@"hammer_number"]];
        
        self.qyParm_eggModel.hammer_number = hammer_number;
        
        [self.addButton qyFunc_setHammerCount:hammer_number];
        
        [self qyFunc_setAutoButtonTitle];
        
        NSArray *gift = [data valueForKey:kHMD("gift")];

    
        NSMutableArray *qyParm_modelArray = [NSMutableArray array];
        
        for (NSDictionary *dic in gift) {
            
            QYCLA_BaseGiftDetailModel *qyParm_detailModel = [QYCLA_BaseGiftDetailModel qyFunc_modelWithJson:dic];
            
            [qyParm_modelArray addObject:qyParm_detailModel];
            
        }
        
        if (time == qyParm_ONE_TIME_COUNT) {
            [self qyFunc_showEggAnimationWithModelArray:qyParm_modelArray];
        } else {
            [self qyFunc_showCurrentRecordWithModelArray:qyParm_modelArray];
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        if (self.qyParm_isAutoHitEgg == YES) {
            [self qyFunc_stopHit];
        }
        self.qyParm_isHitingEgg = NO;
        self.qyParm_isAutoHitEgg = NO;
        [self qyFunc_endHitEggChangeStatus];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        if (self.qyParm_isAutoHitEgg == YES) {
            [self qyFunc_stopHit];
        }
        self.qyParm_isHitingEgg = NO;
        self.qyParm_isAutoHitEgg = NO;
        [self qyFunc_endHitEggChangeStatus];
       
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}

- (void)qyFunc_showCurrentRecordWithModelArray:(NSArray <QYCLA_BaseGiftDetailModel *>*)qyParm_giftArray {
    
    MJWeakSelf
    [self.qyParm_player setImage:[UIImage new] forKey:kHMD("img_433")];
//egg_hit5
    [KKPSVG play:kHMD("svga_egg_start_1") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

        weakSelf.qyParm_player.videoItem = videoItem;
        weakSelf.qyParm_player.loops = 1;
        weakSelf.qyParm_player.clearsAfterStop = NO;
        [weakSelf.qyParm_player startAnimation];
        
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)( qyParm_ANIMATION_SPEED2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
            
            QYCLA_EggCurrentRecordView *recordView = [[QYCLA_EggCurrentRecordView alloc] initWithFrame:vc.view.bounds];
            [recordView qyFunc_setViewDataWithArray:qyParm_giftArray];
            [vc.view addSubview:recordView];
            
            weakSelf.qyParm_isHitingEgg = NO;
            [weakSelf qyFunc_endHitEggChangeStatus];
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                weakSelf.qyParm_player.videoItem = weakSelf.qyParm_waitItem;
                weakSelf.qyParm_player.loops = 0;
                [weakSelf.qyParm_player startAnimation];
            });
        });
    } ];
}


- (void)qyFunc_showEggAnimationWithModelArray:(NSArray <QYCLA_BaseGiftDetailModel *>*)qyParm_giftArray {
    
    QYCLA_BaseGiftDetailModel *firstmodel = qyParm_giftArray.firstObject;

    
    MJWeakSelf
    
    [self.qyParm_player setImageWithURL:[NSURL URLWithString:firstmodel.gift_logo] forKey:kHMD("img_433")];
//egg_hit5
    [KKPSVG play:kHMD("svga_egg_start_1")  completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

        weakSelf.qyParm_player.videoItem = videoItem;
        weakSelf.qyParm_player.loops = 1;
        weakSelf.qyParm_player.clearsAfterStop = NO;
        [weakSelf.qyParm_player startAnimation];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)( qyParm_ANIMATION_SPEED * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            weakSelf.qyParm_player.videoItem = weakSelf.qyParm_waitItem;
            weakSelf.qyParm_player.loops = 0;
            [weakSelf.qyParm_player startAnimation];
            weakSelf.qyParm_isHitingEgg = NO;
            [weakSelf qyFunc_endHitEggChangeStatus];
            if (weakSelf.qyParm_isAutoHitEgg == YES) {
                [weakSelf qyFunc_hitEgg:weakSelf.qyParm_oneTimeButton];
            }
        });
    }];
}

- (void)qyFunc_startHitEggChangeStatus {
    
    if (self.qyParm_isAutoHitEgg == NO) {
       
        self.qyParm_autoButton.enabled = self.qyParm_oneTimeButton.enabled = self.qyParm_tenTimeButton.enabled = self.qyParm_hundredTimeButton.enabled = NO;
        
    }
}
- (void)qyFunc_endHitEggChangeStatus {
    
    if (self.qyParm_isAutoHitEgg == NO) {
        self.qyParm_autoButton.enabled = self.qyParm_oneTimeButton.enabled = self.qyParm_tenTimeButton.enabled = self.qyParm_hundredTimeButton.enabled = YES;
    }
    
}


- (void)qyFunc_hideView {
    
    
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)qyFunc_showView {
    
    
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];

    
    CGFloat addButtonX = FUNCTION_BUTTON_PADDING;
    CGFloat addButtonY = kScaleWidth(22);
    CGFloat addButtonW = 0;
    CGFloat addButtonH = FUNCTION_BUTTON_WIDTH_HEIGHT;
    self.addButton.frame = CGRectMake(addButtonX, addButtonY, addButtonW, addButtonH);
    
    
    
    CGFloat eggRankButtonW = FUNCTION_BUTTON_WIDTH_HEIGHT;
    CGFloat eggRankButtonH = FUNCTION_BUTTON_WIDTH_HEIGHT;
    CGFloat eggRankButtonX = FUNCTION_BUTTON_PADDING;
    CGFloat eggRankButtonY = kScaleWidth(68);
    self.qyParm_eggRankButton.frame = CGRectMake(eggRankButtonX, eggRankButtonY, eggRankButtonW, eggRankButtonH);
 
    
    CGFloat eggSettingButtonW = FUNCTION_BUTTON_WIDTH_HEIGHT;
    CGFloat eggSettingButtonH = FUNCTION_BUTTON_WIDTH_HEIGHT;
    CGFloat eggSettingButtonX = self.containerView.width - FUNCTION_BUTTON_PADDING - eggSettingButtonW;
    CGFloat eggSettingButtonY = kScaleWidth(21);
    self.qyParm_eggSettingButton.frame = CGRectMake(eggSettingButtonX, eggSettingButtonY, eggSettingButtonW, eggSettingButtonH);
    
    
    CGFloat eggInstructionButtonW = FUNCTION_BUTTON_WIDTH_HEIGHT;
    CGFloat eggInstructionButtonH = FUNCTION_BUTTON_WIDTH_HEIGHT;
    CGFloat eggInstructionButtonX = eggSettingButtonX;
    CGFloat eggInstructionButtonY = self.qyParm_eggSettingButton.bottom + kScaleWidth(11);
    self.qyParm_eggInstructionButton.frame = CGRectMake(eggInstructionButtonX, eggInstructionButtonY, eggInstructionButtonW, eggInstructionButtonH);
    
    
    CGFloat eggRecordButtonW = FUNCTION_BUTTON_WIDTH_HEIGHT;
    CGFloat eggRecordButtonH = FUNCTION_BUTTON_WIDTH_HEIGHT;
    CGFloat eggRecordButtonX = eggSettingButtonX;
    CGFloat eggRecordButtonY = self.qyParm_eggInstructionButton.bottom + kScaleWidth(11);
    self.qyParm_eggRecordButton.frame = CGRectMake(eggRecordButtonX, eggRecordButtonY, eggRecordButtonW, eggRecordButtonH);
    
    CGFloat tipsLabelH = kScaleWidth(35);
    CGFloat tipsLabelX = kScaleWidth(15);
    CGFloat tipsLabelY = self.containerView.height - tipsLabelH - kSafeAreaBottomHeight;
    CGFloat tipsLabelW = self.containerView.width - tipsLabelX * 2;
    self.qyParm_tipsLabel.frame = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
    
    CGFloat autoButtonW = kScaleWidth(174);
    CGFloat autoButtonH = kScaleWidth(43);
    CGFloat autoButtonX = (self.containerView.width - autoButtonW) * 0.5;
    CGFloat autoButtonY = self.containerView.height - autoButtonH - tipsLabelH - kSafeAreaBottomHeight;
    self.qyParm_autoButton.frame = CGRectMake(autoButtonX, autoButtonY, autoButtonW, autoButtonH);
    [self.qyParm_autoButton qyFunc_cornerAllCornersWithCornerRadius:autoButtonH * 0.5];
    
    self.qyParm_stopButton.frame = self.qyParm_autoButton.frame;
    [self.qyParm_stopButton qyFunc_cornerAllCornersWithCornerRadius:autoButtonH * 0.5];
    
    
    CGFloat oneTimeButtonW = TIME_BUTTON_WIDTH;
    CGFloat oneTimeButtonH = TIME_BUTTON_HEIGHT;
    CGFloat oneTimeButtonX = kScaleWidth(27);
    CGFloat oneTimeButtonY = autoButtonY - oneTimeButtonH - kScaleWidth(19);
    self.qyParm_oneTimeButton.frame = CGRectMake(oneTimeButtonX, oneTimeButtonY, oneTimeButtonW, oneTimeButtonH);
    [self.qyParm_oneTimeButton qyFunc_cornerAllCornersWithCornerRadius:TIME_BUTTON_HEIGHT * 0.5];
    
    CGFloat tenTimeButtonW = TIME_BUTTON_WIDTH;
    CGFloat tenTimeButtonH = TIME_BUTTON_HEIGHT;
    CGFloat tenTimeButtonX = (self.containerView.width - tenTimeButtonW) * 0.5;
    CGFloat tenTimeButtonY = oneTimeButtonY;
    self.qyParm_tenTimeButton.frame = CGRectMake(tenTimeButtonX, tenTimeButtonY, tenTimeButtonW, tenTimeButtonH);
    [self.qyParm_tenTimeButton qyFunc_cornerAllCornersWithCornerRadius:TIME_BUTTON_HEIGHT * 0.5];
    
    CGFloat hundredTimeButtonW = TIME_BUTTON_WIDTH;
    CGFloat hundredTimeButtonH = TIME_BUTTON_HEIGHT;
    CGFloat hundredTimeButtonX = self.containerView.width-oneTimeButtonX-hundredTimeButtonW;
    CGFloat hundredTimeButtonY = oneTimeButtonY;
    self.qyParm_hundredTimeButton.frame = CGRectMake(hundredTimeButtonX, hundredTimeButtonY, hundredTimeButtonW, hundredTimeButtonH);
    [self.qyParm_hundredTimeButton qyFunc_cornerAllCornersWithCornerRadius:TIME_BUTTON_HEIGHT * 0.5];
    
}


@end
