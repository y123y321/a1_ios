
#import <Foundation/Foundation.h>

typedef enum : NSUInteger {
    XZTimeCountdownTimeTypeHHMM,
    XZTimeCountdownTimeTypeMMSS,
    XZTimeCountdownTimeTypeHHMMSS,
    XZTimeCountdownTimeTypeSS,
    
    XZTimeCountdownTimeTypeMM_SS
} XZTimeCountdownTimeType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZTimeCountdown : NSObject

+ (instancetype)qyFunc_sharedTime;

- (void)StarTime:(NSInteger)time qyParm_timeCallBack:(void (^)(NSString *time))qyParm_timeCallBack type:(XZTimeCountdownTimeType)type;

- (void)StarTime:(NSInteger)time qyParm_timeCallBack:(void (^)(NSString *time,NSInteger second))qyParm_timeCallBack;
- (void)stop;

@end

NS_ASSUME_NONNULL_END
