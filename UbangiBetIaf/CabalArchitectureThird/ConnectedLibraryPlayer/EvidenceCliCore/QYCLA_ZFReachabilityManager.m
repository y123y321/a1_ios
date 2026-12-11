// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFReachabilityManager.h"
#if !TARGET_OS_WATCH
#import <netinet/in.h>
#import <netinet6/in6.h>
#import <arpa/inet.h>
#import <ifaddrs.h>
#import <netdb.h>
#import <CoreTelephony/CTTelephonyNetworkInfo.h>

NSString * const ZFReachabilityDidChangeNotification = @"com.ZFPlayer.reachability.change";
NSString * const ZFReachabilityNotificationStatusItem = @"ZFNetworkingReachabilityNotificationStatusItem";

typedef void (^ZFReachabilityStatusBlock)(ZFReachabilityStatus status);

NSString * ZFStringFromNetworkReachabilityStatus(ZFReachabilityStatus status) {
    switch (status) {
        case ZFReachabilityStatusNotReachable:
            return NSLocalizedStringFromTable(kHMD("Not Reachable"), kHMD("ZFPlayer"), nil);

        case ZFReachabilityStatusReachableViaWiFi:
            return NSLocalizedStringFromTable(kHMD("Reachable via WiFi"), kHMD("ZFPlayer"), nil);

        case ZFReachabilityStatusReachableVia2G:
            return NSLocalizedStringFromTable(kHMD("Reachable via 2G"), kHMD("ZFPlayer"), nil);

        case ZFReachabilityStatusReachableVia3G:
            return NSLocalizedStringFromTable(kHMD("Reachable via 3G"), kHMD("ZFPlayer"), nil);

        case ZFReachabilityStatusReachableVia4G:
            return NSLocalizedStringFromTable(kHMD("Reachable via 4G"), kHMD("ZFPlayer"), nil);

        case ZFReachabilityStatusUnknown:
        default:
            return NSLocalizedStringFromTable(kHMD("Unknown"), kHMD("ZFPlayer"), nil);

    }
}

static ZFReachabilityStatus ZFReachabilityStatusForFlags(SCNetworkReachabilityFlags flags) {
    BOOL isReachable = ((flags & kSCNetworkReachabilityFlagsReachable) != 0);
    BOOL needsConnection = ((flags & kSCNetworkReachabilityFlagsConnectionRequired) != 0);
    BOOL canConnectionAutomatically = (((flags & kSCNetworkReachabilityFlagsConnectionOnDemand ) != 0) || ((flags & kSCNetworkReachabilityFlagsConnectionOnTraffic) != 0));
    BOOL canConnectWithoutUserInteraction = (canConnectionAutomatically && (flags & kSCNetworkReachabilityFlagsInterventionRequired) == 0);
    BOOL isNetworkReachable = (isReachable && (!needsConnection || canConnectWithoutUserInteraction));
    
    ZFReachabilityStatus status = ZFReachabilityStatusUnknown;
    if (isNetworkReachable == NO) {
        status = ZFReachabilityStatusNotReachable;
    }
#if TARGET_OS_IPHONE
    else if ((flags & kSCNetworkReachabilityFlagsIsWWAN) != 0) {
        CTTelephonyNetworkInfo * info = [[CTTelephonyNetworkInfo alloc] init];
        NSString *currentRadioAccessTechnology = info.currentRadioAccessTechnology;
        if (currentRadioAccessTechnology) {
            if ([currentRadioAccessTechnology isEqualToString:CTRadioAccessTechnologyLTE]) {
                status = ZFReachabilityStatusReachableVia4G;
            } else if ([currentRadioAccessTechnology isEqualToString:CTRadioAccessTechnologyEdge] || [currentRadioAccessTechnology isEqualToString:CTRadioAccessTechnologyGPRS]) {
                status = ZFReachabilityStatusReachableVia2G;
            } else {
                status = ZFReachabilityStatusReachableVia3G;
            }
        }
    }
#endif
    else {
        status = ZFReachabilityStatusReachableViaWiFi;
    }
    return status;
    
}




static void ZFPostReachabilityStatusChange(SCNetworkReachabilityFlags flags, ZFReachabilityStatusBlock block) {
    ZFReachabilityStatus status = ZFReachabilityStatusForFlags(flags);
    dispatch_async(dispatch_get_main_queue(), ^{
        if (block) block(status);
        NSNotificationCenter *notificationCenter = [NSNotificationCenter defaultCenter];
        NSDictionary *userInfo = @{ ZFReachabilityNotificationStatusItem: @(status) };
        [notificationCenter postNotificationName:ZFReachabilityDidChangeNotification object:nil userInfo:userInfo];
    });
}

static void AFNetworkReachabilityCallback(SCNetworkReachabilityRef __unused target, SCNetworkReachabilityFlags flags, void *info) {
    ZFPostReachabilityStatusChange(flags, (__bridge ZFReachabilityStatusBlock)info);
}


static const void * ZFReachabilityRetainCallback(const void *info) {
    return Block_copy(info);
}

static void ZFReachabilityReleaseCallback(const void *info) {
    if (info) {
        Block_release(info);
    }
}

@interface QYCLA_ZFReachabilityManager ()

@property (readonly, nonatomic, assign) SCNetworkReachabilityRef qyParm_networkReachability;
@property (readwrite, nonatomic, assign) ZFReachabilityStatus qyParm_networkReachabilityStatus;
@property (readwrite, nonatomic, copy) ZFReachabilityStatusBlock qyParm_networkReachabilityStatusBlock;

@end

@implementation QYCLA_ZFReachabilityManager

+ (instancetype)sharedManager {
    static QYCLA_ZFReachabilityManager *_sharedManager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedManager = [self manager];
    });
    return _sharedManager;
}

+ (instancetype)managerForDomain:(NSString *)domain {
    SCNetworkReachabilityRef reachability = SCNetworkReachabilityCreateWithName(kCFAllocatorDefault, [domain UTF8String]);
    QYCLA_ZFReachabilityManager *manager = [[self alloc] initWithReachability:reachability];
    CFRelease(reachability);
    return manager;
}

+ (instancetype)managerForAddress:(const void *)address {
    SCNetworkReachabilityRef reachability = SCNetworkReachabilityCreateWithAddress(kCFAllocatorDefault, (const struct sockaddr *)address);
    QYCLA_ZFReachabilityManager *manager = [[self alloc] initWithReachability:reachability];
    CFRelease(reachability);
    return manager;
}

+ (instancetype)manager {
#if (defined(__IPHONE_OS_VERSION_MIN_REQUIRED) && __IPHONE_OS_VERSION_MIN_REQUIRED >= 90000) || (defined(__MAC_OS_X_VERSION_MIN_REQUIRED) && __MAC_OS_X_VERSION_MIN_REQUIRED >= 101100)
    struct sockaddr_in6 address;
    bzero(&address, sizeof(address));
    address.sin6_len = sizeof(address);
    address.sin6_family = AF_INET6;
#else
    struct sockaddr_in address;
    bzero(&address, sizeof(address));
    address.sin_len = sizeof(address);
    address.sin_family = AF_INET;
#endif
    return [self managerForAddress:&address];
}

- (instancetype)initWithReachability:(SCNetworkReachabilityRef)reachability {
    self = [super init];
    if (!self) {
        return nil;
    }
    _qyParm_networkReachability = CFRetain(reachability);
    self.qyParm_networkReachabilityStatus = ZFReachabilityStatusUnknown;
    
    return self;
}

- (instancetype)init NS_UNAVAILABLE
{
    return nil;
}

- (void)dealloc {
    [self stopMonitoring];
    if (_qyParm_networkReachability != NULL) {
        CFRelease(_qyParm_networkReachability);
    }
}


- (BOOL)isReachable {
    return [self isReachableViaWWAN] || [self isReachableViaWiFi];
}

- (BOOL)isReachableViaWWAN {
    return (self.qyParm_networkReachabilityStatus == ZFReachabilityStatusReachableVia2G ||self.qyParm_networkReachabilityStatus == ZFReachabilityStatusReachableVia3G || self.qyParm_networkReachabilityStatus == ZFReachabilityStatusReachableVia4G);
}

- (BOOL)isReachableViaWiFi {
    return self.qyParm_networkReachabilityStatus == ZFReachabilityStatusReachableViaWiFi;
}


- (void)startMonitoring {
    [self stopMonitoring];
    if (!self.qyParm_networkReachability) {
        return;
    }
    
    __weak __typeof(self)weakSelf = self;
    ZFReachabilityStatusBlock qyParm_callback = ^(ZFReachabilityStatus status) {
        __strong __typeof(weakSelf)strongSelf = weakSelf;
        strongSelf.qyParm_networkReachabilityStatus = status;
        if (strongSelf.qyParm_networkReachabilityStatusBlock) {
            strongSelf.qyParm_networkReachabilityStatusBlock(status);
        }
    };
    
    SCNetworkReachabilityContext context = {0, (__bridge void *)qyParm_callback, ZFReachabilityRetainCallback, ZFReachabilityReleaseCallback, NULL};
    SCNetworkReachabilitySetCallback(self.qyParm_networkReachability, AFNetworkReachabilityCallback, &context);
    SCNetworkReachabilityScheduleWithRunLoop(self.qyParm_networkReachability, CFRunLoopGetMain(), kCFRunLoopCommonModes);
    
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_BACKGROUND, 0),^{
        SCNetworkReachabilityFlags flags;
        if (SCNetworkReachabilityGetFlags(self.qyParm_networkReachability, &flags)) {
            ZFPostReachabilityStatusChange(flags, qyParm_callback);
        }
    });
}

- (void)stopMonitoring {
    if (!self.qyParm_networkReachability) {
        return;
    }
    
    SCNetworkReachabilityUnscheduleFromRunLoop(self.qyParm_networkReachability, CFRunLoopGetMain(), kCFRunLoopCommonModes);
}


- (NSString *)localizedNetworkReachabilityStatusString {
    return ZFStringFromNetworkReachabilityStatus(self.qyParm_networkReachabilityStatus);
}


- (void)setReachabilityStatusChangeBlock:(void (^)(ZFReachabilityStatus status))block {
    self.qyParm_networkReachabilityStatusBlock = block;
}


+ (NSSet *)keyPathsForValuesAffectingValueForKey:(NSString *)key {
    if ([key isEqualToString:kHMD("reachable")] || [key isEqualToString:kHMD("reachableViaWWAN")] || [key isEqualToString:kHMD("reachableViaWiFi")]) {

        return [NSSet setWithObject:kHMD("networkReachabilityStatus")];

    }
    return [super keyPathsForValuesAffectingValueForKey:key];
}

@end
#endif
