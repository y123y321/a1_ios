
#import "QYCLA_VoiceRoomChatFunctionView.h"

@interface QYCLA_VoiceRoomChatFunctionView ()

@property (nonatomic, weak) UIButton *qyParm_chatButton;
@property (nonatomic, weak) UIButton *qyParm_giftButton;
@end

@implementation QYCLA_VoiceRoomChatFunctionView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIButton *qyParm_chatButton = [[UIButton alloc] init];
    [qyParm_chatButton setTitle:@"请输入聊天内容" forState:UIControlStateNormal];
    [qyParm_chatButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_chatButton.layer.cornerRadius = kScaleWidth(16);
    qyParm_chatButton.layer.borderWidth = 0.5;
    qyParm_chatButton.layer.borderColor = kColor(0xe1e1e1).CGColor;
    qyParm_chatButton.layer.masksToBounds = YES;
    qyParm_chatButton.titleLabel.font = kGlobelMediumFont(12);
    [qyParm_chatButton addTarget:self action:@selector(qyFunc_chat) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_chatButton];
    self.qyParm_chatButton = qyParm_chatButton;
    
    UIButton *qyParm_giftButton = [[UIButton alloc] init];
    [qyParm_giftButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_function_gift")] forState:UIControlStateNormal];

    [qyParm_giftButton addTarget:self action:@selector(qyFunc_gift) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_giftButton];
    self.qyParm_giftButton = qyParm_giftButton;
    
}

- (void)qyFunc_chat {
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchChatRouter];
    
}

- (void)qyFunc_gift {
    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchGiftRouter];
    
}


- (void)layoutSubviews {
    
    [super layoutSubviews];
    
    CGFloat giftButtonW = kScaleWidth(35);
    CGFloat giftButtonH = kScaleWidth(35);
    CGFloat giftButtonX = self.width - giftButtonW - kMargin15;
    CGFloat giftButtonY = (self.height - giftButtonH) * 0.5;
    self.qyParm_giftButton.frame = CGRectMake(giftButtonX, giftButtonY, giftButtonW, giftButtonH);
    
    
    CGFloat chatButtonH = kScaleWidth(36);
    CGFloat chatButtonX = kMargin15;
    CGFloat chatButtonY = giftButtonY + (giftButtonH - chatButtonH) * 0.5;
    CGFloat chatButtonW = giftButtonX - kMargin16 - chatButtonX;
    self.qyParm_chatButton.frame = CGRectMake(chatButtonX, chatButtonY, chatButtonW, chatButtonH);
    
}

@end
