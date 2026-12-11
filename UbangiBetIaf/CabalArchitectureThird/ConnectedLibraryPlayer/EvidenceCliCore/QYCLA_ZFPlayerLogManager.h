// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#define ZFPlayerLog(format,...)  [QYCLA_ZFPlayerLogManager logWithFunction:__FUNCTION__ lineNumber:__LINE__ formatString:[NSString stringWithFormat:format, ##__VA_ARGS__]]

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface QYCLA_ZFPlayerLogManager : NSObject

+ (void)setLogEnable:(BOOL)enable;

+ (BOOL)getLogEnable;

+ (NSString *)version;

+ (void)logWithFunction:(const char *)function lineNumber:(int)lineNumber formatString:(NSString *)formatString;

@end
