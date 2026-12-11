

typedef NS_ENUM(NSInteger, CZHAudioPlayerPlayStatus) {
    
    CZHAudioPlayerNormal,
    
    CZHAudioPlayerPlaying,
    
    CZHAudioPlayerPause
};

#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>

static NSString *const CZHAudioPlayerDidFinishPlaying = @"CZHAudioPlayerDidFinishPlaying";

@protocol CZHAudioPlayerDelegate <NSObject>
- (void)czh_audioPlayerPause;
- (void)czh_audioPlayerFinish;
- (void)czh_audioPlayerStop;
@end



@interface QYCLA_CZHAudioPlayer : NSObject
@property (nonatomic, copy, readonly) NSString *qyParm_localPath;



@property (nonatomic ,strong) AVAudioPlayer *player;
@property (nonatomic, assign) BOOL qyParm_startPlay;
@property (nonatomic, assign, readonly) float progress;
@property (nonatomic, assign) CZHAudioPlayerPlayStatus qyParm_playStatus;
@property (nonatomic, assign, readonly) BOOL isPlaying;
@property (nonatomic, copy) void (^qyParm_finishPlayingHandler)(void);
@property (nonatomic, copy) void (^qyParm_startPlayingHandler)(void);
@property (nonatomic, weak) id<CZHAudioPlayerDelegate> delegate;

+ (instancetype)shareInstance;

- (void)czh_playAudioWith:(NSString *)audioPath;

- (void)czh_playAudioWith:(NSString *)audioPath qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler;

- (void)czh_playAudioWith:(NSString *)audioPath qyParm_startPlayingHandler:(void (^)(void))qyParm_startPlayingHandler qyParm_finishPlayingHandler:(void (^)(void))qyParm_finishPlayingHandler;

- (void)czh_resumeCurrentAudio;
- (void)czh_pauseCurrentAudio;
- (void)czh_stopCurrentAudio;


@end
