//
//  WKWebView+TFWebCustomer.m
//  QYPUCT
//
//  Created by panda on 6/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "WKWebView+TFWebCustomer.h"

@implementation WKWebView (TFWebCustomer)
+ (void)load
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        Method originalMethod1 = class_getClassMethod(self, @selector(handlesURLScheme:));
        Method swizzledMethod1 = class_getClassMethod(self, @selector(bbhandlesURLScheme:));
        method_exchangeImplementations(originalMethod1, swizzledMethod1);
    });
}
 
+ (BOOL)bbhandlesURLScheme:(NSString *)urlScheme {
    if ([urlScheme isEqualToString:@"http"] ||
        [urlScheme isEqualToString:@"https"]) {
        return NO;  //这里让返回NO,不走系统断言，走自己的handler处理
    } else {
        return [self bbhandlesURLScheme:urlScheme];
    }
}
@end
