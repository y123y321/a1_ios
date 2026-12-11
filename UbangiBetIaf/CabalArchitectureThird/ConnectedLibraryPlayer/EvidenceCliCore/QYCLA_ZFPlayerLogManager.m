// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "QYCLA_ZFPlayerLogManager.h"

static BOOL kLogEnable = NO;

@implementation QYCLA_ZFPlayerLogManager

+ (void)setLogEnable:(BOOL)enable {
    kLogEnable = enable;
}

+ (BOOL)getLogEnable {
    return kLogEnable;
}

+ (NSString *)version {
    return kHMD("3.2.12");

}

+ (void)logWithFunction:(const char *)function lineNumber:(int)lineNumber formatString:(NSString *)formatString {
    if ([self getLogEnable]) {
        kLog(@"%s[%d]%@", function, lineNumber, formatString);
    }
}

@end
