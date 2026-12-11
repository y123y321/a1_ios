
#import "QYCLA_VoiceCardPublishController.h"
#import "QYCLA_VoiceCardRecordModel.h"
#import "QYCLA_VoiceCardRecordSampleView.h"
#import "QYCLA_VoiceCardRecordTopicView.h"
#import "QYCLA_VoiceCardRecordingView.h"
#import "QYCLA_VoiceCardRecordCompleteView.h"
#import "QYCLA_CZHUploadFileTool.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_VoiceCardPublishSuccessController.h"
#import "UIViewController+Extension.h"
#import "QYCLA_Loading.h"
@interface QYCLA_VoiceCardPublishController ()<YZEVoiceCardRecordSampleViewDelegate, YZEVoiceCardRecordTopicViewDelegate, YZEVoiceCardRecordingViewDelegate, YZEVoiceCardRecordCompleteViewDelegate>
@property (nonatomic, weak) UIImageView *qyParm_wholeBackgroud;
@property (nonatomic, weak) QYCLA_VoiceCardRecordSampleView *qyParm_sampleView;
@property (nonatomic, weak) QYCLA_VoiceCardRecordTopicView *qyParm_topicView;
@property (nonatomic, weak) QYCLA_VoiceCardRecordingView *qyParm_recordingView;
@property (nonatomic, weak) QYCLA_VoiceCardRecordCompleteView *qyParm_completeView;
@property (nonatomic, copy) NSString *qyParm_recordPath;
@property (nonatomic, assign) double qyParm_recordDuration;
@property (nonatomic, copy) NSString *qyParm_voice_word_id;
@property (nonatomic, copy) NSString *qyParm_topic_id;



@property(nonatomic, weak) CAEmitterLayer *qyParm_emitterLayer;
@end

@implementation QYCLA_VoiceCardPublishController

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("look_friend_I_also_send");

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"心情";
    
    [self qyFunc_getData];
    
    [self qyFunc_setUpView];
    
    
}

- (void)qyFunc_setUpView {


    UIImageView *qyParm_wholeBackgroud = [[UIImageView alloc] init];
    qyParm_wholeBackgroud.image = [kHMD("voice_card_publish_background") qyFunc_defaultCapInsetsResizableImage];

    [self.view addSubview:qyParm_wholeBackgroud];
    self.qyParm_wholeBackgroud = qyParm_wholeBackgroud;
    
    QYCLA_VoiceCardRecordSampleView *qyParm_sampleView = [[QYCLA_VoiceCardRecordSampleView alloc] init];
    qyParm_sampleView.delegate = self;
    [self.view addSubview:qyParm_sampleView];
    self.qyParm_sampleView = qyParm_sampleView;
    
    QYCLA_VoiceCardRecordTopicView *qyParm_topicView = [[QYCLA_VoiceCardRecordTopicView alloc] init];
    qyParm_topicView.delegate = self;
    [self.view addSubview:qyParm_topicView];
    self.qyParm_topicView = qyParm_topicView;
    
    QYCLA_VoiceCardRecordingView *qyParm_recordingView = [[QYCLA_VoiceCardRecordingView alloc] init];
    qyParm_recordingView.delegate = self;
    qyParm_recordingView.hidden = NO;
    [self.view addSubview:qyParm_recordingView];
    self.qyParm_recordingView = qyParm_recordingView;
    
    QYCLA_VoiceCardRecordCompleteView *qyParm_completeView = [[QYCLA_VoiceCardRecordCompleteView alloc] init];
    qyParm_completeView.delegate = self;
    qyParm_completeView.hidden = YES;
    [self.view addSubview:qyParm_completeView];
    self.qyParm_completeView = qyParm_completeView;
    
    
    self.qyParm_emitterLayer.hidden = NO;
}

- (void)qyFunc_getData {
    

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/voice/addInfo") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        QYCLA_VoiceCardRecordModel *model = [QYCLA_VoiceCardRecordModel qyFunc_modelWithJson:data];
        
        [self.qyParm_sampleView qyFunc_setViewDataWithModel:model];
        
        [self.qyParm_topicView qyFunc_setViewDataWithModel:model];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


- (void)qyFunc_sampleViewDidSelectVoiceWordId:(NSString *)qyParm_voice_word_id {
    
    self.qyParm_voice_word_id = qyParm_voice_word_id;
    
    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
}



- (void)qyFunc_topicViewDidSelectTopicId:(NSString *)qyParm_topic_id{
    
    self.qyParm_topic_id = qyParm_topic_id;

}


- (void)qyFunc_didSrartRecordWithVoiceRecordView:(QYCLA_VoiceCardRecordingView *)qyParm_voiceRecordView {
    [self.qyParm_sampleView qyFunc_changeButtonShowStatus:NO];
}

- (void)qyFunc_voiceRecordViewDidEndRecordWithPath:(NSString *)qyParm_recordPath qyParm_recordDuration:(double)qyParm_recordDuration {
    
    [self.qyParm_sampleView qyFunc_changeButtonShowStatus:YES];
    
    self.qyParm_recordPath = self.qyParm_completeView.qyParm_recordPath = qyParm_recordPath;
    self.qyParm_recordDuration = qyParm_recordDuration;
    
    self.qyParm_completeView.hidden = NO;
    self.qyParm_recordingView.hidden = YES;
    
    kLog(@"---didEndRecordWithPath=%@---%0.f", qyParm_recordPath, qyParm_recordDuration);
    
}

- (void)qyFunc_didTouchRetryWithRecordCompleteView:(QYCLA_VoiceCardRecordCompleteView *)recordCompleteView {
    
    [QYCLA_CZHFileManager czh_removeFile:self.qyParm_recordPath];
    
    self.qyParm_completeView.hidden = YES;
    self.qyParm_recordPath = self.qyParm_completeView.qyParm_recordPath = @"";




    self.qyParm_recordDuration = 0;
    
    self.qyParm_recordingView.hidden = NO;
    
}

- (void)qyFunc_didTouchSubmitWithRecordCompleteView:(QYCLA_VoiceCardRecordCompleteView *)recordCompleteView {
    
    if (self.qyParm_recordPath.isNotBlank && self.qyParm_recordDuration > 0) {
        
        NSString *amrFilePath = [QYCLA_CZHFileManager czh_convertWavtoAMRWithVoiceFilePath:self.qyParm_recordPath];
        [[QYCLA_Loading shareInstance] qyFunc_showLoading];
        [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:amrFilePath type:CZHUploadFileAudio qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
            
            
            
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[kHMD("voice_url")] = qyParm_urlString;

            parameters[kHMD("voice_duration")] = [NSString stringWithFormat:kHMD("%.0f"), self.qyParm_recordDuration];



            parameters[kHMD("voice_word_id")] = self.qyParm_voice_word_id;

            
            if (self.qyParm_topic_id.isNotBlank) {
                parameters[kHMD("topic_id")] = self.qyParm_topic_id;

            }

            [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/voice/add") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

                
                
                QYCLA_VoiceCardPublishSuccessController *success = [[QYCLA_VoiceCardPublishSuccessController alloc] init];
                [self.navigationController pushViewController:success animated:YES];
                
                if (self.qyParm_publishSuccessHandler) {
                    self.qyParm_publishSuccessHandler();
                }
                
                [self qyFunc_removeViewControllerFromNavigationController:@[self]];
                
               [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
            } qyFiaHandler:^(NSError * _Nonnull error) {
                [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
            } showLoading:NO];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        } progressHandler:^(CGFloat progress) {
            
        } showLoading:true];
        
    } else {
        [Toast showTipsViewWithString:@"请重新录制"];
    }
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.qyParm_wholeBackgroud.frame = self.view.bounds;

    self.qyParm_sampleView.width = kScaleWidth(300);
    self.qyParm_sampleView.left = (self.view.width - self.qyParm_sampleView.width) * 0.5;
    self.qyParm_sampleView.top = kScaleWidth(22);
 
    
    CGFloat topicViewX = self.qyParm_sampleView.left;
    CGFloat topicViewY = self.qyParm_sampleView.bottom + kScaleWidth(10);
    CGFloat topicViewW = self.qyParm_sampleView.width;
    CGFloat topicViewH = self.view.height - topicViewY;
    self.qyParm_topicView.frame = CGRectMake(topicViewX, topicViewY, topicViewW, topicViewH);
    
    
    CGFloat voiceRecordViewH = kScaleWidth(184);
    CGFloat voiceRecordViewX = 0;
    CGFloat voiceRecordViewY = self.view.height - voiceRecordViewH - kSafeAreaBottomHeight;
    CGFloat voiceRecordViewW = self.view.width;
    self.qyParm_recordingView.frame = CGRectMake(voiceRecordViewX, voiceRecordViewY, voiceRecordViewW, voiceRecordViewH);
    
    self.qyParm_completeView.frame = self.qyParm_recordingView.frame;
}








- (void)dealloc {
    kLog(@"---%@销毁了", self);
}

@end
