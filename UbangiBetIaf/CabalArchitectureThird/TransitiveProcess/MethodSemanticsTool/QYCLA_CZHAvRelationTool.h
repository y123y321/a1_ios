

#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>

@interface QYCLA_CZHAvRelationTool : NSObject




+ (NSString *)czh_getLocalPathWithVoiceUrl:(NSString *)qyParm_voiceUrl;




+ (void)czh_playAudioWithLocalPath:(NSString *)qyParm_localPath;

+ (void)czh_playAudioWithLocalPath:(NSString *)qyParm_localPath qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler;

+ (void)czh_playAudioWithLocalPath:(NSString *)qyParm_localPath qyParm_startPlayingHandler:(void (^)(void))qyParm_startPlayingHandler qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler;



+ (void)czh_playAudioWithVoiceUrl:(NSString *)qyParm_voiceUrl;

+ (void)czh_playAudioWithVoiceUrl:(NSString *)qyParm_voiceUrl qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler;

+ (void)czh_playAudioWithVoiceUrl:(NSString *)qyParm_voiceUrl qyParm_startPlayingHandler:(void (^)(void))qyParm_startPlayingHandler  qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler;



+ (void)czh_stopAudio;




+ (void)czh_pauseAudio;




+ (void)czh_continueAudio;

+ (unsigned long long)czh_getLocalAvSizeWithLocalPath:(NSString *)qyParm_localPath;

+ (double)czh_getLocalAvTimeWithLocalPath:(NSString *)qyParm_localPath;

+ (NSDictionary *)czh_getLocalAvSizeAndTimeWithLocalPath:(NSString *)qyParm_localPath;

@end
