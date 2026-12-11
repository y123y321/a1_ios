//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, UserSkillPlayerState) {
    UserSkillPlayerStateIdle,    // 初始状态
    UserSkillPlayerStatePlaying, // 播放中
    UserSkillPlayerStatePaused,  // 暂停
};

@interface UserSkillAudioModel : NSObject

@property (nonatomic, strong, nullable) NSURL *audioURL;  // 音频文件的 URL
@property (nonatomic, assign) NSTimeInterval totalTime;  // 音频播放时长
@property (nonatomic, assign) UserSkillPlayerState currentState;  // 当前播放状态
@property (nonatomic, assign) NSTimeInterval currentTime;  // 当前播放时间

// UI 更新时调用的 block
@property (nonatomic, copy, nullable) void (^updateStateHandle)(UserSkillPlayerState state, NSTimeInterval currentTime);

@end

NS_ASSUME_NONNULL_END
