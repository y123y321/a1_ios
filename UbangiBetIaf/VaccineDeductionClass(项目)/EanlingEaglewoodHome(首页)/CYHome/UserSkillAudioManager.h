//

#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>
#import "UserSkillAudioModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface UserSkillAudioManager : NSObject <AVAudioPlayerDelegate>

@property (class, readonly, strong) UserSkillAudioManager *sharedManager;

@property (nonatomic, strong) AVAudioPlayer *audioPlayer;  // 当前的音频播放器
@property (nonatomic, weak) UserSkillAudioModel *currentModel;  // 当前播放的音频模型
@property (nonatomic, strong, nullable) NSTimer *timer;  // 用于更新时间的定时器

// 播放音频
- (void)playAudioWithModel:(UserSkillAudioModel *)model;

// 暂停音频
- (void)pauseAudio;

// 停止音频
- (void)stopAudio;

@end

NS_ASSUME_NONNULL_END
