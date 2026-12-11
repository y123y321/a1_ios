
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZESkillSharingVoiceView : UIView

@property (nonatomic, copy) void (^qyParm_playHandler)(void);

- (void)qyFunc_setViewDataWithVoiceUrl:(NSString *)qyParm_voiceUrl voiceDuration:(NSString *)voiceDuration isPlaying:(BOOL)isPlaying;

- (void)qyFunc_showVoicePlayingStatus:(BOOL)isPlaying;

- (void)qyFunc_pauseVoice;


- (void)qyFunc_playVoice;



- (instancetype)initWithFrame2:(CGRect)frame byLeftSpace:(CGFloat)leftSpace;
- (void)qyFunc_setStyle:(BOOL)isMale;


- (instancetype)initWithFrame3:(CGRect)frame;
@property(nonatomic, assign) BOOL isMy;


@property(nonatomic, assign) BOOL isPlaying;


- (instancetype)initWithFrame4:(CGRect)frame;


- (instancetype)initWithFrame5:(CGRect)frame;
- (void)changeBG:(BOOL)isXdlm ;
@end

NS_ASSUME_NONNULL_END
