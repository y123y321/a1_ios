
#import "KSocketManager.h"
#import <SRWebSocket.h>


@interface KSocketManager ()<SRWebSocketDelegate>
 
@property(nonatomic, strong) SRWebSocket *webSocket;
 
@property(nonatomic, weak) NSTimer *timer;
 
@property(nonatomic, strong) NSTimer *pingTimer;  
 
 
@property(nonatomic, assign) NSUInteger currentCount;  

@property(nonatomic, copy) NSString *waitStr;

@end
 
 
@implementation KSocketManager
 
+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    static KSocketManager *instance = nil;
    dispatch_once(&onceToken,^{
        instance = [[super allocWithZone:NULL] init];
        instance.overtime = 5;
        instance.reconnectCount = NSUIntegerMax;
        
    });
    return instance;
}
 
+ (id)allocWithZone:(struct _NSZone *)zone{
    return [self sharedInstance];
}
 



- (void)connect {
    [self.webSocket close];
    self.webSocket.delegate = nil;
    
    self.webSocket = [[SRWebSocket alloc] initWithURLRequest:[NSURLRequest requestWithURL:[NSURL URLWithString:self.urlString]]];
    self.webSocket.delegate = self;
    
    self.status = HXSocketStatusConnecting;
    
    [self.webSocket open];
}
 



- (void)close {
    [self.webSocket close];
    self.webSocket = nil;
    
    [self.timer invalidate];
    self.timer = nil;
}
 



- (void)reconnect {
    
    if (self.currentCount < self.reconnectCount) {
        
        self.currentCount ++;
        
        kLog(@"%lf秒后进行第%zd次重试连接……",self.overtime,self.currentCount);
        
        NSTimer *timer = [NSTimer scheduledTimerWithTimeInterval:self.overtime target:self selector:@selector(connect) userInfo:nil repeats:NO];
        [[NSRunLoop currentRunLoop] addTimer:timer forMode:NSRunLoopCommonModes];
        self.timer = timer;
    }
    else{
        kLog(@"重连次数已用完……");
        
        if (self.timer) {
            [self.timer invalidate];
            self.timer = nil;
        }
    }
}
 



- (void)sendMessage:(NSString *)message {
    
    if (message) {
        NSError *error;
        [self.webSocket sendString: message error:&error];
        if (error) {
            kLog(@"发送消息失败！");
        }else
        {
            kLog(@"消息已发送%@",message);
        }
    }
}
 



- (void)sendPingMessage {
    
    NSError *error;
    [self.webSocket sendPing:[NSData data] error:&error];
    if (error) {
        kLog(@"发送心跳包失败！");
    }else
    {
        kLog(@"发送心跳包");
    }
}


- (void)sendMessage2:(NSString *)message{
    if (self.status == HXSocketStatusConnected) {
        [self sendMessage:message];
    }else{
        self.waitStr = message;
    }
}
 
 



- (void)webSocket:(SRWebSocket *)webSocket didReceiveMessageWithString:(NSString *)string {
    
    kLog(@"收到信息：%@",string);
    if (self.backMsg) {
        NSDictionary *dic = [QYCLA_YZEGlobalTool qyFunc_convertJsonStringIntoObjectWithJsonString:string];
        self.backMsg(dic);
        self.backMsg = NULL;
    }
}
 



- (void)webSocketDidOpen:(SRWebSocket *)webSocket {
    
    kLog(@"已链接服务器：%@",webSocket.url);
    
    self.currentCount = 0;
    
    self.status = HXSocketStatusConnected;
    
    if (self.waitStr.isNotBlank) {
        [self sendMessage:self.waitStr];
        self.waitStr = @"";

    }
}
 



- (void)webSocket:(SRWebSocket *)webSocket didFailWithError:(NSError *)error {
    
    kLog(@"链接失败：%@",error.localizedDescription);
    
    self.status = HXSocketStatusFailed;
    
    [self reconnect];
}
 



- (void)webSocket:(SRWebSocket *)webSocket didCloseWithCode:(NSInteger)code reason:(nullable NSString *)reason wasClean:(BOOL)wasClean {
    
    kLog(@"链接已关闭：code:%zd   reason:%@",code,reason);
    
    if (code == SRStatusCodeNormal) {
        self.status = HXSocketStatusClosedByUser;
    }else
    {
        self.status = HXSocketStatusClosedByServer;
        
        [self reconnect];
    }
}
 



- (void)webSocket:(SRWebSocket *)webSocket didReceivePingWithData:(nullable NSData *)data {
    
    kLog(@"收到 Ping");
}
 



- (void)webSocket:(SRWebSocket *)webSocket didReceivePong:(nullable NSData *)pongData {
    
    kLog(@"收到 Pong");
}
 
@end
