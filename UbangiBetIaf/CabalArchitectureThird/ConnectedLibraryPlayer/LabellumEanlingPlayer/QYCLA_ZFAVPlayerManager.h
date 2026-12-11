// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>
#import "ZFPlayerMediaPlayback.h"
#import <AVFoundation/AVFoundation.h>

@interface QYCLA_ZFAVPlayerManager : NSObject <ZFPlayerMediaPlayback>

@property (nonatomic, strong, readonly) AVURLAsset *asset;
@property (nonatomic, strong, readonly) AVPlayerItem *qyParm_playerItem;
@property (nonatomic, strong, readonly) AVPlayer *player;
@property (nonatomic, assign) NSTimeInterval qyParm_timeRefreshInterval;
@property (nonatomic, strong) NSDictionary *qyParm_requestHeader;

@end
