//
//  CountdownClass.m
//  Saving
//
//  Created by Cat King之王 on 16/4/27.


#import "CountdownClass.h"
typedef void(^countdowmBlock)(double time);
//记录倒计时时间
@interface CountdownClass ()
@property (nonatomic,copy) countdowmBlock countdownMove;
@property (nonatomic,copy) countdowmBlock countdownEnd;
@property (nonatomic,assign) double time;
@end
@implementation CountdownClass

/*
 time:倒计时总时间
 countdownMove:倒计时进行中
 countdownEnd:倒计时结束
 */
+(void)CountdownTime:(double)time countdownMove:(countdowmBlock)countdownMove countdownEnd:(countdowmBlock)countdownEnd
{
    
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        // something
        NSArray *array = [NSArray arrayWithObjects:countdownMove,countdownEnd, nil];
        CountdownClass *countdown =[[CountdownClass alloc] init];
        countdown.time = time;
        [countdown performSelector:@selector(countdown:) withObject:array];
    });    
}

-(void)countdown:(NSArray *)array
{
    void(^countdownMove)(double time) = array[0];
    void(^countdownEnd)(double time) = array[1];
    if (_time==0) {
        
        countdownEnd(_time);
        return;
    }
    
    countdownMove(_time);
    _time--;
    
    //设置时间为1
    double delayInSeconds = 1.0;
    //创建一个调度时间,相对于默认时钟或修改现有的调度时间。
    dispatch_time_t delayInNanoSeconds =dispatch_time(DISPATCH_TIME_NOW, delayInSeconds * NSEC_PER_SEC);
    //推迟一秒秒执行的队列
    dispatch_queue_t concurrentQueue =dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    dispatch_after(delayInNanoSeconds, concurrentQueue, ^(void){
        [self performSelector:@selector(countdown:) onThread:[NSThread currentThread] withObject:@[countdownMove,countdownEnd] waitUntilDone:YES];
    });
}
@end
