// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )


#import <Foundation/Foundation.h>
#import "ZFPlayerMediaPlayback.h"
#if __has_include(<KSYMediaPlayer/KSYMediaPlayer.h>)
#import <KSYMediaPlayer/KSYMediaPlayer.h>

@interface QYCLA_KSMediaPlayerManager : NSObject <ZFPlayerMediaPlayback>

@property (nonatomic, strong, readonly) KSYMoviePlayerController *player;

@property (nonatomic, assign) NSTimeInterval qyParm_timeRefreshInterval;

@end

#endif
