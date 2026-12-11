
#import "QYCLA_NewAddVoiceController.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_CustomButton.h"

#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHUploadFileTool.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHRecordTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_ProgressCircleView.h"
#import "HWPanModal.h"



typedef enum : NSUInteger {
    WVoiceRecodrNormal,
    WVoiceRecodrRecording,
    WVoiceRecodrEnd,
    WVoiceRecodrHave,
    WVoiceRecodrPlay
} WVoiceRecodrStatus;


@interface QYCLA_NewAddVoiceController ()
@property (nonatomic, assign) WVoiceRecodrStatus status;

@property (nonatomic, strong) YYTimer *recordTimer;
@property (nonatomic, assign) double duration;
@property (nonatomic, copy) NSString *qyParm_localPath;

@property (nonatomic, strong) CADisplayLink *qyParm_levelTimer;
@property (nonatomic, assign) CGFloat qyParm_continueTime;

@property (nonatomic, strong) QYCLA_ProgressCircleView *qyParm_circleView;

@property (nonatomic, weak) QYCLA_CustomButton *qyParm_recrodButton;
@property (nonatomic, weak) UILabel *qyParm_durationLabel;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIButton *qyParm_leftBtn;
@property (nonatomic, weak) UIButton *qyParm_rightBtn;

@property(nonatomic, weak) UIView *voiceLevView;

@property(nonatomic, assign) BOOL haveVoice;
@end

@implementation QYCLA_NewAddVoiceController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"录音";
    self.gk_navBarAlpha = 0;
    self.qyParm_continueTime = 0;
    self.view.backgroundColor = kWhiteColor;

    if (self.type == YZEEditVoiceSignatureControllerTypeLsj) {
        [self setupUI3];
    }else if (self.type == YZEEditVoiceSignatureControllerTypeSayhi) {
        [self setupUI2];
    }else{
        [self setupUI1];
    }
}

- (void)setupUI3 {
    self.view.backgroundColor = [UIColor clearColor];
    UIImageView *bgview = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kWhiteColor;
        corner.radius = QQRadiusMake(kScaleWidth(60), kScaleWidth(60), 0, 0);
    } size:CGSizeMake(kWidth, kScaleWidth(160))]];
    [self.view addSubview:bgview];
    bgview.whc_CenterX(0).whc_TopSpace(0);


    self.qyParm_circleView.width = kScaleWidth(2);
    [self.view addSubview:self.qyParm_circleView];

    self.qyParm_circleView.hidden = true;
    
    QYCLA_CustomButton *centBtn = [QYCLA_CustomButton new];
    [centBtn.titleLabel setFont:kGlobelRegularFont(14)];
    [centBtn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [centBtn setMargin:kScaleWidth(16)];
    [centBtn setQyParm_customType:YZECustomTypeTitleBottomImageTopTop];

    self.qyParm_recrodButton = centBtn;

    UIButton *but1 = [UIButton new];
    [but1 setBackgroundImage:kIMAGEMake(kHMD("icon_cxlz")) forState:UIControlStateNormal];

    self.qyParm_leftBtn = but1;

    UIButton *but12 = [UIButton new];
    [but12 setBackgroundImage:kIMAGEMake(kHMD("icon_wclz2")) forState:UIControlStateNormal];

    [but12 setBackgroundImage:kIMAGEMake(kHMD("icon_shanchuyy")) forState:UIControlStateSelected];

    self.qyParm_rightBtn = but12;

    UILabel *timeLab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
    timeLab.text = @"添加6s-15s的语音";
    self.qyParm_durationLabel = timeLab;

    [self.view addSubview:centBtn];
    [self.view addSubview:but12];
    [self.view addSubview:but1];


    self.qyParm_circleView.whc_SizeWH(80).whc_CenterX(0).whc_TopSpaceEqualViewOffset(centBtn, -4);

    centBtn.whc_CenterX(0).whc_Height(72).whc_Width(170).whc_TopSpace(kScaleWidth(24));

    
    but1.whc_SizeWH(kScaleWidth(66)).whc_LeftSpace(kScaleWidth(52)).whc_CenterYToView(0, centBtn);
    but12.whc_SizeEqualView(but1).whc_RightSpace(kScaleWidth(52)).whc_CenterYToView(0, centBtn);


    [centBtn addTarget:self action:@selector(touchCenter:) forControlEvents:UIControlEventTouchUpInside];
    [but1 addTarget:self action:@selector(touchLeft:) forControlEvents:UIControlEventTouchUpInside];
    [but12 addTarget:self action:@selector(touchRight:) forControlEvents:UIControlEventTouchUpInside];

    [self qyFunc_setRecordStatus:WVoiceRecodrNormal];
    

}

- (void)setVoiceurl:(NSString *)voiceurl{
    _voiceurl = voiceurl;
    
    if (voiceurl.isNotBlank) {
        self.haveVoice = true;
        [self qyFunc_setRecordStatus:WVoiceRecodrHave];
    }else{
        self.haveVoice = false;
        [self qyFunc_setRecordStatus:WVoiceRecodrNormal];
    }
}

- (void)setupUI2 {
    UIButton *but2221 = [UIButton new];
    [but2221 setBackgroundImage:kIMAGEMake(kHMD("quick_icon_close")) forState:UIControlStateNormal];

    [self.view addSubview:but2221];
    but2221.whc_SizeWH(kScaleWidth(12)).whc_LeftSpace(kScaleWidth(20)).whc_TopSpace(kScaleWidth(20));
    MJWeakSelf
    [but2221 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf dismissViewControllerAnimated:true completion:^{
        }];
    }];
    
    UILabel *titlAB = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    titlAB.text = @"语音介绍";
    [self.view addSubview:titlAB];
    titlAB.whc_CenterX(0).whc_CenterYToView(0, but2221);
    
    
    self.qyParm_circleView.width = kScaleWidth(2);
    [self.view addSubview:self.qyParm_circleView];

    self.qyParm_circleView.hidden = true;
    
    UILabel *timeLab = [UILabel newLabByColor:kTitleColor666 font:kGlobelDINABoldFont(24)];
    timeLab.text = @"0s";

    self.qyParm_durationLabel = timeLab;

    QYCLA_CustomButton *centBtn = [QYCLA_CustomButton new];
    [centBtn.titleLabel setFont:kGlobelRegularFont(14)];
    [centBtn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [centBtn setMargin:kScaleWidth(12)];
    [centBtn setQyParm_customType:YZECustomTypeTitleBottomImageTopTop];

    self.qyParm_recrodButton = centBtn;
    
    

    UIButton *but1 = [UIButton new];
    [but1 setBackgroundImage:kIMAGEMake(kHMD("icon_cxlz")) forState:UIControlStateNormal];

    self.qyParm_leftBtn = but1;

    UIButton *but12 = [UIButton new];
    [but12 setBackgroundImage:kIMAGEMake(kHMD("icon_wclz2")) forState:UIControlStateNormal];

    self.qyParm_rightBtn = but12;

    
    UIView *kevView = [UIView new];
    
    UIView *voiceCetnView = [UIView new];
    voiceCetnView.tag = 213213;
    voiceCetnView.backgroundColor = [UIColor clearColor];
    [kevView addSubview:voiceCetnView];
    voiceCetnView.whc_BottomSpace(0).whc_Width(0).whc_CenterX(0);
    self.voiceLevView = kevView;
    
    
    [self.view addSubview:timeLab];
    [self.view addSubview:centBtn];
    [self.view addSubview:but12];
    [self.view addSubview:but1];
    [self.view addSubview:kevView];

    timeLab.whc_CenterX(0).whc_TopSpace(kScaleWidth(70));

    self.qyParm_circleView.whc_SizeWH(80).whc_CenterX(0).whc_TopSpaceEqualViewOffset(centBtn, -4);

    centBtn.whc_CenterX(0).whc_Height(kScaleWidth(72+20)).whc_Width(kScaleWidth(72)).whc_TopSpaceToView(kScaleWidth(24), timeLab);
    kevView.whc_CenterX(0).whc_BottomSpaceEqualViewOffset(centBtn, kScaleWidth(30)).whc_Size(kScaleWidth(10), kScaleWidth(20));

    but1.whc_SizeWH(kScaleWidth(66)).whc_RightSpaceToView(kScaleWidth(34), centBtn).whc_CenterYToView(0, centBtn);
    but12.whc_SizeEqualView(but1).whc_LeftSpaceToView(kScaleWidth(34), centBtn).whc_CenterYToView(0, centBtn);


    [centBtn addTarget:self action:@selector(touchCenter:) forControlEvents:UIControlEventTouchUpInside];
    [but1 addTarget:self action:@selector(touchLeft:) forControlEvents:UIControlEventTouchUpInside];
    [but12 addTarget:self action:@selector(touchRight:) forControlEvents:UIControlEventTouchUpInside];

    [self qyFunc_setRecordStatus:WVoiceRecodrNormal];
}

- (void)setupUI1 {
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("login_bgn1")];

    [self.view addSubview:img1];
    img1.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_HeightWidthRatio(0.84);
    
    
    [self setupUI];
    
    QYCLA_UserDetailModel *user = [QYCLA_UserDefaults qyFunc_getUserDetailModel];
    self.haveVoice = user.user_voice_intro.isNotBlank && user.user_voice_intro_duration.isNotBlank;
    self.voiceurl = user.user_voice_intro;
    self.voicedur = user.user_voice_intro_duration;
    if (self.haveVoice) {
        [self qyFunc_setRecordStatus:WVoiceRecodrHave];
        self.qyParm_durationLabel.text = [NSString stringWithFormat:@"%@s",self.voicedur];
    }else{
        [self qyFunc_setRecordStatus:WVoiceRecodrNormal];
    }
}

- (void)setupUI {

    self.qyParm_circleView.width = kScaleWidth(3);
    [self.view addSubview:self.qyParm_circleView];

    UIView *topview = [UIView new];
    [self.view addSubview:topview];
    topview.whc_SizeWH(kScaleWidth(190)).whc_CenterX(0).whc_TopSpace(kScaleWidth(74)+kNavigationBarHeight);
    self.qyParm_circleView.whc_SizeWH(kScaleWidth(196)).whc_CenterToView(CGPointZero, topview);

    
    self.qyParm_circleView.hidden = true;
    
    topview.backgroundColor = kWhiteColor;
    kCornerViewBorderRadius(topview, kScaleWidth(95), 19, kColor(0xE6E6F5));
    
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("icon_lymaikf")];

    
    
    UILabel *timeLab = [UILabel newLabByColor:kTitleColor666 font:kGlobelDINABoldFont(24)];
    UILabel *tipsLab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    timeLab.text = @"0s";

    tipsLab.text = @"录音时长不能低于6s";
    self.qyParm_durationLabel = timeLab;
    self.qyParm_tipsLabel = tipsLab;

    QYCLA_CustomButton *centBtn = [QYCLA_CustomButton new];
    [centBtn.titleLabel setFont:kGlobelRegularFont(14)];
    [centBtn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [centBtn setQyParm_customType:YZECustomTypeTitleBottomImageTopCenter];
    
    
    self.qyParm_recrodButton = centBtn;
    


    UIButton *but1 = [UIButton new];
    [but1 setBackgroundImage:kIMAGEMake(kHMD("icon_cxlz")) forState:UIControlStateNormal];

    self.qyParm_leftBtn = but1;

    UIButton *but12 = [UIButton new];
    [but12 setBackgroundImage:kIMAGEMake(kHMD("icon_wclz")) forState:UIControlStateNormal];

    [but12 setBackgroundImage:kIMAGEMake(kHMD("icon_shanchuyy")) forState:UIControlStateSelected];

    self.qyParm_rightBtn = but12;

    
    UIView *kevView = [UIView new];
    UIImageView *bogimg1 = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMake(0, 0, kScaleWidth(12.5), kScaleWidth(12.5));
        corner.fillColor = kWhiteColor;
    } size:CGSizeMake(kScaleWidth(25), kScaleWidth(15))]];
    [kevView addSubview:bogimg1];
    bogimg1.whc_BottomSpace(0).whc_CenterX(0);
    
    UIView *voiceCetnView = [UIView new];
    voiceCetnView.tag = 213213;
    voiceCetnView.backgroundColor = kWhiteColor;
    [kevView addSubview:voiceCetnView];
    voiceCetnView.whc_BottomSpaceToView(0, bogimg1).whc_WidthEqualView(bogimg1).whc_CenterX(0);
    self.voiceLevView = kevView;
    
    
    [self.view addSubview:img1];
    [self.view addSubview:timeLab];
    [self.view addSubview:tipsLab];
    [self.view addSubview:centBtn];
    [self.view addSubview:but12];
    [self.view addSubview:but1];
    [self.view addSubview:kevView];

    img1.whc_CenterToView(CGPointZero, topview).whc_Size(kScaleWidth(59), kScaleWidth(82));
    
    kevView.whc_CenterX(0).whc_BottomSpaceEqualViewOffset(img1, kScaleWidth(27)).whc_Size(kScaleWidth(25), kScaleWidth(55));
    
    timeLab.whc_CenterX(0).whc_TopSpaceToView(8, topview);
    tipsLab.whc_CenterX(0).whc_TopSpaceToView(16, timeLab);
    centBtn.whc_CenterX(0).whc_BottomSpace(kScaleWidth(75)).whc_Width(kScaleWidth(88));
    but1.whc_SizeWH(kScaleWidth(66)).whc_RightSpaceToView(kScaleWidth(26), centBtn).whc_CenterYToView(0, centBtn);
    but12.whc_SizeEqualView(but1).whc_LeftSpaceToView(kScaleWidth(26), centBtn).whc_CenterYToView(0, centBtn);

    



    [centBtn addTarget:self action:@selector(touchCenter:) forControlEvents:UIControlEventTouchUpInside];
    [but1 addTarget:self action:@selector(touchLeft:) forControlEvents:UIControlEventTouchUpInside];
    [but12 addTarget:self action:@selector(touchRight:) forControlEvents:UIControlEventTouchUpInside];
    
}

- (void)touchCenter:(UIButton *)sender {
    if (self.qyParm_voiceStart) {
        self.qyParm_voiceStart(self.status == WVoiceRecodrNormal);
    }
    
    if (self.status == WVoiceRecodrNormal) {
        [self qyFunc_setRecordStatus:WVoiceRecodrRecording];
        [self qyFunc_startRecord];
    } else if (self.status == WVoiceRecodrRecording) {
        [self qyFunc_setRecordStatus:WVoiceRecodrEnd];
        [self qyFunc_endrecordStatus];
    } else if (self.status == WVoiceRecodrEnd || self.status == WVoiceRecodrHave) {
        [self qyFunc_setRecordStatus:WVoiceRecodrPlay];
        [self qyFunc_playRecordedVoice];
    }else if (self.status == WVoiceRecodrPlay){
        [self qyFunc_pause];
        if (self.haveVoice) {
            [self qyFunc_setRecordStatus:WVoiceRecodrHave];
        }else{
            [self qyFunc_setRecordStatus:WVoiceRecodrEnd];
        }
    }
}

- (void)touchLeft:(UIButton *)sender {
    if (self.status == WVoiceRecodrPlay) {
        [self touchCenter:self.qyParm_recrodButton];
    }
    [self qyFunc_setRecordStatus:WVoiceRecodrNormal];
}
- (void)touchRight:(UIButton *)sender {
    if (self.status == WVoiceRecodrPlay) {
        [self touchCenter:self.qyParm_recrodButton];
    }
    if (self.status == WVoiceRecodrEnd) {
        [self uploadVoice];
    }else{
        if (self.qyParm_voiceDeleteBlock) {
            self.qyParm_voiceDeleteBlock();
            return;
        }
        MJWeakSelf;
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确定要删除录音吗？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/profile/rmVoiceIntro") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

                if (weakSelf.qyParm_voiceSkillHandler) {
                    weakSelf.qyParm_voiceSkillHandler(@"", 0);

                }
                QYCLA_UserDetailModel *newDetailModel = [QYCLA_UserDefaults qyFunc_getUserDetailModel];
                newDetailModel.user_voice_intro = @"";

                newDetailModel.user_voice_intro_duration = @"0";

                [QYCLA_UserDefaults qyFunc_storeUserDetailModel:newDetailModel];

                [Toast showTipsViewWithString:@"删除成功"];
                weakSelf.qyParm_durationLabel.text = @"0s";

                weakSelf.duration = 0;
                weakSelf.haveVoice = false;
                [weakSelf qyFunc_setRecordStatus:WVoiceRecodrNormal];
            } qyFiaHandler:^(NSError * _Nonnull error) {
            } showLoading:true];
        }];
    }
}



- (void)qyFunc_setRecordStatus:(WVoiceRecodrStatus)status {
    NSString *imgName = @"" ;

    NSString *btnTitle = @"";


    self.status = status;
    self.voiceLevView.hidden = true;
    if (status == WVoiceRecodrNormal) {
        self.qyParm_durationLabel.hidden = true;
        self.qyParm_leftBtn.hidden = self.qyParm_rightBtn.hidden = YES;
        
        imgName = kHMD("icon_dianjilz");

        btnTitle = @"点击录制";
        
        if (self.type == YZEEditVoiceSignatureControllerTypeLsj)
            btnTitle = @"添加6s-15s的语音";
        
    } else if (status == WVoiceRecodrRecording) {
        self.voiceLevView.hidden = NO;
        self.qyParm_durationLabel.hidden = NO;
        self.qyParm_durationLabel.text = @"0s";

        self.duration = 0;
        
        imgName = kHMD("icon_dianjitz");

        btnTitle = @"点击停止";

    } else if (status == WVoiceRecodrEnd || status == WVoiceRecodrHave) {

        imgName = kHMD("icon_dianjishit");

        btnTitle = @"点击试听";

        if (status == WVoiceRecodrEnd) {
            self.qyParm_leftBtn.hidden = self.qyParm_rightBtn.hidden = false;

            self.qyParm_rightBtn.selected = false;
            
            
            
        }else{
            self.qyParm_leftBtn.hidden = true;
            self.qyParm_rightBtn.hidden = false;
            self.qyParm_rightBtn.selected = true;
        }
    }else if (status == WVoiceRecodrPlay){
        
        imgName = kHMD("icon_zantingbg");

        btnTitle = @"点击停止";

    }
    
    if (btnTitle.isNotBlank) {
        if (self.type == YZEEditVoiceSignatureControllerTypeSayhi || self.type == YZEEditVoiceSignatureControllerTypeLsj) {
            imgName = [imgName stringByAppendingString:@"2"];

        }
        [self.qyParm_recrodButton setTitle:btnTitle forState:UIControlStateNormal];
        [self.qyParm_recrodButton setImage:kIMAGEMake(imgName) forState:UIControlStateNormal];
    }
}


- (void)qyFunc_startRecord {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }

    [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
    NSString *qyParm_localPath = [QYCLA_CZHFileManager czh_filePath];
    self.qyParm_localPath = qyParm_localPath;
    kLog(@"开始录音---%@---", self.qyParm_localPath);
    [[QYCLA_CZHRecordTool shareInstance] czh_beginRecordWithRecordPath:qyParm_localPath];
    self.recordTimer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(qyFunc_timeAction) repeats:true];
    
    self.qyParm_levelTimer = [CADisplayLink displayLinkWithTarget:self selector:@selector(updateMeter)];
    [self.qyParm_levelTimer addToRunLoop:[NSRunLoop currentRunLoop] forMode:NSRunLoopCommonModes];
}

- (void)updateMeter {

    if (![self.voiceLevView viewWithTag:213213]) {
        return;
    }
    CGFloat level = [[QYCLA_CZHRecordTool shareInstance] czh_updateLevels];

    [self.voiceLevView viewWithTag:213213].whc_Height(kScaleWidth(40 * level));

}


- (void)qyFunc_timeAction {
    self.duration += 1.0;
    
    if (self.type == YZEEditVoiceSignatureControllerTypeLsj) {
        [self.qyParm_recrodButton setTitle:[NSString stringWithFormat:@"点击结束录制(%.0fs)",self.duration] forState:UIControlStateNormal];
        if (self.duration >= 15) {
            [Toast showTipsViewWithString:@"录制时间超过最大时间"];
            [self qyFunc_endrecordStatus];
        }
        return;
    }
    
    self.qyParm_durationLabel.text = [NSString stringWithFormat:@"%.0fs",self.duration];
    if (self.duration >= 30) {
        [Toast showTipsViewWithString:@"录制时间超过最大时间"];
        [self qyFunc_endrecordStatus];
    }
}

- (void)qyFunc_endrecordStatus {
    [[QYCLA_CZHRecordTool shareInstance] czh_endRecord];
    
    [self qyFunc_cancleTimer];
    kLog(@"---录制时间%ld---%f",(long)self.duration);
    if (self.duration < 6) {
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"录制时间小于%d秒", 6]];
        [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
        [self qyFunc_setRecordStatus:WVoiceRecodrNormal];
        return;
    } else {
        [self qyFunc_setRecordStatus:WVoiceRecodrEnd];
    }
}

- (void)qyFunc_cancleTimer {
    if (self.recordTimer != nil) {
        [self.recordTimer invalidate];
        self.recordTimer = nil;
    }
    if (self.qyParm_levelTimer != nil) {
        [self.qyParm_levelTimer invalidate];
        self.qyParm_levelTimer = nil;
    }
}

- (void)qyFunc_playRecordedVoice {
    MJWeakSelf
    if (self.haveVoice && self.voiceurl.isNotBlank) {
        [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:self.voiceurl qyParm_startPlayingHandler:^{
            [weakSelf showCircle:false];
        } qyParm_finishPlayingHandler:^{
            [weakSelf touchCenter:weakSelf.qyParm_recrodButton];
        }];
    }else{
        [QYCLA_CZHAvRelationTool czh_playAudioWithLocalPath:self.qyParm_localPath qyParm_startPlayingHandler:^{
            [weakSelf showCircle:true];
        }qyParm_finishPlayingHandler:^{
            [weakSelf touchCenter:weakSelf.qyParm_recrodButton];
        }];
    }
}
- (void)showCircle:(BOOL)isLocal {
    if (isLocal) {
        self.qyParm_circleView.qyParm_totalSecond = self.duration;
    }else{
        self.qyParm_circleView.qyParm_totalSecond = self.voicedur.integerValue;
    }
    self.qyParm_continueTime = self.qyParm_circleView.qyParm_totalSecond;
    self.qyParm_circleView.second = self.qyParm_circleView.qyParm_totalSecond;
    self.recordTimer = [YYTimer timerWithTimeInterval:0.02 target:self selector:@selector(qyFunc_timeAction2) repeats:true];
    self.qyParm_circleView.hidden = false;
}

- (void)qyFunc_pause {
    [self qyFunc_cancleTimer];
    self.qyParm_circleView.hidden = true;
    [[QYCLA_CZHAudioPlayer shareInstance] czh_stopCurrentAudio];
}

- (void)qyFunc_timeAction2 {
    self.qyParm_continueTime -= 0.02;
    self.qyParm_circleView.second = self.qyParm_continueTime;
    if (self.qyParm_continueTime <= 0) {
        [self qyFunc_cancleTimer];
    }
}


- (void)uploadVoice {
    if (self.type == YZEEditVoiceSignatureControllerTypeLsj) {
        if (self.canUpload && !self.canUpload()) {
            return;
        }
    }
    if (self.qyParm_localPath.isNotBlank && self.duration > 0) {
        NSString *amrFilePath = [QYCLA_CZHFileManager czh_convertWavtoAMRWithVoiceFilePath:self.qyParm_localPath];
        [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:amrFilePath type:CZHUploadFileAudio qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
            if (self.qyParm_voiceSkillHandler) {
                self.qyParm_voiceSkillHandler(qyParm_urlString, self.duration);
            }
            if (self.type == YZEEditVoiceSignatureControllerTypeLsj) {
                return;
            }
            if (self.type == YZEEditVoiceSignatureControllerTypeSayhi) {
                [self dismissViewControllerAnimated:true completion:nil];
                return;
            }
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[kHMD("user_voice_intro")] = qyParm_urlString;
            
            parameters[kHMD("user_voice_intro_duration")] = [NSString stringWithFormat:kHMD("%.0f"), self.duration];

            
            [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
                self.qyParm_durationLabel.text = [NSString stringWithFormat:@"%@s",parameters[kHMD("user_voice_intro_duration")]];
                self.haveVoice = true;
                [self qyFunc_setRecordStatus:WVoiceRecodrHave];
            }];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        } progressHandler:^(CGFloat progress) {
        } showLoading:YES];
    } else {
        [Toast showTipsViewWithString:@"请重新录制"];
    }
}


- (void)dealloc {
    [self qyFunc_pause];
}

- (QYCLA_ProgressCircleView *)qyParm_circleView{
    if (!_qyParm_circleView) {
        QYCLA_ProgressCircleView *qyParm_circleView = [[QYCLA_ProgressCircleView alloc] initWithFrame:CGRectZero];
        qyParm_circleView.userInteractionEnabled = NO;
        qyParm_circleView.needShowCenterLabel = NO;
        qyParm_circleView.qyParm_arcUnfinishColor = [UIColor clearColor];
        qyParm_circleView.qyParm_arcBackColor = [UIColor clearColor];
        qyParm_circleView.qyParm_baseColor = kThemeColor;
        qyParm_circleView.qyParm_isStartDisplay = YES;
        qyParm_circleView.lineCapStyle = kCGLineCapRound;
        qyParm_circleView.qyParm_totalSecond = 1;
        qyParm_circleView.second = 1;

        _qyParm_circleView = qyParm_circleView;
    }
    return _qyParm_circleView;
}



- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [self qyFunc_cancleTimer];
    [[QYCLA_CZHRecordTool shareInstance] czh_deleteRecord];
}



- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(280));
}

- (BOOL)shouldAnimatePresentingVC {
    return YES;
}

- (BOOL)showDragIndicator {
    return NO;
}

- (NSTimeInterval)transitionDuration {
    return 1.0;
}

- (CGFloat)springDamping {
    return 1;
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    
    return false;
    CGPoint loc = [panGestureRecognizer locationInView:self.view];
    return !CGRectContainsPoint(self.view.frame, loc);
}


@end
