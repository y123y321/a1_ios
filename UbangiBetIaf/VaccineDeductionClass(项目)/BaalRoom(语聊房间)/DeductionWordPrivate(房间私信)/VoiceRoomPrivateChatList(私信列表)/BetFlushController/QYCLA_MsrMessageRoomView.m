
#import "QYCLA_MsrMessageRoomView.h"
#import "QYCLA_VoiceRoomPrivateChatListController.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_MsrMessageRoomView()<UIGestureRecognizerDelegate>
@property (nonatomic, strong) QYCLA_VoiceRoomPrivateChatListController *list;
@property (nonatomic, weak) UIView *containerView;

@end

@implementation QYCLA_MsrMessageRoomView


- (instancetype)init
{
    self = [super init];
    if (self) {
        self.size = CGSizeMake(kWidth, kHeight);
        [self qyFunc_setUpView];
        [self qyFunc_addGesture];
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(400) + kSafeAreaBottomHeight;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    [containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];

    QYCLA_VoiceRoomPrivateChatListController *list = [[QYCLA_VoiceRoomPrivateChatListController alloc] init];
    [list setMsgUrl:kHMD("user/message/strangerList")];
    [containerView addSubview:list.view];
    self.list = list;

    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.text = @"陌生人消息";
    titleLabel.font = kGlobelMediumFont(16);
    titleLabel.textColor = kTitleColor222;
    [containerView addSubview:titleLabel];
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[UIImage backNavBlack] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];

    titleLabel.whc_Height(kScaleWidth(44)).whc_CenterX(0).whc_TopSpace(0);
    qyParm_closeButton.whc_SizeWH(kScaleWidth(33)).whc_LeftSpace(kMargin16).whc_CenterYToView(0, titleLabel);
    list.view.whc_TopSpace(kScaleWidth(44)).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
}

- (void)setClickCell:(void (^)(NSString * _Nonnull))clickCell{
    _clickCell = clickCell;
    [self.list setClickCell:self.clickCell];
}
- (void)setCleanUnread:(void (^)(void))cleanUnread{
    _cleanUnread = cleanUnread;
    [self.list setCleanUnread:self.cleanUnread];
}
- (void)dealloc{
    
}
- (void)qyFunc_addGesture {
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}
- (void)qyFunc_showView {
    
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
}

- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}


@end
