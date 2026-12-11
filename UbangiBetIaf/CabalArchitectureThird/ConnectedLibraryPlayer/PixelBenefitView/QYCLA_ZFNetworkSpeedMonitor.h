// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>

extern NSString *const ZFDownloadNetworkSpeedNotificationKey;
extern NSString *const ZFUploadNetworkSpeedNotificationKey;
extern NSString *const ZFNetworkSpeedNotificationKey;

@interface QYCLA_ZFNetworkSpeedMonitor : NSObject

@property (nonatomic, copy, readonly) NSString *qyParm_downloadNetworkSpeed;
@property (nonatomic, copy, readonly) NSString *qyParm_uploadNetworkSpeed;

- (void)startNetworkSpeedMonitor;
- (void)stopNetworkSpeedMonitor;

@end
