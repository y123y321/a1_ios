
#import <Foundation/Foundation.h>

#import <ZegoExpressEngine/ZegoExpressEngine.h>



@interface QYCLA_VoiceRoomMusicTool : NSObject
@property (nonatomic, strong) ZegoMediaPlayer *qyParm_musicPlayer;

@property (nonatomic, strong) ZegoMediaPlayer *qyParm_soundPlayer;
@property (nonatomic, copy) void(^qyParm_SoundEffectPlayComplete)(void);
singtonInterface
- (void)qyFunc_musicDidStop;
- (void)qyFunc_nextMusic;
- (void)qyFunc_deleteCurrentPlayNextMusic;
- (void)qyFunc_playMusicWithIndex:(NSInteger)index;


- (void)qyFunc_playMusicByPath:(NSString *)musicPath ;

- (void)qyFunc_releasePlayer;
@end


