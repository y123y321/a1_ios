// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import <Foundation/Foundation.h>
#if !TARGET_OS_WATCH
#import <SystemConfiguration/SystemConfiguration.h>

typedef NS_ENUM(NSInteger, ZFReachabilityStatus) {
    ZFReachabilityStatusUnknown          = -1,
    ZFReachabilityStatusNotReachable     = 0,
    ZFReachabilityStatusReachableViaWiFi = 1,
    ZFReachabilityStatusReachableVia2G   = 2,
    ZFReachabilityStatusReachableVia3G   = 3,
    ZFReachabilityStatusReachableVia4G   = 4,
};

NS_ASSUME_NONNULL_BEGIN




@interface QYCLA_ZFReachabilityManager : NSObject




@property (readonly, nonatomic, assign) ZFReachabilityStatus qyParm_networkReachabilityStatus;




@property (readonly, nonatomic, assign, getter = isReachable) BOOL qyParm_reachable;




@property (readonly, nonatomic, assign, getter = isReachableViaWWAN) BOOL qyParm_reachableViaWWAN;




@property (readonly, nonatomic, assign, getter = isReachableViaWiFi) BOOL qyParm_reachableViaWiFi;





+ (instancetype)sharedManager;




+ (instancetype)manager;




+ (instancetype)managerForDomain:(NSString *)domain;




+ (instancetype)managerForAddress:(const void *)address;




- (instancetype)initWithReachability:(SCNetworkReachabilityRef)reachability NS_DESIGNATED_INITIALIZER;





- (void)startMonitoring;




- (void)stopMonitoring;





- (NSString *)localizedNetworkReachabilityStatusString;





- (void)setReachabilityStatusChangeBlock:(nullable void (^)(ZFReachabilityStatus status))block;

@end


FOUNDATION_EXPORT NSString * const ZFReachabilityDidChangeNotification;
FOUNDATION_EXPORT NSString * const ZFReachabilityNotificationStatusItem;





FOUNDATION_EXPORT NSString * ZFStringFromNetworkReachabilityStatus(ZFReachabilityStatus status);

NS_ASSUME_NONNULL_END
#endif
