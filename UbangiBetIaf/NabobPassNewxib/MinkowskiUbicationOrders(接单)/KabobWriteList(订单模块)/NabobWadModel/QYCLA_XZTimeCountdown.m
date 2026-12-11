
#import "QYCLA_XZTimeCountdown.h"


@implementation QYCLA_XZTimeCountdown {
    dispatch_source_t _timer;
    NSMutableArray <NSString *>*timeArr;
}

+ (instancetype)qyFunc_sharedTime {
    static QYCLA_XZTimeCountdown *_sharedSingleton = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedSingleton = [[super allocWithZone:NULL] init];
    });
    return _sharedSingleton;
}


- (void)stop {
    if (_timer!=nil) {
        dispatch_source_cancel(_timer);
        _timer = nil;
        timeArr = nil;
    }
}

- (void)StarTime:(NSInteger)time qyParm_timeCallBack:(nonnull void (^)(NSString * _Nonnull))qyParm_callBack type:(XZTimeCountdownTimeType)type {
    
    timeArr = [@[] mutableCopy];
    
    if (_timer==nil) {
        __block NSInteger timeout = time; 
        
        if (timeout!=0) {
            dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
            _timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0,queue);
            dispatch_source_set_timer(_timer,dispatch_walltime(NULL, 0),1.0*NSEC_PER_SEC, 0); 
            dispatch_source_set_event_handler(_timer, ^{
                if(timeout<=0){ 

                    dispatch_source_cancel(_timer);
                    _timer = nil;
                    dispatch_async(dispatch_get_main_queue(), ^{
                        qyParm_callBack(@"0");




                    });
                }else{
                    int days = (int)(timeout/(3600*24));
                    if (days==0) {

                    }
                    int hours = (int)((timeout-days*24*3600)/3600);
                    int minute = (int)(timeout-days*24*3600-hours*3600)/60;
                    int second = timeout-days*24*3600-hours*3600-minute*60;
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [timeArr removeAllObjects];
                        if (days==0) {
                           [timeArr addObject:[NSString stringWithFormat:@"0%d天",days]];
                        }else{
                            [timeArr addObject:[NSString stringWithFormat:@"%d天",days]];
                        }
                        if (hours<10) {
                            [timeArr addObject:[NSString stringWithFormat:@"0%d时",hours]];
                        }else{
                            [timeArr addObject:[NSString stringWithFormat:@"%d时",hours]];
                        }
                        if (minute<10) {
                            [timeArr addObject:[NSString stringWithFormat:@"0%d分",minute]];
                        }else{
                            [timeArr addObject:[NSString stringWithFormat:@"%d分",minute]];
                        }
                        if (second<10) {
                            [timeArr addObject:[NSString stringWithFormat:@"0%d秒",second]];
                        }else{
                            [timeArr addObject:[NSString stringWithFormat:@"%d秒",second]];
                        }
                        
                        if (type == XZTimeCountdownTimeTypeHHMM) {
                            qyParm_callBack(kstrForMat(timeArr[1], timeArr[2]));
                        } else if (type == XZTimeCountdownTimeTypeMMSS) {
                            qyParm_callBack(kstrForMat(timeArr[2], timeArr[3]));

                        } else if (type == XZTimeCountdownTimeTypeHHMMSS) {
                            qyParm_callBack([NSString stringWithFormat:@"%@%@%@",timeArr[1],timeArr[2], timeArr[3]]);

                        } else if (type == XZTimeCountdownTimeTypeSS){
                            qyParm_callBack([NSString stringWithFormat:@"%@",@(timeout)]);
                        } else if (type == XZTimeCountdownTimeTypeMM_SS){
                            NSString *str = kstrForMat(timeArr[2], timeArr[3]);
                            str = [str stringByReplacingOccurrencesOfString:@"分" withString:@":"];
                            str = [str stringByReplacingOccurrencesOfString:@"秒" withString:@""];
                            qyParm_callBack(str);
                        }
                    });
                    timeout--;
                }
            });
            dispatch_resume(_timer);
        }
    }
    
}

- (void)StarTime:(NSInteger)time qyParm_timeCallBack:(void (^)(NSString * _Nonnull, NSInteger))qyParm_callBack{
        
    timeArr = [@[] mutableCopy];
    
    if (_timer==nil) {
        __block NSInteger timeout = time; 
        
        if (timeout!=0) {
            dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
            _timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0,queue);
            dispatch_source_set_timer(_timer,dispatch_walltime(NULL, 0),1.0*NSEC_PER_SEC, 0); 
            dispatch_source_set_event_handler(_timer, ^{
                if(timeout<=0){ 

                    dispatch_source_cancel(_timer);
                    _timer = nil;
                    dispatch_async(dispatch_get_main_queue(), ^{
                        qyParm_callBack(@"0",0);




                    });
                }else{
                    int days = (int)(timeout/(3600*24));
                    if (days==0) {

                    }
                    int hours = (int)((timeout-days*24*3600)/3600);
                    int minute = (int)(timeout-days*24*3600-hours*3600)/60;
                    int second = timeout-days*24*3600-hours*3600-minute*60;
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [timeArr removeAllObjects];
                        if (days==0) {
                           [timeArr addObject:[NSString stringWithFormat:@"0%d天",days]];
                        }else{
                            [timeArr addObject:[NSString stringWithFormat:@"%d天",days]];
                        }
                        if (hours<10) {
                            [timeArr addObject:[NSString stringWithFormat:@"0%d时",hours]];
                        }else{
                            [timeArr addObject:[NSString stringWithFormat:@"%d时",hours]];
                        }
                        if (minute>0) {
                            [timeArr addObject:[NSString stringWithFormat:@"%d分",minute]];
                        }else{
                            [timeArr addObject:@""];




                        }
                        if (second<10) {
                            [timeArr addObject:[NSString stringWithFormat:@"0%d秒",second]];
                        }else{
                            [timeArr addObject:[NSString stringWithFormat:@"%d秒",second]];
                        }
                        qyParm_callBack(kstrForMat(timeArr[2], timeArr[3]),minute*60+second);
                    });
                    timeout--;
                }
            });
            dispatch_resume(_timer);
        }
    }

}


@end
