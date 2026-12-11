
typedef  void(^PDDelayedBlockHandle)(BOOL cancel);

#import "QYCLA_YZEDelayTool.h"

@interface QYCLA_YZEDelayTool ()


@property (nonatomic, copy) PDDelayedBlockHandle qyParm_delayedBlockHandle;
@end

@implementation QYCLA_YZEDelayTool


+ (instancetype)qyParm_delayTool {
    
    QYCLA_YZEDelayTool *qyParm_tool = [[QYCLA_YZEDelayTool alloc] init];
    
    return qyParm_tool;
}

- (void)qyParm_delayWithTime:(CGFloat)time handler:(dispatch_block_t)handler {
    
    _qyParm_delayedBlockHandle = perform_block_after_delay(time, handler);
    
}

- (void)qyParm_cancelDelay {
    
    cancel_delayed_block(_qyParm_delayedBlockHandle);
    
}

static PDDelayedBlockHandle perform_block_after_delay(CGFloat seconds, dispatch_block_t block) {
    if (block == nil) {
        return nil;
    }
      
    __block dispatch_block_t blockToExecute = [block copy];
    __block PDDelayedBlockHandle delayHandleCopy = nil;
      
    PDDelayedBlockHandle delayHandle = ^(BOOL cancel) {
        if (!cancel && blockToExecute) {
            blockToExecute();
        }
          
#if !__has_feature(objc_arc)
        [blockToExecute release];
        [delayHandleCopy release];
#endif
          
        blockToExecute = nil;
        delayHandleCopy = nil;
    };
    delayHandleCopy = [delayHandle copy];
      
   
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, seconds * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
        if (nil != delayHandleCopy) {
            delayHandleCopy(NO);
        }

    });
      
    return delayHandleCopy;
}

static void cancel_delayed_block(PDDelayedBlockHandle delayedHandle) {
    if (nil == delayedHandle) {
        return;
    }
      
    dispatch_async(dispatch_get_main_queue(), ^{
        delayedHandle(YES);
    });
}


@end
