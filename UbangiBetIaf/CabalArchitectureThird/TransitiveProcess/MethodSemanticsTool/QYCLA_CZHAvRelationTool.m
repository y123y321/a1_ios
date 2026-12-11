

#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHRecordTool.h"

@implementation QYCLA_CZHAvRelationTool

+ (NSString *)czh_getLocalPathWithVoiceUrl:(NSString *)qyParm_voiceUrl {
    
    NSString *lastPath = [qyParm_voiceUrl lastPathComponent];
    NSString *qyParm_localPath = [QYCLA_CZHFileManager czh_voiceUrlIsExistInLocalWithLastPathComponent:lastPath];
    
    if (qyParm_localPath.length <= 0) {
        
        if ([qyParm_voiceUrl hasSuffix:@"amr"]) {

            qyParm_localPath = [QYCLA_CZHFileManager czh_convertAMRToWavWithVoiceUrl:qyParm_voiceUrl];
        } else {
            qyParm_localPath = [QYCLA_CZHFileManager czh_saveWavWithVoiceUrl:qyParm_voiceUrl];
        }
    }
    
    return qyParm_localPath;
}

+ (void)czh_playAudioWithLocalPath:(NSString *)qyParm_localPath {
    
    [self czh_playAudioWithLocalPath:qyParm_localPath qyParm_startPlayingHandler:^{
        
    } qyParm_finishPlayingHandler:^{
        
    }];
    
}

+ (void)czh_playAudioWithLocalPath:(NSString *)qyParm_localPath qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler {
    
    [self czh_playAudioWithLocalPath:qyParm_localPath qyParm_startPlayingHandler:^{
        
    } qyParm_finishPlayingHandler:qyParm_finishPlayingHandler];
    
}

+ (void)czh_playAudioWithLocalPath:(NSString *)qyParm_localPath qyParm_startPlayingHandler:(void (^)(void))qyParm_startPlayingHandler qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler {
    
    [QYCLA_CZHAudioPlayer shareInstance].qyParm_startPlay = YES;
    
    NSString *wavLocalPath;
    
    if ([qyParm_localPath hasSuffix:@"amr"]) {

        
        wavLocalPath = [QYCLA_CZHFileManager czh_voiceUrlIsExistInLocalWithLastPathComponent:[qyParm_localPath lastPathComponent]];
        
        if (wavLocalPath.length <= 0) {
            wavLocalPath = [QYCLA_CZHFileManager czh_convertAMRToWavWithVoiceFilePath:qyParm_localPath];
        }
        
        [QYCLA_CZHFileManager czh_removeFile:qyParm_localPath];
        
    } else {
        wavLocalPath = qyParm_localPath;
    }
    
    dispatch_async(dispatch_get_main_queue(), ^{
        
        [[QYCLA_CZHAudioPlayer shareInstance] czh_playAudioWith:wavLocalPath qyParm_startPlayingHandler:^{
            
            if (qyParm_startPlayingHandler) {
                qyParm_startPlayingHandler();
            }
            
        } qyParm_finishPlayingHandler:^{
            
            if (qyParm_finishPlayingHandler) {
                qyParm_finishPlayingHandler();
            }
            
        }];
    });
}



+ (void)czh_playAudioWithVoiceUrl:(NSString *)qyParm_voiceUrl {
    
    [self czh_playAudioWithVoiceUrl:qyParm_voiceUrl qyParm_startPlayingHandler:^{
        
    } qyParm_finishPlayingHandler:^{
        
    }];
    
}

+ (void)czh_playAudioWithVoiceUrl:(NSString *)qyParm_voiceUrl qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler {
    
    [self czh_playAudioWithVoiceUrl:qyParm_voiceUrl qyParm_startPlayingHandler:^{
        
    } qyParm_finishPlayingHandler:qyParm_finishPlayingHandler];
    
}

+ (void)czh_playAudioWithVoiceUrl:(NSString *)qyParm_voiceUrl qyParm_startPlayingHandler:(void (^)(void))qyParm_startPlayingHandler  qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler {
    
    [QYCLA_CZHAudioPlayer shareInstance].qyParm_startPlay = YES;
     
     NSString *qyParm_localPath = [self czh_getLocalPathWithVoiceUrl:qyParm_voiceUrl];
    
     [self czh_playAudioWithLocalPath:qyParm_localPath qyParm_startPlayingHandler:qyParm_startPlayingHandler qyParm_finishPlayingHandler:qyParm_finishPlayingHandler];
}

+ (void)czh_stopAudio {
    
    if ([QYCLA_CZHAudioPlayer shareInstance].isPlaying) {
        [[QYCLA_CZHAudioPlayer shareInstance] czh_stopCurrentAudio];
    }
}

+ (void)czh_pauseAudio {
    if ([QYCLA_CZHAudioPlayer shareInstance].isPlaying) {
        [[QYCLA_CZHAudioPlayer shareInstance] czh_pauseCurrentAudio];
    }
}

+ (void)czh_continueAudio {
    [[QYCLA_CZHAudioPlayer shareInstance] czh_resumeCurrentAudio];
}


+ (unsigned long long)czh_getLocalAvSizeWithLocalPath:(NSString *)qyParm_localPath {
    return [[NSFileManager defaultManager] attributesOfItemAtPath:qyParm_localPath error:nil].fileSize;
}

+ (double)czh_getLocalAvTimeWithLocalPath:(NSString *)qyParm_localPath {
    AVURLAsset * asset = [AVURLAsset assetWithURL:[NSURL fileURLWithPath:qyParm_localPath]];
    CMTime   time = [asset duration];
    
    return CMTimeGetSeconds(time);
}

+ (NSDictionary *)czh_getLocalAvSizeAndTimeWithLocalPath:(NSString *)qyParm_localPath{
    
  
    double seconds = [self czh_getLocalAvTimeWithLocalPath:qyParm_localPath];

    unsigned long long fileSize = [self czh_getLocalAvSizeWithLocalPath:qyParm_localPath];
    
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[kHMD("size")] = @(fileSize).stringValue;

    dic[@"duration"] = @(seconds).stringValue;

    return dic;
}


@end
