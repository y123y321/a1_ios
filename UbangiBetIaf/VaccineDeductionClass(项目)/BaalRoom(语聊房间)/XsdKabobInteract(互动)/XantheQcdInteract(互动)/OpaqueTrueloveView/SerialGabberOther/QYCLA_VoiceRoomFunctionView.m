



#import "QYCLA_VoiceRoomFunctionView.h"
#import "QYCLA_GradientButton.h"
#import "PPBadgeView.h"
@interface QYCLA_VoiceRoomFunctionView ()

@property (nonatomic, weak) UIButton *qyParm_chatButton;
@property (nonatomic, weak) UIButton *qyParm_moreButton;
@property (nonatomic, weak) UIButton *qyParm_privateChatButton;
@property (nonatomic, weak) UIButton *qyParm_queueNumberButton;
@property (nonatomic, weak) UIButton *qyParm_onMicButton;
@property (nonatomic, weak) UIButton *qyParm_offMicButton;

@property (nonatomic, strong) UIButton *qyParm_topicBtn;

@property (nonatomic, strong) SDAnimatedImageView *qyParm_gift_imgView;

@property (nonatomic, weak) UIButton *qyParm_orderButton;
@property (nonatomic, weak) UIButton *qyParm_auditionButton;
@property (nonatomic, strong) UILabel *qyParm_orderCountLabel;
@property (nonatomic, strong) UILabel *qyParm_auditionCountLabel;
@end

@implementation QYCLA_VoiceRoomFunctionView

+ (instancetype)qyParm_functionView {
    
    QYCLA_VoiceRoomFunctionView *view = [[QYCLA_VoiceRoomFunctionView alloc] init];
    
    return view;
    
}

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addObeserver];
        
        [self qyFunc_addRouter];
    }
    return self;
}

- (void)qyFunc_addRouter {
    
    
    
}

- (void)qyFunc_addObeserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didReceiveNormalMessage:) name:qyParm_MCOPrivateChatSendByOtherSuccessNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_voiceRoomPrivateChatListHide) name:qyParm_MCOVoiceRoomPrivateChatListHideNotification object:nil];
    
    MJWeakSelf;

    [QYCLA_MGJRouter registerURLPattern:@"wqw://vc/showCardAnim" toHandler:^(NSDictionary *routerParameters) {



        [weakSelf qyFunc_showEggAnimation];
    }];

    [QYCLA_MGJRouter registerURLPattern:@"wqw://vc/hideCardAnim" toHandler:^(NSDictionary *routerParameters) {



        [weakSelf qyFunc_removeEggAnimation];
    }];
}

- (void)qyFunc_voiceRoomPrivateChatListHide {
    
    self.qyParm_privateChatButton.selected = NO;
}

- (void)qyFunc_didReceiveNormalMessage:(NSNotification *)noti {
    
    self.qyParm_privateChatButton.selected = YES;
}


- (void)qyFunc_setUpView {
    
    UIButton *qyParm_chatButton = [[UIButton alloc] init];
    [qyParm_chatButton setBackgroundColor:kRGBColor(0x000000, 0.2)];
    qyParm_chatButton.tag = YZEVoiceRoomFunctionViewChat;
    [qyParm_chatButton setTitleColor:kRGBColor(0xffffff, 1) forState:UIControlStateNormal];
    [qyParm_chatButton.titleLabel setFont:kGlobelMediumFont(12)];
    [qyParm_chatButton setTitle:@"聊一聊" forState:UIControlStateNormal];
    [qyParm_chatButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_chatButton];
    self.qyParm_chatButton = qyParm_chatButton;
    qyParm_chatButton.layer.cornerRadius = kScaleWidth(15);
    qyParm_chatButton.layer.masksToBounds = true;
    
    
    UIButton *qyParm_privateChatButton = [[UIButton alloc] init];
    [qyParm_privateChatButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_function_pravate_chat")] forState:UIControlStateNormal];
    [qyParm_privateChatButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_function_pravate_chat_unread")] forState:UIControlStateSelected];
    qyParm_privateChatButton.tag = YZEVoiceRoomFunctionViewPrivateChat;
    [qyParm_privateChatButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_privateChatButton];
    self.qyParm_privateChatButton = qyParm_privateChatButton;
    
    
    
    
    UIButton *setMuteButton = [[UIButton alloc] init];
    [setMuteButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_function_mic_open")] forState:UIControlStateNormal];

    [setMuteButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_function_mic_close")] forState:UIControlStateSelected];
    setMuteButton.tag = YZEVoiceRoomFunctionViewSetMute;
    [setMuteButton addTarget:self action:@selector(buttonClick2:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:setMuteButton];
    self.setMuteButton = setMuteButton;
    
    
    
    
    UIButton *qyParm_remoteVoiceButton = [[UIButton alloc] init];
    [self addSubview:qyParm_remoteVoiceButton];
    qyParm_remoteVoiceButton.hidden = true;
    self.qyParm_remoteVoiceButton = qyParm_remoteVoiceButton;
    
    UIButton *faceBtn = [UIButton new];
    [faceBtn setImage:kIMAGEMake(kHMD("room_function_face")) forState:UIControlStateNormal];
    faceBtn.tag = YZEVoiceRoomFunctionViewFace;
    [faceBtn addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:faceBtn];
    self.qyParm_faceButton = faceBtn;
    
    UIButton *qyParm_moreButton = [[UIButton alloc] init];
    [qyParm_moreButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_function_more")] forState:UIControlStateNormal];

    qyParm_moreButton.tag = YZEVoiceRoomFunctionViewMore;
    [qyParm_moreButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_moreButton];
    self.qyParm_moreButton = qyParm_moreButton;
    
    
    UIButton *qyParm_giftButton = [[UIButton alloc] init];
    [qyParm_giftButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_function_gift")] forState:UIControlStateNormal];

    qyParm_giftButton.tag = YZEVoiceRoomFunctionViewGift;
    [qyParm_giftButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_giftButton];
    self.qyParm_giftButton = qyParm_giftButton;
    
    UIFont *btnFont = kGlobelSemiboldFont(10);
    UIColor *btnColor =kColor(0xffffff);
    UIColor *btnBgColor =kRGBColor(0x000000,0.3);

    UIButton *qyParm_orderBtn = [[UIButton alloc] init];
    qyParm_orderBtn.titleLabel.font = btnFont;
    [qyParm_orderBtn setTitleColor:btnColor forState:UIControlStateNormal];
    [qyParm_orderBtn setBackgroundColor:btnBgColor];
    qyParm_orderBtn.tag = YZEVoiceRoomFunctionViewOrder;
    [qyParm_orderBtn addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    
    [qyParm_orderBtn setTitle:@"点单" forState:UIControlStateNormal];
    [qyParm_orderBtn.titleLabel setTextAlignment:NSTextAlignmentCenter];
    qyParm_orderBtn.titleLabel.lineBreakMode = NSLineBreakByWordWrapping;

    [self addSubview:qyParm_orderBtn];
    self.qyParm_orderButton = qyParm_orderBtn;
    
    UIButton *qyParm_onMicButton = [[UIButton alloc] init];
    [qyParm_onMicButton setTitle:@"上麦" forState:UIControlStateNormal];
    [qyParm_onMicButton.titleLabel setTextAlignment:NSTextAlignmentCenter];
    qyParm_onMicButton.titleLabel.lineBreakMode = NSLineBreakByWordWrapping;

    
    qyParm_onMicButton.titleLabel.font = btnFont;
    [qyParm_onMicButton setTitleColor:btnColor forState:UIControlStateNormal];
    [qyParm_onMicButton setBackgroundColor:btnBgColor];
    qyParm_onMicButton.tag = YZEVoiceRoomFunctionViewOnMic;
    [qyParm_onMicButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_onMicButton];
    self.qyParm_onMicButton = qyParm_onMicButton;
    
    UIButton *qyParm_offMicButton = [[UIButton alloc] init];

    [qyParm_offMicButton setTitle:@"下麦" forState:UIControlStateNormal];
    qyParm_offMicButton.titleLabel.font = btnFont;
    [qyParm_offMicButton setTitleColor:btnColor forState:UIControlStateNormal];
    [qyParm_offMicButton setBackgroundColor:btnBgColor];
    qyParm_offMicButton.tag = YZEVoiceRoomFunctionViewOffMic;
    [qyParm_offMicButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_offMicButton];
    self.qyParm_offMicButton = qyParm_offMicButton;
    
    UIButton *qyParm_queueNumberButton = [[UIButton alloc] init];
    [qyParm_queueNumberButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_function_queue")] forState:UIControlStateNormal];

    qyParm_queueNumberButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_queueNumberButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_queueNumberButton.tag = YZEVoiceRoomFunctionViewQueue;
    [qyParm_queueNumberButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_queueNumberButton];
    self.qyParm_queueNumberButton = qyParm_queueNumberButton;
    
    _qyParm_topicBtn = [[UIButton alloc] init];
    [_qyParm_topicBtn setImage:kIMAGEMake(kHMD("room_func_cardicon")) forState:(UIControlStateNormal)];


    _qyParm_topicBtn.tag = YZEVoiceRoomFunctionViewEffect;
    
    [_qyParm_topicBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *sender) {
        [QYCLA_MGJRouter openURL:@"wqw://showTopicView" withUserInfo:@{} completion:nil];



    }];
    
    [self addSubview:_qyParm_topicBtn];
    
    [self addSubview:self.qyParm_gift_imgView];

    
    NSArray *labelArr = @[@"", @""];




    
    [labelArr enumerateObjectsUsingBlock:^(NSString *qyParm_str, NSUInteger idx, BOOL * _Nonnull stop) {
        UILabel *obj = [[UILabel alloc] init];
        obj.hidden = YES;
        obj.textAlignment = NSTextAlignmentCenter;
        obj.textColor = [UIColor whiteColor];
        obj.font = kGlobelRegularFont(8);
        obj.backgroundColor = [UIColor redColor];
        [self addSubview:obj];
        if (idx == 0) {
            self.qyParm_orderCountLabel = obj;
        } else {
            self.qyParm_auditionCountLabel = obj;
        }
    }];
    
}

- (void)qyFunc_showEggAnimation {
    if (self.qyParm_topicBtn.hidden == true) {
        return;
    }
    CAKeyframeAnimation * keyAnimaion = [CAKeyframeAnimation animation];
    keyAnimaion.keyPath = kHMD("transform.rotation");

    keyAnimaion.values = @[@(0),@(-7 / 180.0 * M_PI),@(7 /180.0 * M_PI),@(-5 / 180.0 * M_PI),@(5 / 180.0 * M_PI),@(-3 / 180.0 * M_PI),@(3 / 180.0 * M_PI),@(0),@(0),@(0),@(0)];
    CAAnimationGroup *group = [CAAnimationGroup animation];
    group.animations = @[keyAnimaion];
    group.repeatCount = MAXFLOAT;
    group.duration = 1.5;
    group.removedOnCompletion = NO;
    group.fillMode = kCAFillModeForwards;
    [self.qyParm_topicBtn.layer addAnimation:group forKey:kHMD("topicAnim")];

}


- (void)qyFunc_removeEggAnimation {
    [self.qyParm_topicBtn.layer removeAnimationForKey:kHMD("topicAnim")];

}


- (void)refreshTopicBtnHidden {
    self.qyParm_orderButton.hidden = [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder] ? NO : YES;
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        if ([self.qyParm_baseModel.on_live_flg isEqualToString:@"Y"]) {



            if (self.qyParm_baseModel.is_MyLive) {
                self.qyParm_topicBtn.hidden = false;
            }else{
                self.qyParm_topicBtn.hidden = ![self.qyParm_baseModel.room_topic.room_topic_status isEqualToString:@"Y"];



            }
        }else{
            self.qyParm_topicBtn.hidden = true;
        }
    }else{
        self.qyParm_topicBtn.hidden = true;
    }
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    [self refreshTopicBtnHidden];
    if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        

    }
    
    
    if (!self.qyParm_baseModel.is_applySeat) {
        if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            [self.qyParm_onMicButton setTitle:@"试音" forState:UIControlStateNormal];
        } else {
            [self.qyParm_onMicButton setTitle:@"上麦" forState:UIControlStateNormal];
        }
    }
    
    if (qyParm_baseModel.is_onSeat == YES || qyParm_baseModel.is_onHost == YES) {
        self.setMuteButton.hidden = NO;
        self.qyParm_faceButton.hidden = NO;
        if (self.qyParm_baseModel.is_micCloseByAdmin == YES) {
            if (self.setMuteButton.isSelected == NO) {
                [self buttonClick:self.setMuteButton];
                
            }
            
        } else {
            
            
            if (self.qyParm_baseModel.is_micCloseBySelf == YES) {
                if (self.setMuteButton.isSelected == NO) {
                    [self buttonClick:self.setMuteButton];
                    
                } else {
                    self.setMuteButton.selected = NO;
                    [self buttonClick:self.setMuteButton];
                }
            } else {
                if (self.setMuteButton.isSelected == YES) {
                    [self buttonClick:self.setMuteButton];
                    
                } else {
                    self.setMuteButton.selected = YES;
                    [self buttonClick:self.setMuteButton];
                }
            }
            
            
        }
        
        if ([qyParm_baseModel.room_live_model isEqualToString:kHMD("free")]) {

            
            self.qyParm_onMicButton.hidden = YES;
            self.qyParm_offMicButton.hidden = YES;
            self.qyParm_queueNumberButton.hidden = YES;
            if (qyParm_baseModel.is_onSeat == YES) {
                if (!qyParm_baseModel.is_onHost) {
                    self.qyParm_offMicButton.hidden = NO;
                }
            }
        } else {
            
            if (qyParm_baseModel.is_onSeat == YES) {
                self.qyParm_onMicButton.hidden = YES;
                if (!qyParm_baseModel.is_onHost) {
                    self.qyParm_offMicButton.hidden = NO;
                }
                self.qyParm_queueNumberButton.hidden = YES;
                self.qyParm_orderButton.hidden = YES;
            }
            
            if (qyParm_baseModel.is_onHost == YES) {
                
                if (![qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
                    self.qyParm_queueNumberButton.hidden = NO;
                    [self.qyParm_queueNumberButton setTitle:[NSString stringWithFormat:@"%@", qyParm_baseModel.room_seat_wait_count] forState:UIControlStateNormal];
                    self.qyParm_onMicButton.hidden = YES;
                    self.qyParm_offMicButton.hidden = YES;
                } else {
                    self.qyParm_queueNumberButton.hidden = YES;
                    
                    self.qyParm_orderButton.hidden = NO;
                    [self qyFunc_updateQueueBossCount:self.qyParm_baseModel.order_room_seat_wait_count];
                }
                
            }
            
        }
        if (qyParm_baseModel.is_onHost && ![qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            self.qyParm_offMicButton.hidden = true;
        }
    } else {
        self.setMuteButton.hidden = YES;
        self.qyParm_faceButton.hidden = YES;
        if ([qyParm_baseModel.room_live_model isEqualToString:kHMD("free")]) {

            self.qyParm_onMicButton.hidden = false;
            if ([qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive]) {
                self.qyParm_onMicButton.hidden = YES;
            }
            self.qyParm_offMicButton.hidden = YES;
            self.qyParm_queueNumberButton.hidden = YES;
            
        } else {
            
            if (qyParm_baseModel.is_applySeat) {
                if (![qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
                    self.qyParm_onMicButton.hidden = YES;
                    self.qyParm_offMicButton.hidden = YES;
                    self.qyParm_queueNumberButton.hidden = NO;
                }
                
            } else {
                [self qyFunc_updateQueueBossCount:self.qyParm_baseModel.order_room_seat_wait_count];
                self.qyParm_onMicButton.hidden = NO;
                self.qyParm_offMicButton.hidden = YES;
                self.qyParm_queueNumberButton.hidden = YES;
            }
        }
    }
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].device_first_recharge_url.isNotBlank) {


        self.qyParm_gift_imgView.image = [SDAnimatedImage imageNamed:[kHMD("scyl2")qyFunc_AppendGif]];

    } else {
        self.qyParm_gift_imgView.image = [SDAnimatedImage imageNamed:[kHMD("scyl2")qyFunc_AppendGif]];

    }
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}



- (void)qyFunc_updateQueueCount:(NSString *)count {
    if (![self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        self.qyParm_queueNumberButton.hidden = false;
    }
    self.qyParm_baseModel.room_seat_wait_count = count;
    [self.qyParm_queueNumberButton setTitle:count forState:UIControlStateNormal];
}

- (void)qyFunc_updateQueueBossCount:(NSDictionary *)count {
    
    NSString *orderCount = kstrForMat(count[kHMD("boss")], @"");
    NSString *auditionCount = kstrForMat(count[kHMD("ordinary")], @"");
    self.qyParm_queueNumberButton.hidden = YES;
    self.qyParm_orderCountLabel.hidden = YES;
    self.qyParm_auditionCountLabel.hidden = YES;
    
    
    int count1 = 0;
    int count2 = 0;
    if (self.qyParm_baseModel.is_onHost) {
        count1 = orderCount.intValue;
        count2 = auditionCount.intValue;
    }else{
        if (self.qyParm_baseModel.is_applySeat) {
            count1 = 0;
            count2 = auditionCount.intValue;
        }
        if (self.qyParm_baseModel.is_applyBossSeat) {
            count1 = orderCount.intValue;
            count2 = 0;
        }
    }
    if (count1>0) {
        [self.qyParm_orderButton setTitle:kstrForMat(@(count1).stringValue, @"\n点单") forState:UIControlStateNormal];
    }else{
        [self.qyParm_orderButton setTitle:@"点单" forState:UIControlStateNormal];
    }
    
    NSString *showStr = @"上麦";
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
        showStr = @"试音";
    }
    if (count2>0) {
         [self.qyParm_onMicButton setTitle:[NSString stringWithFormat:@"%@\n%@",@(count2).stringValue,showStr] forState:UIControlStateNormal];
     }else{
         [self.qyParm_onMicButton setTitle:showStr forState:UIControlStateNormal];
     }
}


- (void)buttonClick:(UIButton *)sender {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_functionView:didTouchButtonWithType:button:)]) {
        [self.delegate qyFunc_functionView:self didTouchButtonWithType:sender.tag button:sender];
    }
    
}

- (void)buttonClick2:(UIButton *)sender {
    if (self.qyParm_baseModel.is_micCloseByAdmin == YES) {
        [Toast showTipsViewWithString:@"你已被管理闭麦"];
        return;
    }
    if (sender.selected != YES) {
        [Toast showTipsViewWithString:@"已闭麦"];
    } else {
        [Toast showTipsViewWithString:@"已开麦"];
    }
    [self buttonClick:sender];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat chatButtonW = FUNCTION_BUTTON_WIDTH_AND_HEIGHT;
    CGFloat chatButtonH = FUNCTION_BUTTON_WIDTH_AND_HEIGHT;
    CGFloat chatButtonX = BUTTON_MARGIN;
    CGFloat chatButtonY = (self.height - FUNCTION_BUTTON_WIDTH_AND_HEIGHT) * 0.5;
    
        
    CGFloat chatButtonY2 = (self.height - kScaleWidth(30)) * 0.5;

        self.qyParm_chatButton.frame = CGRectMake(chatButtonX, chatButtonY2, kScaleWidth(62), kScaleWidth(30));

        
        CGFloat privateChatButtonX = self.qyParm_chatButton.right + BUTTON_CENTERMARGIN;
        CGFloat privateChatButtonY = chatButtonY;
        CGFloat privateChatButtonW = chatButtonW;
        CGFloat privateChatButtonH = chatButtonW;
        self.qyParm_privateChatButton.frame = CGRectMake(privateChatButtonX, privateChatButtonY, privateChatButtonW, privateChatButtonH);
        
        CGFloat temple = self.qyParm_privateChatButton.right + BUTTON_CENTERMARGIN;
        if (self.qyParm_baseModel.is_onSeat == YES || self.qyParm_baseModel.is_onHost == YES) {
            
            CGFloat setMuteButtonX = self.qyParm_privateChatButton.right + BUTTON_CENTERMARGIN;
            CGFloat setMuteButtonY = chatButtonY;
            CGFloat setMuteButtonW = chatButtonW;
            CGFloat setMuteButtonH = chatButtonW;
            self.qyParm_faceButton.frame = CGRectMake(setMuteButtonX, setMuteButtonY, setMuteButtonW, setMuteButtonH);

            
            self.setMuteButton.frame = CGRectMake(self.qyParm_faceButton.right + BUTTON_CENTERMARGIN, setMuteButtonY, setMuteButtonW, setMuteButtonH);
            
            temple = self.setMuteButton.right + BUTTON_CENTERMARGIN;
        }
        
        
        
        CGFloat moreButtonX = temple;
        CGFloat moreButtonY = chatButtonY;
        CGFloat moreButtonW = chatButtonW;
        CGFloat moreButtonH = chatButtonW;
        self.qyParm_moreButton.frame = CGRectMake(moreButtonX, moreButtonY, moreButtonW, moreButtonH);
        
        
        CGFloat giftButtonW = BIG_FUNCTION_BUTTON_WIDTH_AND_HEIGHT;
        CGFloat giftButtonH = BIG_FUNCTION_BUTTON_WIDTH_AND_HEIGHT;
        CGFloat giftButtonX = self.width - giftButtonW - kScaleWidth(12);
        CGFloat giftButtonY = CGRectGetMaxY(self.qyParm_moreButton.frame) - giftButtonH;
        self.qyParm_giftButton.frame = CGRectMake(giftButtonX, 0, giftButtonW, giftButtonH);
        self.qyParm_giftButton.bottom = self.qyParm_moreButton.bottom;
    
        self.qyParm_gift_imgView.frame = self.qyParm_giftButton.frame;

        
        CGFloat offMicButtonW = chatButtonW;
        CGFloat offMicButtonX = self.qyParm_giftButton.left - offMicButtonW - BUTTON_CENTERMARGIN;
        CGFloat offMicButtonY = moreButtonY;
        CGFloat offMicButtonH = chatButtonW;
        self.qyParm_offMicButton.frame = CGRectMake(offMicButtonX, offMicButtonY, offMicButtonW, offMicButtonH);
        
    self.qyParm_topicBtn.frame = self.qyParm_offMicButton.frame;
        
        self.qyParm_onMicButton.frame = self.qyParm_offMicButton.frame;
        
        self.qyParm_queueNumberButton.frame = self.qyParm_offMicButton.frame;
        [self.qyParm_queueNumberButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_queueNumberButton.height * 0.5];
    CGFloat orderbtnx = self.qyParm_offMicButton.left - offMicButtonW - BUTTON_CENTERMARGIN;
    if (self.qyParm_onMicButton.hidden && self.qyParm_offMicButton.hidden && self.qyParm_queueNumberButton.hidden && self.qyParm_topicBtn.hidden) {
        orderbtnx = offMicButtonX;
    }
        
        self.qyParm_orderButton.frame = CGRectMake(orderbtnx, offMicButtonY, offMicButtonW, offMicButtonH);
        [self.qyParm_orderButton qyFunc_cornerAllCornersWithCornerRadius:offMicButtonH * 0.5];
        [self.qyParm_onMicButton qyFunc_cornerAllCornersWithCornerRadius:offMicButtonH * 0.5];
        [self.qyParm_offMicButton qyFunc_cornerAllCornersWithCornerRadius:offMicButtonH * 0.5];
        
        CGFloat orderCountLabelW = kScaleWidth(12);
        CGFloat orderCountLabelH = kScaleWidth(12);
        self.qyParm_orderCountLabel.frame = CGRectMake(self.qyParm_orderButton.right - orderCountLabelW/2, self.qyParm_orderButton.top, orderCountLabelW, orderCountLabelH);
        [self.qyParm_orderCountLabel qyFunc_cornerAllCornersWithCornerRadius:orderCountLabelH * 0.5];
        
        
        self.qyParm_auditionCountLabel.frame = CGRectMake(self.qyParm_onMicButton.right - orderCountLabelW/2, self.qyParm_onMicButton.top, orderCountLabelW, orderCountLabelH);
        [self.qyParm_auditionCountLabel qyFunc_cornerAllCornersWithCornerRadius:orderCountLabelH * 0.5];
}

- (void)dealloc {
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
}

- (SDAnimatedImageView *)qyParm_gift_imgView {
    if (!_qyParm_gift_imgView) {
        _qyParm_gift_imgView = [[SDAnimatedImageView alloc] initWithImage:[SDAnimatedImage imageNamed:[kHMD("scyl2")qyFunc_AppendGif]]];

        _qyParm_gift_imgView.tag = YZEVoiceRoomFunctionViewGift;
        _qyParm_gift_imgView.userInteractionEnabled = true;
        MJWeakSelf;
        [_qyParm_gift_imgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf buttonClick:weakSelf.qyParm_giftButton];
        }]];
        [self addSubview:_qyParm_gift_imgView];
    }
    return _qyParm_gift_imgView;
}

@end
