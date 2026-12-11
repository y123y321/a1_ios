
#import "QYCLA_VoiceRecordCompleteView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"

@interface QYCLA_VoiceRecordCompleteView ()

@property (nonatomic, weak) QYCLA_CustomButton *qyParm_retryButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_playButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_submitButton;

@end

@implementation QYCLA_VoiceRecordCompleteView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_completeImageView = [[UIImageView alloc] init];
    qyParm_completeImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_signature_record_success")];

    [self addSubview:qyParm_completeImageView];
    self.qyParm_completeImageView = qyParm_completeImageView;
    
    UILabel *qyParm_completeLabel = [[UILabel alloc] init];
    qyParm_completeLabel.text = @"录制完成";
    qyParm_completeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_completeLabel.font = kGlobelRegularFont(14);
    qyParm_completeLabel.textColor = kTitleColor222;
    [self addSubview:qyParm_completeLabel];
    self.qyParm_completeLabel = qyParm_completeLabel;
    
    
    QYCLA_CustomButton *qyParm_retryButton = [[QYCLA_CustomButton alloc] init];
    qyParm_retryButton.qyParm_customType = YZECustomTypeTitleBottomImageTopCenter;
    qyParm_retryButton.margin = kScaleWidth(15);
    [qyParm_retryButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_signature_retry")] forState:UIControlStateNormal];

    [qyParm_retryButton setTitle:@"重录" forState:UIControlStateNormal];
    [qyParm_retryButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_retryButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_retryButton addTarget:self action:@selector(qyFunc_touchRetry) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_retryButton];
    self.qyParm_retryButton = qyParm_retryButton;
    
    
    QYCLA_CustomButton *qyParm_playButton = [[QYCLA_CustomButton alloc] init];
    qyParm_playButton.qyParm_customType = YZECustomTypeTitleBottomImageTopCenter;
    qyParm_playButton.margin = kScaleWidth(15);
    [qyParm_playButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_signature_play")] forState:UIControlStateNormal];

    [qyParm_playButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_signature_pause")] forState:UIControlStateSelected];

    [qyParm_playButton setTitle:@"试听" forState:UIControlStateNormal];
    [qyParm_playButton setTitle:@"停止" forState:UIControlStateSelected];
    [qyParm_playButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_playButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_playButton addTarget:self action:@selector(qyFunc_touchPlay) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_playButton];
    self.qyParm_playButton = qyParm_playButton;
    
    
    QYCLA_CustomButton *qyParm_submitButton = [[QYCLA_CustomButton alloc] init];
    qyParm_submitButton.qyParm_customType = YZECustomTypeTitleBottomImageTopCenter;
    qyParm_submitButton.margin = kScaleWidth(15);
    [qyParm_submitButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_signature_submit")] forState:UIControlStateNormal];

    [qyParm_submitButton setTitle:@"提交" forState:UIControlStateNormal];
    [qyParm_submitButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_submitButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_submitButton addTarget:self action:@selector(qyFunc_touchSubmit) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_submitButton];
    self.qyParm_submitButton = qyParm_submitButton;
}
- (void)qyFunc_touchRetry {
   

    [self qyFunc_pause];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchRetryWithVoiceCompleteView:)]) {
        [self.delegate qyFunc_didTouchRetryWithVoiceCompleteView:self];
    }
    

}
- (void)qyFunc_touchSubmit {
    
    [self qyFunc_pause];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchSubmitWithVoiceCompleteView:)]) {
        [self.delegate qyFunc_didTouchSubmitWithVoiceCompleteView:self];
    }
    
}

- (void)qyFunc_touchPlay {
    if (self.qyParm_playButton.selected == NO) {
        [self qyFunc_playRecordedVoice];
    } else {
        [self qyFunc_pause];
    }
    self.qyParm_playButton.selected = !self.qyParm_playButton.selected;
}

- (void)qyFunc_playRecordedVoice {
    
    kWeakObj(self);
    [QYCLA_CZHAvRelationTool czh_playAudioWithLocalPath:self.qyParm_recordPath qyParm_finishPlayingHandler:^{
        kStrongObj(self);
        [self qyFunc_touchPlay];
    }];
}

- (void)qyFunc_pause {
    
    [[QYCLA_CZHAudioPlayer shareInstance] czh_stopCurrentAudio];
    
}

- (void)dealloc {
    [self qyFunc_pause];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat completeImageViewW = kScaleWidth(79);
    CGFloat completeImageViewH = kScaleWidth(78);
    CGFloat completeImageViewX = (self.width - completeImageViewW) * 0.5;
    CGFloat completeImageViewY = kScaleWidth(50);
    self.qyParm_completeImageView.frame = CGRectMake(completeImageViewX, completeImageViewY, completeImageViewW, completeImageViewH);
    
    
    CGFloat completeLabelX = 0;
    CGFloat completeLabelY = self.qyParm_completeImageView.bottom + kScaleWidth(23);
    CGFloat completeLabelW = self.width;
    CGFloat completeLabelH = kScaleWidth(17);
    self.qyParm_completeLabel.frame = CGRectMake(completeLabelX, completeLabelY, completeLabelW, completeLabelH);
    
    CGFloat retryButtonW = kScaleWidth(80);
    CGFloat retryButtonH = kScaleWidth(100);
    
    CGFloat retryButtonX = kScaleWidth(45);
    CGFloat retryButtonY = self.height - retryButtonH - kScaleWidth(57) - kSafeAreaBottomHeight;
    self.qyParm_retryButton.frame = CGRectMake(retryButtonX, retryButtonY, retryButtonW, retryButtonH);
    
//    CGFloat playButtonW = kScaleWidth(58);                                                                                                                                              eWidth(120);
    CGFloat playButtonW = retryButtonW;
    CGFloat playButtonH = retryButtonH;

    CGFloat playButtonX = (self.width - playButtonW) * 0.5;
    CGFloat playButtonY = retryButtonY; //self.height - playButtonH - kScaleWidth(47) - kSafeAreaBottomHeight;
    self.qyParm_playButton.frame = CGRectMake(playButtonX, playButtonY, playButtonW, playButtonH);
    
    CGFloat submitButtonW = retryButtonW;
    CGFloat submitButtonH = retryButtonH;
    CGFloat submitButtonX = self.width - submitButtonW - retryButtonX;
    CGFloat submitButtonY = retryButtonY;
    self.qyParm_submitButton.frame = CGRectMake(submitButtonX, submitButtonY, submitButtonW, submitButtonH);
}

@end
