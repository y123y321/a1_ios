

#import "QYCLA_CZHAudioPlayer.h"

@interface QYCLA_CZHAudioPlayer() <AVAudioPlayerDelegate>

@property (nonatomic, assign) BOOL qyParm_isStop;

@end

@implementation QYCLA_CZHAudioPlayer
static QYCLA_CZHAudioPlayer *_shareInstance;

+ (instancetype)shareInstance {
    
    if(_shareInstance == nil) {
        _shareInstance = [[QYCLA_CZHAudioPlayer alloc] init];
    }
    return _shareInstance;
    
}

- (instancetype)init {
    
    if (self = [super init]) {
        
        
        
    }
    return self;
}

- (NSString *)qyParm_localPath {
    return self.player.url.path;
}

- (void)czh_playAudioWith:(NSString *)audioPath qyParm_startPlayingHandler:(void (^)(void))qyParm_startPlayingHandler qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler {
    
    self.qyParm_finishPlayingHandler = qyParm_finishPlayingHandler;
    
    self.qyParm_startPlayingHandler = qyParm_startPlayingHandler;
    
    return [self czh_playAudioWith:audioPath];
}

- (void)czh_playAudioWith:(NSString *)audioPath qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler {
    
    self.qyParm_finishPlayingHandler = qyParm_finishPlayingHandler;
    
    return [self czh_playAudioWith:audioPath];
}


- (void)czh_playAudioWith:(NSString *)audioPath {
    
    
    
    if (self.qyParm_startPlay == NO) {
        return;
    }
    
    NSString *lastAudioPath = self.player.url.path;
    if ([lastAudioPath isEqualToString:audioPath] && self.player.isPlaying == YES) {
        [self czh_pauseCurrentAudio];
        
        return ;
    }
    
    AVAudioSession *audioSession=[AVAudioSession sharedInstance];
    [audioSession setCategory:AVAudioSessionCategoryPlayback error:nil];
    [audioSession setActive:YES error:nil];
    
    NSData *tempAudioData = [[NSData alloc] initWithContentsOfFile:audioPath];
    NSError *error = nil;
    
    self.player = [[AVAudioPlayer alloc] initWithData:tempAudioData error:&error];
    self.player.delegate = self;
    
    if (error != nil) {
        [Toast showTipsViewWithString:@"无效的音频，播放失败"];
        [self hn_finishPlay];
        return ;
    }
    
    [self.player prepareToPlay];
    [self.player play];
    
    
    if (self.qyParm_startPlayingHandler) {
        self.qyParm_startPlayingHandler();
    }
    
    
    
    
    self.qyParm_playStatus = CZHAudioPlayerPlaying;
    
    
}


- (void)czh_resumeCurrentAudio {
    
    
    self.qyParm_playStatus = CZHAudioPlayerPlaying;
    [self.player play];
    
    
    
}

- (void)czh_pauseCurrentAudio {
    
    
    self.qyParm_playStatus = CZHAudioPlayerPause;
    [self.player pause];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(czh_audioPlayerPause)]) {
        [self.delegate czh_audioPlayerPause];
    }
    
    
    
}

- (void)czh_stopCurrentAudio {
    
    
    self.qyParm_playStatus = CZHAudioPlayerNormal;
    self.qyParm_startPlay = NO;
    
    [self.player stop];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(czh_audioPlayerStop)]) {
        [self.delegate czh_audioPlayerStop];
    }

    [QYCLA_MGJRouter openURL:kHMD("call_music_finish")];

}

- (float)progress {
    return self.player.currentTime / self.player.duration;
}


- (BOOL)isPlaying {
    return self.player.isPlaying;
}



- (void)audioPlayerDecodeErrorDidOccur:(AVAudioPlayer *)player error:(NSError *)error {
    
    kLog(@"----%@播放报错", player);
    
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag {
    
    
    
    kLog(@"----%@播放完", player);
    [self hn_finishPlay];
}


- (void)hn_finishPlay {
    
    self.qyParm_startPlay = NO;
    
    
    
    [[NSNotificationCenter defaultCenter] postNotificationName:CZHAudioPlayerDidFinishPlaying object:nil];
    
    if (self.qyParm_finishPlayingHandler) {
        self.qyParm_finishPlayingHandler();
    }
    
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(czh_audioPlayerFinish)]) {
        [self.delegate czh_audioPlayerFinish];
    }
    
}

@end
