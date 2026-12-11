//
//  CountdownClass.h
//  Saving
//
//  Created by Cat King之王 on 16/4/27.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
@interface CountdownClass : NSObject
/*
 time:倒计时总时间
 countdownMove:倒计时进行中
 countdownEnd:倒计时结束
 */
+(void)CountdownTime:(double)time countdownMove:(void(^)(double time))countdownMove countdownEnd:(void(^)(double time))countdownEnd;
@end
