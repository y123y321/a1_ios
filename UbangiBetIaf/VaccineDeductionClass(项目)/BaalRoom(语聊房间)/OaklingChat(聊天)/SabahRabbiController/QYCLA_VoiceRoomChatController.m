
#import "QYCLA_VoiceRoomChatController.h"
#import "QYCLA_VoiceRoomMessageController.h"
#import "QYCLA_VoiceRoomChatFunctionView.h"
@interface QYCLA_VoiceRoomChatController ()
@property (nonatomic, weak) QYCLA_VoiceRoomMessageController *messageVc;
@property (nonatomic, weak) QYCLA_VoiceRoomChatFunctionView *qyParm_functionView;
@end

@implementation QYCLA_VoiceRoomChatController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    
    [self qyFunc_setUpView];
}

- (void)qyFunc_setUpView {
    
    QYCLA_VoiceRoomMessageController *messageVc = [[QYCLA_VoiceRoomMessageController alloc] init];
    messageVc.qyParm_isFull = true;
    [self addChildViewController:messageVc];
    [self.view addSubview:messageVc.view];
    self.messageVc = messageVc;
    
    
    QYCLA_VoiceRoomChatFunctionView *qyParm_functionView = [[QYCLA_VoiceRoomChatFunctionView alloc] init];
    [self.view addSubview:qyParm_functionView];
    self.qyParm_functionView = qyParm_functionView;
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    CGFloat functionViewH = kScaleWidth(36);
    CGFloat functionViewX = 0;
    CGFloat functionViewY = self.view.height - functionViewH - kScaleWidth(13) - kSafeAreaBottomHeight;
    CGFloat functionViewW = self.view.width;
    self.qyParm_functionView.frame = CGRectMake(functionViewX, functionViewY, functionViewW, functionViewH);
    
    
    CGFloat messageVcX = 0;
    CGFloat messageVcW = self.view.width;
    CGFloat messageVcY = kScaleWidth(10);
    CGFloat messageVcH = self.qyParm_functionView.top - messageVcY - kScaleWidth(15);
    self.messageVc.view.frame = CGRectMake(messageVcX, messageVcY, messageVcW, messageVcH);
        

}

- (void)dealloc {
    kLog(@"xxxxx销毁");
}

@end
