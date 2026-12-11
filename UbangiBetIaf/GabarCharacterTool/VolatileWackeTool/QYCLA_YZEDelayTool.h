
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZEDelayTool : NSObject


+ (instancetype)qyParm_delayTool;

- (void)qyParm_delayWithTime:(CGFloat)time handler:(dispatch_block_t)handler;

- (void)qyParm_cancelDelay;
@end

NS_ASSUME_NONNULL_END
