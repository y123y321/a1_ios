
#define ALPHA 0.05f                 
#import "QYCLA_CZHRecordTool.h"
#import <AVFoundation/AVFoundation.h>

@interface QYCLA_CZHRecordTool ()<AVAudioRecorderDelegate>

@property (nonatomic, strong) AVAudioRecorder *qyParm_audioRecorder;

@end


@implementation QYCLA_CZHRecordTool
static QYCLA_CZHRecordTool *_shareInstance;

+ (instancetype)shareInstance {
    
    if(_shareInstance == nil) {
        _shareInstance = [[QYCLA_CZHRecordTool alloc] init];
    }
    return _shareInstance;
    
}

- (BOOL)initAudioRecorder
{
    [[AVAudioSession sharedInstance] setCategory:AVAudioSessionCategoryPlayAndRecord error:nil];
    [[AVAudioSession sharedInstance] setActive:YES error:nil];
    
    NSURL *url = [NSURL URLWithString:self.qyParm_recordPath];
    
    NSMutableDictionary *recordSettings = [[NSMutableDictionary alloc] init];
    [recordSettings setValue :[NSNumber numberWithInt:kAudioFormatLinearPCM] forKey: AVFormatIDKey];
    [recordSettings setValue :[NSNumber numberWithFloat:8000] forKey: AVSampleRateKey];
    [recordSettings setValue :[NSNumber numberWithInt:1] forKey: AVNumberOfChannelsKey];
    [recordSettings setValue:[NSNumber numberWithInt:16] forKey:AVLinearPCMBitDepthKey];
    [recordSettings setValue:[NSNumber numberWithInt:AVAudioQualityMedium] forKey:AVEncoderAudioQualityKey];
    
    NSError *error = nil;
    _qyParm_audioRecorder = [[AVAudioRecorder alloc] initWithURL:url settings:recordSettings error:&error];
    _qyParm_audioRecorder.delegate = self;
    _qyParm_audioRecorder.meteringEnabled = YES;
    if (error) {
        kLog(@"%@",error);
        return NO;
    }
    return YES;
}

- (void)audioRecorderDidFinishRecording:(AVAudioRecorder *)recorder successfully:(BOOL)flag {
    
    kLog(@"---audioRecorderDidFinishRecording");
    
}



- (void)czh_beginRecordWithRecordPath:(NSString *)qyParm_recordPath {
    kLog(@"------%@",qyParm_recordPath);
    _isRecording = YES;
    _qyParm_recordPath = qyParm_recordPath;
    if (self.delegate && [self.delegate respondsToSelector:@selector(czh_prepareToRecording)]) {
        [self.delegate czh_prepareToRecording];
    }
    if (![self initAudioRecorder]) { 
        kLog(@"录音机创建失败...");
        if (self.delegate && [self.delegate respondsToSelector:@selector(czh_recordingFailed:)]) {
            [self.delegate czh_recordingFailed:@"录音器创建失败"];
        }
        return;
    };
    [self micPhonePermissions:^(BOOL ishave) {
        if (ishave) {
            [self czh_startRecording];
        }else {
            [self showPermissionsAlert];
        }
    }];
}

- (void)czh_startRecording {
    if (!_isRecording) {
        return;
    }
    if (![self.qyParm_audioRecorder prepareToRecord]) {
        kLog(@"初始化录音机失败");
        if (self.delegate && [self.delegate respondsToSelector:@selector(czh_recordingFailed:)]) {
            [self.delegate czh_recordingFailed:@"录音器初始化失败"];
        }
        return;
    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(czh_recording)]) {
        [self.delegate czh_recording];
    }
    [self.qyParm_audioRecorder record];
    
    
}



- (void)czh_endRecord {
    _isRecording = NO;
    [self.qyParm_audioRecorder stop];
}

- (void)czh_pauseRecord {
    [self.qyParm_audioRecorder pause];
}

- (void)czh_deleteRecord {
    _isRecording = NO;
    [self.qyParm_audioRecorder stop];
    [self.qyParm_audioRecorder deleteRecording];
}

- (float)czh_updateLevels {
    [self.qyParm_audioRecorder updateMeters];
    
    double aveChannel = pow(10, (ALPHA * [self.qyParm_audioRecorder averagePowerForChannel:0]));
    if (aveChannel < 0) {
        aveChannel =0 ;
    }
    else if (aveChannel > 1){
        aveChannel = 1;
    }
    
    return aveChannel;
    
}

- (void)micPhonePermissions:(void (^)(BOOL ishave))block  {
    __block BOOL ret = NO;
    AVAudioSession *avSession = [AVAudioSession sharedInstance];
    if ([avSession respondsToSelector:@selector(requestRecordPermission:)]) {
        [avSession requestRecordPermission:^(BOOL available) {
            if (available) ret = YES;
            dispatch_async(dispatch_get_main_queue(), ^{
                if (block) block(ret);
            });
        }];
    }
}

- (void)showPermissionsAlert {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"无法录音" message:@"请在“设置-隐私-麦克风”中允许访问麦克风。" preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *action = [UIAlertAction actionWithTitle:@"确认" style:UIAlertActionStyleDefault handler:nil];
    [alert addAction:action];
    [[UIApplication sharedApplication].keyWindow.rootViewController presentViewController:alert animated:YES completion:nil];
}



@end
