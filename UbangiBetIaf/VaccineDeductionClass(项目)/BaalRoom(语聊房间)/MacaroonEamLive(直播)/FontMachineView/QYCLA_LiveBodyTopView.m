
#import "QYCLA_LiveBodyTopView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_AnnouncementAlertView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_XZHeatRankView.h"

@interface QYCLA_LiveBodyTopView()
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;


@end

@implementation QYCLA_LiveBodyTopView


- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addObservse];
    }
    return self;
}

- (void)qyFunc_addObservse {
  

}





- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    
    NSString *string = self.qyParm_baseModel.room_hot_info.hot_value;
    if (self.qyParm_baseModel.room_hot_info.hot_value.intValue > 10000) {
        float qyParm_num = (float)self.qyParm_baseModel.room_hot_info.hot_value.floatValue/10000;
        string = [NSString stringWithFormat:@"%.1f万",qyParm_num];
    }
    [self.qyParm_hotBtn setTitle:[NSString stringWithFormat:@" %@ %@",self.qyParm_baseModel.room_hot_info.rank_index,string] forState:(UIControlStateNormal)];


    if (qyParm_baseModel.is_MyLive) {
        self.qyParm_noticeBtn.hidden = YES;
    }else{
        self.qyParm_noticeBtn.hidden = NO;
    }

    NSUserDefaults *userDefault = [NSUserDefaults standardUserDefaults];
    NSDate *now = [NSDate date];
    NSDate *agoDate = [userDefault objectForKey:qyParm_baseModel.room_id];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"yyyy-MM-dd"];
    NSString *ageDateString = [dateFormatter stringFromDate:agoDate];
    NSString *nowDateString = [dateFormatter stringFromDate:now];
    
    BOOL qyParm_do_not_need_newbie_guide = [userDefault boolForKey:kHMD("qyParm_D_NOT_ND_NE_GE")];


    
    if (![ageDateString isEqualToString:nowDateString] && qyParm_do_not_need_newbie_guide) {
        NSDate *nowDate = [NSDate date];
        NSUserDefaults *dataUser = [NSUserDefaults standardUserDefaults];
        [dataUser setObject:nowDate forKey:qyParm_baseModel.room_id];
        [dataUser synchronize];
        MJWeakSelf
        if (qyParm_baseModel.roleType == YZEUserRoleNormal) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [QYCLA_MGJRouter openURL:kHMD("Cannle")];

            });
        }
    }
}

- (void)qyFunc_setUpView {
    
    UIStackView *stackView = [[UIStackView alloc] init];
    stackView.axis = UILayoutConstraintAxisHorizontal;
    stackView.spacing = kScaleWidth(8);
    [self addSubview:stackView];
    
    [stackView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.height.offset(kScaleWidth(18));
        make.left.offset(kScaleWidth(12));
        make.right.offset(-kScaleWidth(12));
    }];
    
    
    UIButton *but1 = [self backHeadBtn:@"话题"];
    [but1 setImage:kIMAGEMake(kHMD("live_head_icon_topic")) forState:UIControlStateNormal];
    self.qyParm_noticeBtn = but1;
    [but1 addTarget:self action:@selector(qyFunc_editAnnouncement) forControlEvents:UIControlEventTouchUpInside];

    UIButton *but2 = [self backHeadBtn:@"音乐"];
    self.qyParm_musicBtn = but2;
    self.qyParm_musicBtn.hidden = YES;
    [self.qyParm_musicBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("icon_music")] forState:(UIControlStateNormal)];
    [self.qyParm_musicBtn addTarget:self action:@selector(musicAction) forControlEvents:(UIControlEventTouchUpInside)];
    
    UIButton *but3 = [self backHeadBtn:@"礼物记录"];
    self.qyParm_guardBtn = but3;
    [self.qyParm_guardBtn setImage:kIMAGEMake(kHMD("icon_gift")) forState:(UIControlStateNormal)];
    [self.qyParm_guardBtn addTarget:self action:@selector(seeGuard) forControlEvents:(UIControlEventTouchUpInside)];
    
    
    MJWeakSelf
    UIButton *rankButton = [self backHeadBtn:@""];
    [rankButton setImage:[UIImage imageNamed:kHMD("liveicon_list")] forState:UIControlStateNormal];
    [rankButton addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [QYCLA_MGJRouter openURL:qyParm_MCORoomLiveClickRankRouter];
    }];
    self.rankButton = rankButton;
    
    
    UIButton *qyParm_hotBtn = [self backHeadBtn:@"未上榜"];
    [qyParm_hotBtn setImage:[UIImage imageNamed:kHMD("icon_help")] forState:(UIControlStateNormal)];

    [qyParm_hotBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        QYCLA_XZHeatRankView *view = [[QYCLA_XZHeatRankView alloc] init];
        view.isLive = true;
        view.roomId = weakSelf.qyParm_baseModel.room_id;
        [view presentInView:nil];
    }];
    self.qyParm_hotBtn = qyParm_hotBtn;
    
    UIButton *but5 = [self backHeadBtn:@"粉丝团"];
    self.qyParm_fansBtn = but5;
    [self.qyParm_fansBtn setImage:kIMAGEMake(kHMD("live_fans_xin")) forState:(UIControlStateNormal)];
    [self.qyParm_fansBtn addTarget:self action:@selector(seeFansteam) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:self.qyParm_fansBtn];

    // 弹性占位符
     UIView *flexibleSpace = [[UIView alloc] init];
     [flexibleSpace setContentHuggingPriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];
    
    [stackView addArrangedSubview:self.qyParm_hotBtn];
    [stackView addArrangedSubview:self.qyParm_noticeBtn];
    [stackView addArrangedSubview:self.rankButton];
    [stackView addArrangedSubview:self.qyParm_musicBtn];
    [stackView addArrangedSubview:flexibleSpace];
    [stackView addArrangedSubview:self.qyParm_fansBtn];
    [stackView addArrangedSubview:self.qyParm_guardBtn];
    
    
   

}

- (UIButton *)backHeadBtn :(NSString *)str {
    UIButton *btn = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(10) title:kstrForMat(@" ", str)];
    [btn setContentEdgeInsets:UIEdgeInsetsMake(0, 6, 0, 6)];
    [btn setBackgroundColor:kRGBColor(0x000000, 0.2)];
    btn.titleLabel.lineBreakMode = NSLineBreakByClipping;
    btn.layer.cornerRadius = kScaleWidth(10);
    btn.layer.masksToBounds = YES;
    return btn;
}

- (void)setRankText:(NSString *)text {
    [self.rankButton setTitle:text forState:UIControlStateNormal];
}

- (void)clickGame {
    [QYCLA_MGJRouter openURL:qyParm_MCORoomClickGameBtnRouter];
}

- (void)qyFunc_editAnnouncement {
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
    CGRect rect = [self convertRect:self.qyParm_noticeBtn.frame toView:vc.view];
    
    QYCLA_AnnouncementAlertView *announcement = [[QYCLA_AnnouncementAlertView alloc] initWithFrame:vc.view.bounds title:self.qyParm_baseModel.room_notice_title content:self.qyParm_baseModel.room_notice_word.isNotBlank?self.qyParm_baseModel.room_notice_word:@"欢迎来到我的直播间,很高兴认识你！" origin:CGPointMake(self.qyParm_noticeBtn.centerX, CGRectGetMaxY(rect) + kScaleWidth(5))];
    [vc.view addSubview:announcement];
}

- (void)musicAction {
    [QYCLA_MGJRouter openURL:kHMD("YZERoomPushPlayMusicView")];

}

- (void)seeGuard {
    [QYCLA_MGJRouter openURL:qyParm_MCORoomCheckRoomGiftRouter];
}
- (void)seeFansteam {
    [QYCLA_MGJRouter openURL:qyParm_LiveRoomClickFansRouter];
}


@end
