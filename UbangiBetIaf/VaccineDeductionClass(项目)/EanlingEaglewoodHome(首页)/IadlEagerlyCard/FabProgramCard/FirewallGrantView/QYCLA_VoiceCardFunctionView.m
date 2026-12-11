
#import "QYCLA_VoiceCardFunctionView.h"

@interface QYCLA_VoiceCardFunctionView ()

@property (nonatomic, weak) UIButton *qyParm_donotLike;
@property (nonatomic, weak) UIButton *qyParm_like;
@property (nonatomic, weak) UIButton *qyParm_chatButton;

@end

@implementation QYCLA_VoiceCardFunctionView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIButton *qyParm_donotLike = [[UIButton alloc] init];
    [qyParm_donotLike setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_donot_like")] forState:UIControlStateNormal];

    [qyParm_donotLike addTarget:self action:@selector(qyFunc_donotLike) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_donotLike];
    self.qyParm_donotLike = qyParm_donotLike;
    
    UIButton *qyParm_like = [[UIButton alloc] init];
    [qyParm_like setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_like")] forState:UIControlStateNormal];

    [qyParm_like addTarget:self action:@selector(qyFunc_like) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_like];
    self.qyParm_like = qyParm_like;
    
    UIButton *qyParm_chatButton = [[UIButton alloc] init];
    [qyParm_chatButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_chat")] forState:UIControlStateNormal];

    [qyParm_chatButton addTarget:self action:@selector(qyFunc_chat) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_chatButton];
    self.qyParm_chatButton = qyParm_chatButton;
    
}

- (void)qyFunc_setButtonEnable:(BOOL)enbble {
    
    self.qyParm_donotLike.userInteractionEnabled = enbble;
    self.qyParm_like.userInteractionEnabled = enbble;
}

- (void)qyFunc_donotLike {
    
    [self qyFunc_setButtonEnable:NO];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchDonotLikeWithFunctionView:)]) {
        [self.delegate qyFunc_didTouchDonotLikeWithFunctionView:self];
    }
    
}

- (void)qyFunc_like {
    
    [self qyFunc_setButtonEnable:NO];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchLikeWithFunctionView:)]) {
        [self.delegate qyFunc_didTouchLikeWithFunctionView:self];
    }
}

- (void)qyFunc_chat {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchChatWithFunctionView:)]) {
        [self.delegate qyFunc_didTouchChatWithFunctionView:self];
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];

    
    CGFloat chatButtonH = kScaleWidth(44);

    CGFloat chatButtonW = kScaleWidth(106);
    CGFloat chatButtonX = (self.width - chatButtonW) * 0.5;
    CGFloat chatButtonY = (self.height - chatButtonH) * 0.5;
    self.qyParm_chatButton.frame = CGRectMake(chatButtonX, chatButtonY, chatButtonW, chatButtonH);
    
    
    CGFloat donotLikeW = kScaleWidth(44);
    CGFloat donotLikeH = kScaleWidth(44);
    CGFloat donotLikeX = kScaleWidth(35);
    CGFloat donotLikeY = chatButtonY + (chatButtonH - donotLikeH) * 0.5;
    self.qyParm_donotLike.frame = CGRectMake(donotLikeX, donotLikeY, donotLikeW, donotLikeH);
 
    
    CGFloat likeW = kScaleWidth(44);
    CGFloat likeH = kScaleWidth(44);
    CGFloat likeX = self.width - likeW - kScaleWidth(35);
    CGFloat likeY = chatButtonY + (chatButtonH - donotLikeH) * 0.5;
    self.qyParm_like.frame = CGRectMake(likeX, likeY, likeW, likeH);
    
}

@end
