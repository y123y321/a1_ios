
#import "QYCLA_VoiceCardRecordCompleteView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"

@interface QYCLA_VoiceCardRecordCompleteView ()


@property (nonatomic, weak) QYCLA_CustomButton *qyParm_retryButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_playButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_submitButton;

@end

@implementation QYCLA_VoiceCardRecordCompleteView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
   
    
    QYCLA_CustomButton *qyParm_retryButton = [[QYCLA_CustomButton alloc] init];
    qyParm_retryButton.qyParm_customType = YZECustomTypeTitleBottomImageTopTop;
    qyParm_retryButton.margin = kScaleWidth(17);
    qyParm_retryButton.start = 0;
    [qyParm_retryButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_card_publish_reset")] forState:UIControlStateNormal];

    [qyParm_retryButton setTitle:@"重录" forState:UIControlStateNormal];
    [qyParm_retryButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_retryButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_retryButton addTarget:self action:@selector(qyFunc_touchRetry) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_retryButton];
    self.qyParm_retryButton = qyParm_retryButton;
    
    
    QYCLA_CustomButton *qyParm_playButton = [[QYCLA_CustomButton alloc] init];
    qyParm_playButton.qyParm_customType = YZECustomTypeTitleBottomImageTopTop;
    qyParm_playButton.margin = kScaleWidth(24);
    qyParm_playButton.start = 0;
    [qyParm_playButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_card_publish_play")] forState:UIControlStateNormal];

    [qyParm_playButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_card_publish_stop")] forState:UIControlStateSelected];

    [qyParm_playButton setTitle:@"试听" forState:UIControlStateNormal];
    [qyParm_playButton setTitle:@"停止" forState:UIControlStateSelected];
    [qyParm_playButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_playButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_playButton addTarget:self action:@selector(qyFunc_touchPlay) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_playButton];
    self.qyParm_playButton = qyParm_playButton;
    
    
    QYCLA_CustomButton *qyParm_submitButton = [[QYCLA_CustomButton alloc] init];
    qyParm_submitButton.qyParm_customType = YZECustomTypeTitleBottomImageTopTop;
    qyParm_submitButton.margin = kScaleWidth(17);
    qyParm_submitButton.start = 0;
    [qyParm_submitButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_card_publish_publish")] forState:UIControlStateNormal];

    [qyParm_submitButton setTitle:@"提交" forState:UIControlStateNormal];
    [qyParm_submitButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_submitButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_submitButton addTarget:self action:@selector(qyFunc_touchSubmit) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_submitButton];
    self.qyParm_submitButton = qyParm_submitButton;
}
- (void)qyFunc_touchRetry {
    
    
    [self qyFunc_pause];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchRetryWithRecordCompleteView:)]) {
        [self.delegate qyFunc_didTouchRetryWithRecordCompleteView:self];
    }
    
    
}
- (void)qyFunc_touchSubmit {
    
    [self qyFunc_pause];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchSubmitWithRecordCompleteView:)]) {
        [self.delegate qyFunc_didTouchSubmitWithRecordCompleteView:self];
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
    
    
    CGFloat playButtonW = kScaleWidth(69);
    CGFloat playButtonX = (self.width - playButtonW) * 0.5;
    CGFloat playButtonH = kScaleWidth(120);
    CGFloat playButtonY = kScaleWidth(48);
    self.qyParm_playButton.frame = CGRectMake(playButtonX, playButtonY, playButtonW, playButtonH);
   
    CGFloat retryButtonH = kScaleWidth(100);
    CGFloat retryButtonX = kScaleWidth(38);
    CGFloat retryButtonY = kScaleWidth(58);
    CGFloat retryButtonW = kScaleWidth(50);
    self.qyParm_retryButton.frame = CGRectMake(retryButtonX, retryButtonY, retryButtonW, retryButtonH);
    
    
    
    CGFloat submitButtonW = retryButtonW;
    CGFloat submitButtonH = retryButtonH;
    CGFloat submitButtonX = self.width - submitButtonW - retryButtonX;
    CGFloat submitButtonY = retryButtonY;
    self.qyParm_submitButton.frame = CGRectMake(submitButtonX, submitButtonY, submitButtonW, submitButtonH);
}

@end
