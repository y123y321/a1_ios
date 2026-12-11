
#import "QYCLA_VoiceRoomPrivateChatListView.h"
#import "QYCLA_VoiceRoomPrivateChatListController.h"
#import "UIColor+NewTT_CLHex.h"

#import "SWEET_MsgHeadLineView.h"


@interface QYCLA_VoiceRoomPrivateChatListView ()<UIGestureRecognizerDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) CALayer *qyParm_lineLayer;
@property (nonatomic, weak) UIView *shadowView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) QYCLA_VoiceRoomPrivateChatListController *list;

@property (nonatomic, strong) SWEET_MsgHeadLineView *qyParm_headerLineView;

@end

@implementation QYCLA_VoiceRoomPrivateChatListView

- (void)qyFunc_addObserver2 {
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull notification) {
        if (![notification.object isKindOfClass:[UIApplication class]]){
            [self qyFunc_didBecomeActive];
        }
    }];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull notification) {
        if (![notification.object isKindOfClass:[UIApplication class]]){
            [self qyFunc_didEnterBackgroud];
        }
    }];
}

- (void)qyFunc_didEnterBackgroud {
    [self.qyParm_headerLineView viewHide];
}

- (void)qyFunc_didBecomeActive {
    if (self.isViewLoaded && self.view.window) {
        [self.qyParm_headerLineView viewShow];
    }
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self qyFunc_addObserver2];
}
- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self qyFunc_setUpView];
    
    [self qyFunc_addGesture];
    
}

- (void)qyFunc_addGesture{
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self.view addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}


- (void)qyFunc_setUpView {
    
    self.view.hidden = YES;
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.view.height;
    CGFloat containerViewW = self.view.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(390) + kSafeAreaBottomHeight;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = kColor(0xffffff);
    [self.view addSubview:containerView];
    self.containerView = containerView;
    
    [containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    

    QYCLA_VoiceRoomPrivateChatListController *list = [[QYCLA_VoiceRoomPrivateChatListController alloc] init];
    list.hideStranger = true;
    [self addChildViewController:list];
    [containerView addSubview:list.view];
    self.list = list;
    
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.text = @"私信";
    titleLabel.font = kGlobelMediumFont(16);
    titleLabel.textColor = kTitleColor222;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;

    
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    

    SWEET_MsgHeadLineView *qyParm_headerLineView = [[SWEET_MsgHeadLineView alloc] init];
    qyParm_headerLineView.qyParm_isRoom = true;
    [containerView addSubview:qyParm_headerLineView];
    self.qyParm_headerLineView = qyParm_headerLineView;
}

- (void)qyFunc_showView {
    
    self.containerView.top = self.view.height;
    
    self.view.hidden = NO;
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.view.height;
        [self.qyParm_headerLineView viewShow];
    }];
}

- (void)qyFunc_dissmissView {
    
  
    
}




- (void)qyFunc_hideView {
    
    if (self.view.hidden == YES) {
        return;
    }
    
    if (self.containerView.top == self.view.height) {
        return;
    }
    
    [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOVoiceRoomPrivateChatListHideNotification object:nil];
    
    [self.list qyFunc_hideView];
    [self.qyParm_headerLineView viewHide];

    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.view.height;
    } completion:^(BOOL finished) {
        self.view.hidden = YES;
    }];
    
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = self.containerView.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(44);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat closeButtonW = kScaleWidth(33);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = self.containerView.width - closeButtonW - kScaleWidth(4);
    CGFloat closeButtonY = (titleLabelH - closeButtonH) * 0.5 + titleLabelY;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    self.qyParm_headerLineView.frame = CGRectMake(0, self.titleLabel.bottom + kScaleWidth(5), kWidth , kScaleWidth(54));
    
    CGFloat listX = titleLabelX;
    CGFloat listY = self.qyParm_headerLineView.bottom + kScaleWidth(1);
    CGFloat listW = titleLabelW;
    CGFloat listH = self.containerView.height - listY ;
    self.list.view.frame = CGRectMake(listX, listY, listW, listH);
    
}

@end
