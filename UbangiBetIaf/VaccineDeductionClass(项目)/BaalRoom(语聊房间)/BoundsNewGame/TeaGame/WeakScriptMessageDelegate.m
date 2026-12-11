//
//  TFWeakScriptMessageHandler.m
//  ChatFriend
//
//  Created by cat king on 2022/1/12.
//

#import "WeakScriptMessageDelegate.h"

@implementation WeakScriptMessageDelegate


- (instancetype)initWithDelegate:(id<WKScriptMessageHandler>)scriptDelegate{
    self = [super init];
    if (self) {
        _scriptDelegate = scriptDelegate;
    }
    return self;
}

- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message{
    if ([self.scriptDelegate respondsToSelector:@selector(userContentController:didReceiveScriptMessage:) ]) {
        [self.scriptDelegate userContentController:userContentController didReceiveScriptMessage:message];
    }
}

@end
