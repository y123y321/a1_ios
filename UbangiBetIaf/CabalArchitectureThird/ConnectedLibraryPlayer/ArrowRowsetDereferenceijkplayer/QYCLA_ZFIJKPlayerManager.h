// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>
#import "ZFPlayerMediaPlayback.h"
#if __has_include(<IJKMediaFramework/IJKMediaFramework.h>)
#import <IJKMediaFramework/IJKMediaFramework.h>

@interface QYCLA_ZFIJKPlayerManager : NSObject <ZFPlayerMediaPlayback>

@property (nonatomic, strong, readonly) IJKFFMoviePlayerController *player;

@property (nonatomic, strong, readonly) IJKFFOptions *options;

@property (nonatomic, assign) NSTimeInterval qyParm_timeRefreshInterval;

@end

#endif
