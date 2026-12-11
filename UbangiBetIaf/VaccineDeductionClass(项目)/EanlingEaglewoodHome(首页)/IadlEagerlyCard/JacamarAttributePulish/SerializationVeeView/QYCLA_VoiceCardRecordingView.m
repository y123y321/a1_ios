
#import "QYCLA_VoiceCardRecordingView.h"
#import "QYCLA_RippleView.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHRecordTool.h"
#import "QYCLA_CZHAvRelationTool.h"
@interface QYCLA_VoiceCardRecordingView ()
@property (nonatomic, weak) QYCLA_RippleView *qyParm_rippleView;
@property (nonatomic, weak) UIButton *qyParm_recrodButton;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_durationLabel;
@property (nonatomic, assign) YZEVoiceCardRecordStatus status;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, copy) NSString *qyParm_localPath;
@property (nonatomic, assign) CGFloat duration;
@end

@implementation QYCLA_VoiceCardRecordingView

- (instancetype)init {
    
    if (self = [super init]) {

        
        [self qyFunc_setUpView];
        
        [self qyFunc_setRecordStatus:YZEVoiceCardRecordNormal];
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    QYCLA_RippleView *qyParm_rippleView = [[QYCLA_RippleView alloc] init];
    qyParm_rippleView.qyParm_buttonWithAndHeight = kScaleWidth(69);
    qyParm_rippleView.qyParm_spreadWidth = kScaleWidth(20);
    qyParm_rippleView.strokeColor = kColor(0x33CCFF);
    [self addSubview:qyParm_rippleView];
    self.qyParm_rippleView = qyParm_rippleView;
    
    
    UIButton *qyParm_recrodButton = [[UIButton alloc] init];
    [qyParm_recrodButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_card_publish_record")] forState:UIControlStateNormal];

    [qyParm_recrodButton addTarget:self action:@selector(qyFunc_recordStatus) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_recrodButton];
    self.qyParm_recrodButton = qyParm_recrodButton;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kColor(0xffffff);
    titleLabel.font = kGlobelRegularFont(12);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_durationLabel = [[UILabel alloc] init];
    qyParm_durationLabel.textColor = kColor(0xffffff);
    qyParm_durationLabel.font = kGlobelMediumFont(14);
    qyParm_durationLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_durationLabel];
    self.qyParm_durationLabel = qyParm_durationLabel;
}

- (void)qyFunc_setRecordStatus:(YZEVoiceCardRecordStatus)status {
    
    self.status = status;
    
    if (status == YZEVoiceCardRecordNormal) {
        
        self.qyParm_durationLabel.hidden = YES;
        self.titleLabel.text = @"点击录制";
        
    } else if (status == YZEVoiceCardRecordRecording) {
        
        self.qyParm_durationLabel.hidden = NO;
        self.titleLabel.text = @"点击结束录制";
        self.qyParm_durationLabel.text = @"0″";




        
    } else if (status == YZEVoiceCardRecordEnd) {
        
        double duration = [QYCLA_CZHAvRelationTool czh_getLocalAvTimeWithLocalPath:self.qyParm_localPath];
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_voiceRecordViewDidEndRecordWithPath:qyParm_recordDuration:)]) {
            [self.delegate qyFunc_voiceRecordViewDidEndRecordWithPath:self.qyParm_localPath qyParm_recordDuration:duration];
        }
        
        [self qyFunc_setRecordStatus:YZEVoiceCardRecordNormal];
        
    }
}


- (void)qyFunc_recordStatus {
    
    if (self.status == YZEVoiceCardRecordNormal) {
        
        [self qyFunc_setRecordStatus:YZEVoiceCardRecordRecording];
        
        [self.qyParm_rippleView showWithRippleType:WTRippleTypeCircle];
        
        [self qyFunc_startRecord];
        
    } else if (self.status == YZEVoiceCardRecordRecording) {
        [self qyFunc_endRecoed];
        
        [self.qyParm_rippleView qyFunc_hideAnimation];
    }
}


- (void)qyFunc_startRecord {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    self.duration = 0;
    
    [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
    
    NSString *qyParm_localPath = [QYCLA_CZHFileManager czh_filePath];
    
    self.qyParm_localPath = qyParm_localPath;
    
    kLog(@"开始录音---%@---", self.qyParm_localPath);
    
    [[QYCLA_CZHRecordTool shareInstance] czh_beginRecordWithRecordPath:qyParm_localPath];
    
    [self qyFunc_startTimeCountDown];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didSrartRecordWithVoiceRecordView:)]) {
        [self.delegate qyFunc_didSrartRecordWithVoiceRecordView:self];
    }
    
}

- (void)qyFunc_startTimeCountDown {
    
    self.timer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(qyFunc_timeAction) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    
}

- (void)qyFunc_timeAction {
    
    self.duration += 1.0;
    self.qyParm_durationLabel.text = [NSString stringWithFormat:
                                      @"%.0f″",self.duration];
    
    if (self.duration >= RECORD_MAX_TIME) {
        [Toast showTipsViewWithString:@"录制时间超过最大时间"];
        [self qyFunc_recordStatus];
    }
    
    
}

- (void)qyFunc_endRecoed {
    
    [[QYCLA_CZHRecordTool shareInstance] czh_endRecord]; 
    
    [self qyFunc_cancleTimer];
    
    
    kLog(@"---录制时间%ld---%f",(long)self.duration);
    if (self.duration < RECORD_MIN_TIME) {
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"录制时间小于%d秒", RECORD_MIN_TIME]];
        [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
        
        [self qyFunc_setRecordStatus:YZEVoiceCardRecordNormal];
        
        return;
    } else {
        
        [self qyFunc_setRecordStatus:YZEVoiceCardRecordEnd];
    }
    
}


- (void)qyFunc_cancleTimer {
    
    if (self.timer != nil) {
        [self.timer invalidate];
        self.timer = nil;
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat recrodButtonW = kScaleWidth(69);
    CGFloat recrodButtonH = kScaleWidth(69);
    CGFloat recrodButtonX = (self.width - recrodButtonW) * 0.5;
    CGFloat recrodButtonY = self.height - kScaleWidth(67) - recrodButtonH;
    self.qyParm_recrodButton.frame = CGRectMake(recrodButtonX, recrodButtonY, recrodButtonW, recrodButtonH);
    
    
    CGFloat rippleViewW = kScaleWidth(100);
    CGFloat rippleViewH = kScaleWidth(100);
    CGFloat rippleViewX = (self.width - rippleViewW) * 0.5;
    CGFloat rippleViewY = recrodButtonY - (rippleViewH - recrodButtonH) * 0.5;
    self.qyParm_rippleView.frame = CGRectMake(rippleViewX, rippleViewY, rippleViewW, rippleViewH);
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.qyParm_recrodButton.bottom + kScaleWidth(24);
    CGFloat titleLabelW = self.width;
    CGFloat titleLabelH = kScaleWidth(16);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat durationLabelH = kScaleWidth(18);
    CGFloat durationLabelX = 0;
    CGFloat durationLabelY = self.qyParm_recrodButton.top - durationLabelH - kScaleWidth(15);
    CGFloat durationLabelW = self.width;
    self.qyParm_durationLabel.frame = CGRectMake(durationLabelX, durationLabelY, durationLabelW, durationLabelH);
    
}

@end
