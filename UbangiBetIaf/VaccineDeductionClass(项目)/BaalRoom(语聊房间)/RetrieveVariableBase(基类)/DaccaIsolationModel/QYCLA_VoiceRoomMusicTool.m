
#import "QYCLA_VoiceRoomMusicTool.h"
@interface QYCLA_VoiceRoomMusicTool ()<ZegoMediaPlayerEventHandler>
@end

@implementation QYCLA_VoiceRoomMusicTool

singtonImplement(QYCLA_VoiceRoomMusicTool)

- (instancetype)init {
    
    if (self = [super init]) {
        
        
        
        self.qyParm_musicPlayer = [[ZegoExpressEngine sharedEngine] createMediaPlayer];
        [self.qyParm_musicPlayer setEventHandler:self];
        [self.qyParm_musicPlayer enableAux:YES];
        
        
        self.qyParm_soundPlayer = [[ZegoExpressEngine sharedEngine] createMediaPlayer];

        [self.qyParm_soundPlayer setEventHandler:self];
        [self.qyParm_soundPlayer enableAux:YES];
        [self.qyParm_soundPlayer setPlayVolume:100];
        [self.qyParm_soundPlayer setPublishVolume:100];
        
    }
    return self;
}




- (void)qyFunc_musicDidStop {
    
    [self.qyParm_musicPlayer stop];
    
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    musicModel.currentMusicName = @"";




    musicModel.currentMusicPath = @"";




    musicModel.status = YZEMyMusicStop;
    musicModel.currentIndex = 0;
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    
    
}

- (void)qyFunc_deleteCurrentPlayNextMusic {
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    NSArray *addedList = [QYCLA_UserDefaults qyFunc_getMusicList];
    
    NSInteger next = 0;
    
    if (musicModel.sortType == YZEMyMusicSortRandom) {
        
        next = arc4random_uniform((int)addedList.count);
        
        
    } else if (musicModel.sortType == YZEMyMusicSortSingle) {
        
        next = musicModel.currentIndex;
        
    } else if (musicModel.sortType == YZEMyMusicSortCycle) {
        
        NSInteger current = musicModel.currentIndex;
        next = current;
        if (next >= addedList.count) {
            next = 0;
        }
    }
    
    [self qyFunc_playMusicWithIndex:next];
    
}

- (void)qyFunc_nextMusic {
    
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    NSArray *addedList = [QYCLA_UserDefaults qyFunc_getMusicList];
    
    NSInteger next = 0;
    NSInteger current = musicModel.currentIndex;
    if (musicModel.sortType == YZEMyMusicSortRandom) {
        do {
            next = arc4random_uniform((int)addedList.count);
        } while (current == next);
        
    } else if (musicModel.sortType == YZEMyMusicSortSingle) {
        
        next = musicModel.currentIndex;
        
    } else if (musicModel.sortType == YZEMyMusicSortCycle) {
        
        next = current + 1;
        if (next >= addedList.count) {
            next = 0;
        }
    }
    
    [self qyFunc_playMusicWithIndex:next];

    
}

- (void)qyFunc_playMusicWithIndex:(NSInteger)index {
    
    NSArray *addedList = [QYCLA_UserDefaults qyFunc_getMusicList];
    QYCLA_AddMusicModel *nextModel = addedList[index];
    
    if (!nextModel.musicPath.isNotBlank) {
        [Toast showTipsViewWithString:@"歌曲资源不存在"];
        return;
    }
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    

    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer stop];
    
    NSString *uploadDirPath = [NSString qyFunc_getUploadMusicDocumentPath];
    NSString *filePath = [uploadDirPath stringByAppendingPathComponent:nextModel.musicPath];

    if (![[NSFileManager defaultManager] fileExistsAtPath:filePath]) {
        nextModel.musicPath = @"";

        [QYCLA_UserDefaults qyFunc_storeMusicList:addedList];
        [Toast showTipsViewWithString:@"歌曲资源不存在"];
        return;
    }
    
    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer loadResource:filePath callback:^(int errorCode) {
        kLog(@"播放状态-%d",errorCode);
        
        [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer start];
    }];
    
    musicModel.currentIndex = index;
    musicModel.status = YZEMyMusicPlaying;
    musicModel.currentMusicPath = nextModel.musicPath;
    musicModel.currentMusicName = nextModel.musicName;

    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
}
- (void)qyFunc_playMusicByPath:(NSString *)musicPath {
    __block NSInteger index = 0;
    NSArray *addedList = [QYCLA_UserDefaults qyFunc_getMusicList];
    [addedList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if ([musicPath isEqualToString:((QYCLA_AddMusicModel *)obj).musicPath]) {
            index = idx;
            *stop = true;
        }
    }];
    [self qyFunc_playMusicWithIndex:index];
}



- (void)qyFunc_releasePlayer {
}






- (void)mediaPlayer:(ZegoMediaPlayer *)mediaPlayer stateUpdate:(ZegoMediaPlayerState)state errorCode:(int)errorCode {
    
    if (self.qyParm_musicPlayer == mediaPlayer && (state == ZegoMediaPlayerStatePlayEnded)) {
        
        [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_nextMusic];

        kLog(@"-- 播放完");
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOMusicPlayerDidFinishPlayingNotification object:nil];
        
    } else if (self.qyParm_soundPlayer == mediaPlayer && (state == ZegoMediaPlayerStatePlayEnded)) {
        
        if (self.qyParm_SoundEffectPlayComplete) {
            self.qyParm_SoundEffectPlayComplete();
        };
        
    }
    
}


@end
