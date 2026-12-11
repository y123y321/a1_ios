// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>
#import <MediaPlayer/MPMusicPlayerController.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, ZFPlayerBackgroundState) {
    ZFPlayerBackgroundStateForeground,  
    ZFPlayerBackgroundStateBackground,  
};

@interface QYCLA_ZFPlayerNotification : NSObject

@property (nonatomic, readonly) ZFPlayerBackgroundState qyParm_backgroundState;

@property (nonatomic, copy, nullable) void(^qyParm_willResignActive)(QYCLA_ZFPlayerNotification *registrar);

@property (nonatomic, copy, nullable) void(^qyParm_didBecomeActive)(QYCLA_ZFPlayerNotification *registrar);

@property (nonatomic, copy, nullable) void(^qyParm_newDeviceAvailable)(QYCLA_ZFPlayerNotification *registrar);

@property (nonatomic, copy, nullable) void(^qyParm_oldDeviceUnavailable)(QYCLA_ZFPlayerNotification *registrar);

@property (nonatomic, copy, nullable) void(^qyParm_categoryChange)(QYCLA_ZFPlayerNotification *registrar);

@property (nonatomic, copy, nullable) void(^qyParm_volumeChanged)(float volume);

@property (nonatomic, copy, nullable) void(^qyParm_audioInterruptionCallback)(AVAudioSessionInterruptionType interruptionType);

- (void)addNotification;

- (void)removeNotification;

@end

NS_ASSUME_NONNULL_END
