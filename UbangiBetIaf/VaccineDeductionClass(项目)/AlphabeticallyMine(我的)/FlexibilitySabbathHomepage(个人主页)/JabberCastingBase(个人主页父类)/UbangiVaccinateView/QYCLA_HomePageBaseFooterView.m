
#import "QYCLA_HomePageBaseFooterView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_HomePageBaseModel.h"
@interface QYCLA_HomePageBaseFooterView ()
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_followButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_chatButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_giftButton;
@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;
@end

@implementation QYCLA_HomePageBaseFooterView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_GradientButton *qyParm_followButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_followButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    [qyParm_followButton setTitle:@"下单" forState:UIControlStateNormal];
    [qyParm_followButton setBackgroundColor:kWhiteColor];


    qyParm_followButton.titleLabel.font = kGlobelRegularFont(16);
    [qyParm_followButton addTarget:self action:@selector(qyFunc_touchFollow) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_followButton = qyParm_followButton;
    [self addSubview:qyParm_followButton];

    QYCLA_GradientButton *qyParm_chatButton = [[QYCLA_GradientButton alloc] init];
    [qyParm_chatButton setTitleColor:kThemeColor forState:UIControlStateNormal];
    [qyParm_chatButton setTitle:@"私信" forState:UIControlStateNormal];
    [qyParm_chatButton setBackgroundColor:kWhiteColor];

    qyParm_chatButton.titleLabel.font = kGlobelRegularFont(16);
    [qyParm_chatButton addTarget:self action:@selector(qyFunc_touchChat) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_chatButton];
    self.qyParm_chatButton = qyParm_chatButton;
    
    QYCLA_GradientButton *qyParm_giftButton = [[QYCLA_GradientButton alloc] init];
    qyParm_giftButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_giftButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_giftButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_giftButton setTitle:@"送礼" forState:UIControlStateNormal];
    [qyParm_giftButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("homepage_private_gift")] forState:UIControlStateNormal];

    qyParm_giftButton.titleLabel.font = kGlobelRegularFont(16);
    [qyParm_giftButton addTarget:self action:@selector(qyFunc_touchGift) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_giftButton];
    self.qyParm_giftButton = qyParm_giftButton;
    
    
    UIImageView *img = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("user_bg"))];

    [self insertSubview:img atIndex:0];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(-kScaleWidth(16));
        make.left.right.bottom.equalTo(self);
    }];
    
    if (kISTechnician) {
        self.qyParm_followButton.hidden = true;
        self.qyParm_giftButton.hidden = true;
    }
    kCornerViewBorderRadius(self.qyParm_chatButton, 20, 0.5, kThemeColor);
    kCornerViewBorderRadius(self.qyParm_followButton, 20, 0.5, kThemeColor);
    kCornerViewBorderRadius(self.qyParm_giftButton, 20, 0.5, kThemeColor);
}

- (void)qyFunc_touchFollow {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToFollowOrUnfollowUserWithFooterView:)]) {
        [self.delegate qyFunc_didTouchToFollowOrUnfollowUserWithFooterView:self];
    }
    
}

- (void)qyFunc_touchChat {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/call/strangerMsg" pamameters:@{@"toUserId":self.qyParm_baseModel.user_id} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSString *result = [NSString stringWithFormat:@"%@",data[@"result"]];
        NSString *msg = [NSString stringWithFormat:@"%@",responseObject[@"m"]];

        if ([result isEqualToString:@"1"]) {
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToPrivateChatWithFooterView:)]) {
                [self.delegate qyFunc_didTouchToPrivateChatWithFooterView:self];
            }
        }else{
            [Toast showTipsViewWithString:msg];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:true];
    
    
 
}

- (void)qyFunc_touchGift {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToSendGiftWithFooterView:)]) {
        [self.delegate qyFunc_didTouchToSendGiftWithFooterView:self];
    }
    
}

- (void)qyFunc_setViewDataModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    if (qyParm_baseModel.technician_list.count > 0) {
        self.qyParm_followButton.hidden = false;
    }else{
        self.qyParm_followButton.hidden = true;
    }
    if (kISTechnician) {
        self.qyParm_followButton.hidden = true;
    }
    self.qyParm_followButton.hidden = true;

    [self layoutSubviews];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat buttonWidth = kScaleWidth(130);
    CGFloat buttonHeight = 40;

    if (self.qyParm_followButton.hidden == false) {
        buttonWidth = kScaleWidth(107);
        
        CGFloat followButtonY = (self.height - buttonHeight - kSafeAreaBottomHeight) * 0.5;
        
        CGFloat chatButtonW = buttonWidth;
        CGFloat chatButtonH = buttonHeight;
        CGFloat chatButtonX = self.width/2 - chatButtonW /2;
        CGFloat chatButtonY = followButtonY;
        self.qyParm_chatButton.frame = CGRectMake(chatButtonX, chatButtonY, chatButtonW, chatButtonH);
        
        
        
        CGFloat giftButtonW = buttonWidth;
        CGFloat giftButtonX = chatButtonX + kScaleWidth(12) + buttonWidth;
        CGFloat giftButtonY = followButtonY;
        CGFloat giftButtonH = buttonHeight;
        self.qyParm_giftButton.frame = CGRectMake(giftButtonX, giftButtonY, giftButtonW, giftButtonH);
        
        CGFloat giftButtonX2 = chatButtonX - kScaleWidth(12) - buttonWidth;
        self.qyParm_followButton.frame = CGRectMake(giftButtonX2, followButtonY, buttonWidth, buttonHeight);

    }else{
        CGFloat followButtonY = (self.height - buttonHeight - kSafeAreaBottomHeight) * 0.5;
        
        CGFloat chatButtonW = buttonWidth;
        CGFloat chatButtonH = buttonHeight;
        CGFloat chatButtonX = self.width/2 - chatButtonW - kScaleWidth(12);
        CGFloat chatButtonY = followButtonY;
        self.qyParm_chatButton.frame = CGRectMake(chatButtonX, chatButtonY, chatButtonW, chatButtonH);
        self.qyParm_followButton.frame = CGRectZero;
        
        CGFloat giftButtonW = buttonWidth;
        CGFloat giftButtonX = self.width/2 + kScaleWidth(12);
        CGFloat giftButtonY = followButtonY;
        CGFloat giftButtonH = buttonHeight;
        self.qyParm_giftButton.frame = CGRectMake(giftButtonX, giftButtonY, giftButtonW, giftButtonH);

    }
    

    if (self.qyParm_giftButton.hidden == true) {
        self.qyParm_chatButton.centerX = self.centerX;
    }
    
    
}

@end
