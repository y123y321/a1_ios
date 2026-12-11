
#import "UserSkillAudioManager.h"
#import <AVFoundation/AVFoundation.h>
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHFileManager.h"

@implementation UserSkillAudioManager

+ (instancetype)sharedManager {
    static UserSkillAudioManager *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self alloc] init];
    });
    return sharedInstance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _audioPlayer = nil;
        _timer = nil;
        
        // 添加通知观察者来监听中断和恢复
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(handleAudioSessionInterruption:)
                                                     name:AVAudioSessionInterruptionNotification
                                                   object:nil];
    }
    return self;
}

- (void)playAudioWithModel:(UserSkillAudioModel *)model {
    // 先暂停当前的音频
    if (self.audioPlayer.isPlaying) {
        [self pauseAudio];
    }
    
    // 替换当前模型
    self.currentModel = model;
    
    NSString *audioPath = [QYCLA_CZHAvRelationTool czh_getLocalPathWithVoiceUrl:model.audioURL.absoluteString];
    
    NSString *wavLocalPath;
    if ([audioPath hasSuffix:@"amr"]) {
        wavLocalPath = [QYCLA_CZHFileManager czh_voiceUrlIsExistInLocalWithLastPathComponent:[audioPath lastPathComponent]];
        if (wavLocalPath.length <= 0) {
            wavLocalPath = [QYCLA_CZHFileManager czh_convertAMRToWavWithVoiceFilePath:audioPath];
        }
        [QYCLA_CZHFileManager czh_removeFile:audioPath];
    } else {
        wavLocalPath = audioPath;
    }
    
    // 初始化并播放新的音频
    AVAudioSession *audioSession=[AVAudioSession sharedInstance];
    [audioSession setCategory:AVAudioSessionCategoryPlayback error:nil];
    [audioSession setActive:YES error:nil];
    
    NSData *tempAudioData = [[NSData alloc] initWithContentsOfFile:wavLocalPath];
    NSError *error = nil;
    
    self.audioPlayer = [[AVAudioPlayer alloc] initWithData:tempAudioData error:&error];
    
    if (error) {
        NSLog(@"Error initializing audio player: %@, url: %@", error, model.audioURL);
        return;
    }
    
    self.audioPlayer.delegate = self;
    
    // 恢复播放到之前的时间
    self.audioPlayer.currentTime = model.currentTime;
    
    // 开始播放
    [self.audioPlayer play];
    
    model.currentState = UserSkillPlayerStatePlaying;
    if (model.updateStateHandle) {
        model.updateStateHandle(UserSkillPlayerStatePlaying, model.currentTime);  // 通知 UI 更新播放状态
    }
    
    // 启动一个新的计时器来更新当前播放时间
    [self startTimerForModel:model];
}

- (void)pauseAudio {
    [self.audioPlayer pause];
    
    // 更新当前模型状态和播放时间
    self.currentModel.currentState = UserSkillPlayerStatePaused;
    self.currentModel.currentTime = self.audioPlayer.currentTime;
    if (self.currentModel.updateStateHandle) {
        self.currentModel.updateStateHandle(UserSkillPlayerStatePaused, self.currentModel.currentTime);  // 通知 UI 更新暂停状态
    }
    
    // 停止并清空定时器
    [self stopTimer];
}

- (void)stopAudio {
    [self.audioPlayer stop];
    
    // 更新模型状态
    self.currentModel.currentState = UserSkillPlayerStateIdle;
    self.currentModel.currentTime = 0;
    if (self.currentModel.updateStateHandle) {
        self.currentModel.updateStateHandle(UserSkillPlayerStateIdle, self.currentModel.currentTime);  // 播放完成，更新 UI
    }
    
    // 停止并清空定时器
    [self stopTimer];
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag {
    if (flag) {
        // 播放完成
        self.currentModel.currentState = UserSkillPlayerStateIdle;
        self.currentModel.currentTime = 0;
        if (self.currentModel.updateStateHandle) {
            self.currentModel.updateStateHandle(UserSkillPlayerStateIdle, self.currentModel.currentTime);  // 播放完成，更新 UI
        }
        
        // 清除定时器
        [self stopTimer];
    }
}

#pragma mark - AVAudioSession Interruption Handling

// 音频中断和恢复的通知处理
- (void)handleAudioSessionInterruption:(NSNotification *)notification {
    NSDictionary *userInfo = notification.userInfo;
    AVAudioSessionInterruptionType interruptionType = [userInfo[AVAudioSessionInterruptionTypeKey] integerValue];
    
    if (interruptionType == AVAudioSessionInterruptionTypeBegan) {
        // 音频中断开始，暂停当前播放
        if ([self.currentModel.audioURL isEqual:self.audioPlayer.url]) {
            [self pauseAudio];
        }
    } else if (interruptionType == AVAudioSessionInterruptionTypeEnded) {
        // 音频中断结束
//        AVAudioSessionInterruptionOptions options = [userInfo[AVAudioSessionInterruptionOptionKey] integerValue];
//        
//        if (options & AVAudioSessionInterruptionOptionShouldResume) {
//            // 恢复播放
//            if ([self.currentModel.audioURL isEqual:self.audioPlayer.url]) {
//                [self playAudioWithModel:self.currentModel];
//            }
//        }
    }
}

#pragma mark - Timer

// 启动新的定时器时，先停止并清空旧的定时器
- (void)startTimerForModel:(UserSkillAudioModel *)model {
    // 停止并清除之前的定时器
    [self stopTimer];
    
    // 启动新的定时器，每秒更新一次播放时间
    self.timer = [NSTimer scheduledTimerWithTimeInterval:0.5
                                                  target:self
                                                selector:@selector(updatePlayerTime)
                                                userInfo:nil
                                                 repeats:YES];
}

// 停止定时器
- (void)stopTimer {
    if (self.timer) {
        [self.timer invalidate];
        self.timer = nil;
    }
}

// 每秒更新一次播放时间
- (void)updatePlayerTime {
    if (self.audioPlayer.isPlaying) {
        self.currentModel.currentTime = self.audioPlayer.currentTime;
        if (self.currentModel.updateStateHandle) {
            self.currentModel.updateStateHandle(self.currentModel.currentState, self.currentModel.currentTime);  // 更新 UI
        }
    }
}

- (void)dealloc {
    [self stopAudio];
}

@end
