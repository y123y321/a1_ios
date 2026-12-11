
#import "QYCLA_EditVoiceSignatureController.h"
#import "QYCLA_VoiceWordView.h"
#import "QYCLA_VoiceRecordView.h"
#import "QYCLA_VoiceRecordCompleteView.h"
#import "QYCLA_CZHUploadFileTool.h"
#import "QYCLA_CZHFileManager.h"

#import "WHC_AutoLayout.h"

#import "HWPanModal.h"


@interface QYCLA_EditVoiceSignatureController ()<YZEVoiceRecordViewDelegate, YZEVoiceRecordCompleteViewDelegate>

@property (nonatomic, weak) QYCLA_VoiceWordView *qyParm_voiceWordView;
@property (nonatomic, weak) QYCLA_VoiceRecordView *qyParm_voiceRecordView;
@property (nonatomic, weak) QYCLA_VoiceRecordCompleteView *qyParm_voiceCompleteView;
@property (nonatomic, copy) NSString *qyParm_recordPath;
@property (nonatomic, assign) double qyParm_recordDuration;

@end

@implementation QYCLA_EditVoiceSignatureController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    [self qyFunc_setUpView];
}


- (void)qyFunc_setUpView {
    
    QYCLA_VoiceWordView *qyParm_voiceWordView = [[QYCLA_VoiceWordView alloc] init];
    [self.view addSubview:qyParm_voiceWordView];
    self.qyParm_voiceWordView = qyParm_voiceWordView;
    
    
    QYCLA_VoiceRecordView *qyParm_voiceRecordView = [[QYCLA_VoiceRecordView alloc] init];
    qyParm_voiceRecordView.delegate = self;
    [self.view addSubview:qyParm_voiceRecordView];
    self.qyParm_voiceRecordView = qyParm_voiceRecordView;
    
    
    QYCLA_VoiceRecordCompleteView *qyParm_voiceCompleteView = [[QYCLA_VoiceRecordCompleteView alloc] init];
    qyParm_voiceCompleteView.delegate = self;
    qyParm_voiceCompleteView.hidden = YES;
    [self.view addSubview:qyParm_voiceCompleteView];
    self.qyParm_voiceCompleteView = qyParm_voiceCompleteView;
    
    
    if (self.type == YZEEditVoiceSignatureControllerTypeSayhi) {
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textColor = kTitleColor222;
        titleLabel.font = kGlobelRegularFont(16);
        titleLabel.textAlignment = NSTextAlignmentCenter;
        [self.view addSubview:titleLabel];
        titleLabel.text = @"添加语音";
        
        UIButton *qyParm_closeButton = [[UIButton alloc] init];
        [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];
        [qyParm_closeButton addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [self dismissViewControllerAnimated:true completion:^{
            }];
        }];
        [self.view addSubview:qyParm_closeButton];
        
        qyParm_voiceWordView.hidden = true;
        
        qyParm_closeButton.whc_RightSpace(kMargin16).whc_TopSpace(kMargin16);
        titleLabel.whc_CenterYToView(0, qyParm_closeButton).whc_CenterX(0);
        CGFloat voiceRecordViewH = kScaleWidth(220) + kSafeAreaBottomHeight;
        self.qyParm_voiceRecordView.whc_Height(voiceRecordViewH).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(kSafeAreaBottomHeight);
        [self.qyParm_voiceCompleteView whc_AutoSize:0 top:0 right:0 bottom:0];
        self.qyParm_voiceCompleteView.qyParm_completeImageView.hidden = true;
        self.qyParm_voiceCompleteView.qyParm_completeLabel.hidden = true;
        
        self.gk_navigationBar.hidden = true;
    }else{
        
        self.gk_navTitle = @"录制声音";
        self.qyParm_voiceWordView.whc_TopSpace(kNavigationBarHeight).whc_Height( kScaleWidth(231)).whc_LeftSpace(0).whc_RightSpace(0);
        CGFloat voiceRecordViewH = kScaleWidth(250) + kSafeAreaBottomHeight;
        self.qyParm_voiceRecordView.whc_Height(voiceRecordViewH).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(kSafeAreaBottomHeight);
        [self.qyParm_voiceCompleteView whc_AutoSize:0 top:0 right:0 bottom:0];
    }
    
}


- (void)qyFunc_voiceRecordViewDidEndRecordWithPath:(NSString *)qyParm_recordPath qyParm_recordDuration:(double)qyParm_recordDuration {
    
    self.qyParm_recordPath = self.qyParm_voiceCompleteView.qyParm_recordPath = qyParm_recordPath;
    self.qyParm_recordDuration = qyParm_recordDuration;
    
    self.qyParm_voiceCompleteView.hidden = NO;
    
    
    kLog(@"---didEndRecordWithPath=%@---%0.f", qyParm_recordPath, qyParm_recordDuration);
    
}
- (void)qyFunc_didTouchRetryWithVoiceCompleteView:(QYCLA_VoiceRecordCompleteView *)qyParm_voiceCompleteView {
    
    [QYCLA_CZHFileManager czh_removeFile:self.qyParm_recordPath];
    
    self.qyParm_voiceCompleteView.hidden = YES;
    self.qyParm_recordPath = self.qyParm_voiceCompleteView.qyParm_recordPath = @"";


    
    
    self.qyParm_recordDuration = 0;
    
}

- (void)qyFunc_didTouchSubmitWithVoiceCompleteView:(QYCLA_VoiceRecordCompleteView *)qyParm_voiceCompleteView {
    
    if (self.qyParm_recordPath.isNotBlank && self.qyParm_recordDuration > 0) {
        NSString *amrFilePath = [QYCLA_CZHFileManager czh_convertWavtoAMRWithVoiceFilePath:self.qyParm_recordPath];
        [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:amrFilePath type:CZHUploadFileAudio qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
            if (self.qyParm_voiceSkillHandler) {
                self.qyParm_voiceSkillHandler(qyParm_urlString, self.qyParm_recordDuration);
            }
            if (self.type == YZEEditVoiceSignatureControllerTypeSayhi) {
                [self dismissViewControllerAnimated:true completion:nil];
                return;
            }
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[kHMD("user_voice_intro")] = qyParm_urlString;
            
            parameters[kHMD("user_voice_intro_duration")] = [NSString stringWithFormat:kHMD("%.0f"), self.qyParm_recordDuration];

            
            [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
                if (self.qyParm_voiceSignatureHandler) {
                    self.qyParm_voiceSignatureHandler();
                }
                [self.navigationController popViewControllerAnimated:YES];
            }];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        } progressHandler:^(CGFloat progress) {
        } showLoading:YES];
    } else {
        [Toast showTipsViewWithString:@"请重新录制"];
    }
}




- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
}

- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
}


- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(260)+kSafeAreaBottomHeight);
}

- (BOOL)shouldAnimatePresentingVC {
    return YES;
}

- (BOOL)showDragIndicator {
    return NO;
}

//- (NSTimeInterval)transitionDuration {
//    return 1.0;
//}
//
//- (CGFloat)springDamping {
//    return 1;
//}


@end
