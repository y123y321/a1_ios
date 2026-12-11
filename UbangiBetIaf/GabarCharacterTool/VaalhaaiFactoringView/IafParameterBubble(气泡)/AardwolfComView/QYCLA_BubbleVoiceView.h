
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_BubbleGifModel;
@interface QYCLA_BubbleVoiceView : UIView


@property (nonatomic, copy) void (^qyParm_playHandler)(void);

- (void)qyFunc_setViewDataWithVoiceUrl:(NSString *)qyParm_voiceUrl voiceDuration:(NSString *)voiceDuration bubbleUrl:(NSString *)bubbleUrl qyParm_gifModel:(QYCLA_BubbleGifModel *)qyParm_gifModel;

- (void)qyFunc_setViewDataWithVoiceUrl:(NSString *)qyParm_voiceUrl voiceDuration:(NSString *)voiceDuration bubbleUrl:(NSString *)bubbleUrl qyParm_gifModel:(QYCLA_BubbleGifModel *)qyParm_gifModel isPlaying:(BOOL)isPlaying;

- (void)qyFunc_showVoicePlayingStatus:(BOOL)isPlaying;

- (void)qyFunc_pauseVoice;


@end

NS_ASSUME_NONNULL_END
