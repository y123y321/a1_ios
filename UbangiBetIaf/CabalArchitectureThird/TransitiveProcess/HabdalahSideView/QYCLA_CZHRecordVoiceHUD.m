


static NSInteger const maxRecordTime = 60;

#import "QYCLA_CZHRecordVoiceHUD.h"
#import "QYCLA_CZHRecordTool.h"

@interface QYCLA_CZHRecordVoiceHUD ()
@property (nonatomic, strong) CADisplayLink *qyParm_levelTimer;
@property (nonatomic,strong) NSTimer *qyParm_recordTimer;
@property (nonatomic, assign) NSInteger qyParm_recordTime;
@property (nonatomic, weak) UIView *qyParm_containView;
@property (nonatomic, weak) UIImageView *centerImageView;
@property (nonatomic, weak) UIImageView *qyParm_warningImageView;
@property (nonatomic, weak) UILabel *qyParm_describeLabel;
@property (nonatomic, weak) UILabel *qyParm_countDownLabel;
@property (nonatomic, assign) CZHRecordVoiceHUDType type;
@property (nonatomic, assign) CGFloat qyParm_durationTime;
@property (nonatomic, strong) dispatch_source_t timer;


@end

static QYCLA_CZHRecordVoiceHUD *_hud = nil;
@implementation QYCLA_CZHRecordVoiceHUD


+ (instancetype)shareInstance {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _hud = [[QYCLA_CZHRecordVoiceHUD alloc] init];
    });
    
    return _hud;
}

- (void)czh_shareVoiceHudWithType:(CZHRecordVoiceHUDType)type  {
  
    self.type = type;
    
    [self qyFunc_showView];
    
}

- (instancetype)init {
    if (self = [super init]) {
        
        [self czh_setView];
        
    }
    return self;
}

- (void)qyFunc_showView {
    
    if (self.qyParm_containView.alpha == 1) {
        return;
    }
    
    self.qyParm_containView.alpha = 0;
    
    [UIView animateWithDuration:0.2 animations:^{
        self.qyParm_containView.alpha = 1;
    }];
    
}

- (void)removeHudWithTime:(CGFloat)time {
    
    self.qyParm_durationTime = time;
    
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    self.timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
    dispatch_time_t start = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC));
    uint64_t interval = (uint64_t)(0.1* NSEC_PER_SEC);
    dispatch_source_set_timer(self.timer, start, interval, 0.0 * NSEC_PER_SEC);
    dispatch_source_set_event_handler(self.timer, ^{
        
        self.qyParm_durationTime -= 0.1;
        dispatch_async(dispatch_get_main_queue(), ^{
            
            if (self.qyParm_durationTime <= 0) {
                dispatch_cancel(self.timer);
                [UIView animateWithDuration:0.2 animations:^{
                    self.qyParm_containView.alpha = 0;
                } completion:^(BOOL finished) {
                    [self removeFromSuperview];
                }];
            }
        });
    });
    dispatch_resume(self.timer);
    
}


- (void)czh_setView {
    
    UIView *qyParm_containView = [[UIView alloc] init];
    qyParm_containView.backgroundColor = kRGBColor(0x000000, 0.3);
    [self addSubview:qyParm_containView];
    self.qyParm_containView = qyParm_containView;
    
    
    UILabel *qyParm_countDownLabel = [[UILabel alloc] init];
    qyParm_countDownLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_countDownLabel.font = kGlobelMediumFont(80);
    qyParm_countDownLabel.textColor = kColor(0xFFFFFF);
    [qyParm_containView addSubview:qyParm_countDownLabel];
    self.qyParm_countDownLabel = qyParm_countDownLabel;
    

    UIImageView *centerImageView = [[UIImageView alloc] init];
    centerImageView.contentMode = UIViewContentModeScaleAspectFit;
    [qyParm_containView addSubview:centerImageView];
    self.centerImageView = centerImageView;
    
    UIImageView *qyParm_warningImageView = [[UIImageView alloc] init];
    qyParm_warningImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("record_cancel")];

    centerImageView.contentMode = UIViewContentModeCenter;
    [qyParm_containView addSubview:qyParm_warningImageView];
    self.qyParm_warningImageView = qyParm_warningImageView;
    

    UILabel *qyParm_describeLabel = [[UILabel alloc] init];
    qyParm_describeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_describeLabel.font = kGlobelMediumFont(12);
    qyParm_describeLabel.textColor = kColor(0xFFFFFF);
    [qyParm_containView addSubview:qyParm_describeLabel];
    self.qyParm_describeLabel = qyParm_describeLabel;
    
}

- (void)setType:(CZHRecordVoiceHUDType)type {
    _type = type;
    
    if (type == CZHRecordVoiceHUDTypeBeginRecord) {
        
        _hud.qyParm_describeLabel.text = @"松开发送，上滑取消";
        _hud.qyParm_countDownLabel.hidden = YES;
        _hud.centerImageView.hidden = NO;
        _hud.qyParm_warningImageView.hidden = YES;
        [self czh_beginRecord];
        
        [self setType:CZHRecordVoiceHUDTypeRecording];
        
    } else if (type == CZHRecordVoiceHUDTypeRecording) {
        
        _hud.qyParm_describeLabel.text = @"松开发送，上滑取消";
        _hud.qyParm_describeLabel.backgroundColor = [UIColor clearColor];
        _hud.qyParm_warningImageView.hidden = YES;
        
        if (maxRecordTime - _hud.qyParm_recordTime <= 6) {
            _hud.qyParm_countDownLabel.hidden = NO;
            _hud.centerImageView.hidden = YES;
        } else {
            _hud.qyParm_countDownLabel.hidden = YES;
            _hud.centerImageView.hidden = NO;
        }
        
    } else if (type == CZHRecordVoiceHUDTypeReleaseToCancle) {
        _hud.centerImageView.hidden = YES;
        _hud.qyParm_countDownLabel.hidden = YES;
        _hud.qyParm_describeLabel.text = @"松开手指，取消发送";
        _hud.qyParm_describeLabel.backgroundColor = kColor(0xFF8B8B);
        _hud.qyParm_warningImageView.hidden = NO;
        
    } else if (type == CZHRecordVoiceHUDTypeAudioTooShort) {
        _hud.centerImageView.hidden = NO;
        _hud.qyParm_countDownLabel.hidden = YES;
        _hud.qyParm_describeLabel.text = @"至少录制1秒以上";
        _hud.qyParm_warningImageView.hidden = YES;
        [_hud removeHudWithTime:0.5];
       
    } else if (type == CZHRecordVoiceHUDTypeAudioTooLong) {
        _hud.centerImageView.hidden = NO;
        _hud.qyParm_countDownLabel.hidden = YES;
        _hud.qyParm_describeLabel.text = @"说话时间太长";
        _hud.qyParm_warningImageView.hidden = YES;
        [self setType:CZHRecordVoiceHUDTypeEndRecord];
        
        if (self.qyParm_longTimeHandler) {
            self.qyParm_longTimeHandler();
        }
        
    } else if (type == CZHRecordVoiceHUDTypeEndRecord) {
        _hud.qyParm_describeLabel.backgroundColor = [UIColor clearColor];
        _hud.centerImageView.hidden = YES;
        _hud.qyParm_warningImageView.hidden = YES;
        if (_hud != nil) {
            [_hud removeHudWithTime:0.2];
        }
        
        [self czh_endRecord];
    }
}

- (void)czh_beginRecord {
    [self.qyParm_recordTimer invalidate];

    [self startMeterTimer];
    
    self.qyParm_recordTime = 0;
    
    self.qyParm_recordTimer = [NSTimer scheduledTimerWithTimeInterval:1.0 target:self selector:@selector(czh_addSeconed) userInfo:nil repeats:YES];
    [[NSRunLoop currentRunLoop] addTimer:self.qyParm_recordTimer forMode:NSRunLoopCommonModes];
}

- (void)czh_addSeconed {
    
    _hud.qyParm_recordTime++;
    
    [self czh_updateTimeWithRecordTime:_hud.qyParm_recordTime];
}

- (void)czh_endRecord {
    
    if (_hud.qyParm_recordTime < 1) {
        
        [_hud setType:CZHRecordVoiceHUDTypeAudioTooShort];
        
    }
    
    _hud.qyParm_recordTime = 0;
    [self czh_updateTimeWithRecordTime:_hud.qyParm_recordTime];
    
    [_hud stopMeterTimer];
    
    [_hud stopRecordTimer];
}

- (void)startMeterTimer {
    [self stopMeterTimer];
    self.qyParm_levelTimer = [CADisplayLink displayLinkWithTarget:self selector:@selector(updateMeter)];
    
    if (@available(iOS 10.0, *)) {
        self.qyParm_levelTimer.preferredFramesPerSecond = 10;
    } else {
        self.qyParm_levelTimer.frameInterval = 6;
    }
    
    [self.qyParm_levelTimer addToRunLoop:[NSRunLoop currentRunLoop] forMode:NSRunLoopCommonModes];
}

- (void)stopMeterTimer {
    [self.qyParm_levelTimer invalidate];
    self.qyParm_levelTimer = nil;
}

- (void)stopRecordTimer {
    
    [self.qyParm_recordTimer invalidate];
    self.qyParm_recordTimer = nil;
    
}

- (void)updateMeter {
    
    CGFloat level = [[QYCLA_CZHRecordTool shareInstance] czh_updateLevels];

    if (level < 0.2) {
        level = 0.2;
    } else {
        level = level * 1.4;
        
        if (level > 1) {
            level = 1;
        }
    }
    
    NSString *levelString;
    if (level <= 0.2) {
        levelString = kHMD("record_1");

    } else if (level > 0.2 && level <= 0.35) {
        levelString = kHMD("record_2");

    } else if (level > 0.35 && level <= 0.5) {
        levelString = kHMD("record_3");

    } else if (level > 0.5 && level <= 0.65) {
        levelString = kHMD("record_4");

    } else if (level > 0.65 && level <= 0.8) {
        levelString = kHMD("record_5");

    } else {
        levelString = kHMD("record_6");

    }
    
    self.centerImageView.image = [QYCLA_Image qyFunc_imageNamed:levelString];

}




- (void)czh_showHUDWithType:(CZHRecordVoiceHUDType)type {
    
    [self czh_shareVoiceHudWithType:type];
    
    [[UIApplication sharedApplication].keyWindow addSubview:self];
    
}

- (void)czh_updateTimeWithRecordTime:(NSInteger)qyParm_recordTime {
    
    
    if (maxRecordTime - qyParm_recordTime <= 0) {
        _hud.qyParm_countDownLabel.text = @"0";

        [self setType:CZHRecordVoiceHUDTypeAudioTooLong];
    } else {
        _hud.qyParm_countDownLabel.text = @(maxRecordTime - qyParm_recordTime).stringValue;
    }
    
}




- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containViewW = kScaleWidth(130);
    CGFloat containViewH = kScaleWidth(140);
    CGFloat containViewX = (kWidth - containViewW) * 0.5;
    CGFloat containViewY = (kHeight - containViewH) * 0.5;
    CGRect containViewF = CGRectMake(containViewX, containViewY, containViewW, containViewH);
    self.qyParm_containView.frame = containViewF;
    [self.qyParm_containView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
  
    self.qyParm_countDownLabel.frame = self.qyParm_containView.bounds;

    CGFloat centerImageViewY = kScaleWidth(23);
    CGFloat centerImageViewW = kScaleWidth(86.5);
    CGFloat centerImageViewH = kScaleWidth(64);
    CGFloat centerImageViewX = (self.qyParm_containView.width - centerImageViewW) * 0.5;
    CGRect centerImageViewF = CGRectMake(centerImageViewX, centerImageViewY, centerImageViewW, centerImageViewH);
    self.centerImageView.frame = centerImageViewF;
    

    self.qyParm_warningImageView.frame = centerImageViewF;
    
    
    CGFloat describeLabelW = kScaleWidth(120);
    CGFloat describeLabelH = kScaleWidth(20);
    CGFloat describeLabelX = (self.qyParm_containView.width - describeLabelW) * 0.5;
    CGFloat describeLabelY = containViewH - describeLabelH - kScaleWidth(10);
    CGRect describeLabelF = CGRectMake(describeLabelX, describeLabelY, describeLabelW, describeLabelH);
    self.qyParm_describeLabel.frame = describeLabelF;
    [self.qyParm_describeLabel qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(4)];
}

@end
