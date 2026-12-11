
#import "QYCLA_VoiceRoomPrivateChatDetailView.h"
#import "QYCLA_VoiceRoomPrivateChatDetailController.h"
#import "QYCLA_HNPrivateChatInputController.h"
#import "QYCLA_PrivateChatListBaseModel.h"

#define  FOOTVIEWHEIGHT  (TTextView_Height + kSafeAreaBottomHeight + XZSayHiView_Height)

@interface QYCLA_VoiceRoomPrivateChatDetailView ()<UIGestureRecognizerDelegate, HNPrivateChatInputControllerDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) CALayer *qyParm_lineLayer;
@property (nonatomic, weak) UIView *titleView;
@property (nonatomic, weak) YYLabel *titleLabel;
@property (nonatomic, weak) QYCLA_VoiceRoomPrivateChatDetailController *detail;
@property (nonatomic, weak) QYCLA_HNPrivateChatInputController *inputView;
@end

@implementation QYCLA_VoiceRoomPrivateChatDetailView

- (void)viewDidLoad {
    [super viewDidLoad];
    [self qyFunc_setUpView];
    
    [self qyFunc_addGesture];
    
    [self xz_sayHiData];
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
    
    if ([touch.view isDescendantOfView:self.containerView] || [touch.view isDescendantOfView:self.inputView]) {
        
        return NO;
    }
    
    return YES;
}


- (void)qyFunc_setUpView {
    
    self.view.hidden = YES;
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.view.height;
    CGFloat containerViewW = self.view.width - containerViewX * 2;
    CGFloat containerViewH = PRIVATE_CHAT_DETAIL_HEIGHT - FOOTVIEWHEIGHT;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = kColor(0xffffff);
    [self.view addSubview:containerView];
    self.containerView = containerView;
    
    [containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    CGFloat titleViewX = 0;
    CGFloat titleViewY = 0;
    CGFloat titleViewW = self.containerView.width - titleViewX * 2;
    CGFloat titleViewH = kScaleWidth(44);
    CGRect titleViewF = CGRectMake(titleViewX, titleViewY, titleViewW, titleViewH);
    UIView *titleView = [[UIView alloc] init];
    titleView.frame = titleViewF;
    titleView.backgroundColor = kColor(0xffffff);
    [containerView addSubview:titleView];
    self.titleView = titleView;
    titleView.layer.shadowColor = kLineColor.CGColor;
    titleView.layer.shadowOffset = CGSizeMake(0, 1);
    titleView.layer.shadowOpacity = 0.5;
    titleView.layer.shadowRadius = 3;
    
    UIBezierPath *shadowPath = [UIBezierPath bezierPathWithRect:titleView.bounds];
    titleView.layer.shadowPath = shadowPath.CGPath;
    
   
    YYLabel *titleLabel = [[YYLabel alloc] init];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.textVerticalAlignment = YYTextVerticalAlignmentCenter;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIFont *titleFont = kGlobelRegularFont(16);
    
    NSMutableAttributedString *titleAttributed = [[NSMutableAttributedString alloc] init];
    
    
    if ([self.qyParm_user_show_new isEqualToString:@"Y"]) {




        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[NSString qyFunc_backMenxinImg:self.qyParm_user_show_agent] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT) alignToFont:titleFont alignment:YYTextVerticalAlignmentCenter];

            [titleAttributed appendAttributedString:attachText];

        NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];




                       
        [titleAttributed appendAttributedString:blank];
    }
    
    if (self.userModel.user_nickname.isNotBlank) {
        NSMutableAttributedString *nickname = [[NSMutableAttributedString alloc] initWithString:self.userModel.user_nickname];
        nickname.yy_font = titleFont;
        nickname.yy_color = kColor(0x3333333);
        
        [titleAttributed appendAttributedString:nickname];
    }
    
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(containerViewW, MAXFLOAT) insets:UIEdgeInsetsMake(0, 0, 0, 0)] text:titleAttributed];
    titleLabel.textLayout = layout;
    
    
    CGFloat titleLabelW = layout.textBoundingSize.width;
    CGFloat titleLabelH = layout.textBoundingSize.height;
    CGFloat titleLabelX = (containerViewW - titleLabelW) * 0.5;
    CGFloat titleLabelY = titleViewY + (titleViewH - titleLabelH) * 0.5;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
 
    CGFloat closeButtonW = kScaleWidth(33);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = self.containerView.width - closeButtonW - kScaleWidth(4);
    CGFloat closeButtonY = (titleLabelH - closeButtonH) * 0.5 + titleLabelY;
    CGRect closeButtonF = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    qyParm_closeButton.frame = closeButtonF;
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    
    CGFloat listX = titleViewX;
    CGFloat listY = self.titleView.bottom;
    CGFloat listW = titleViewW;
    CGFloat listH = self.containerView.height - listY;
    CGRect detailF = CGRectMake(listX, listY, listW, listH);
    QYCLA_VoiceRoomPrivateChatDetailController *detail = [[QYCLA_VoiceRoomPrivateChatDetailController alloc] init];
    detail.user_id = self.user_id;
    
    detail.userModel = [QYCLA_UserModel yy_modelWithJSON:[self.userModel yy_modelToJSONString]];
    
    detail.view.frame = detailF;
    [self addChildViewController:detail];
    [containerView addSubview:detail.view];
    self.detail = detail;
    kWeakObj(self);
    detail.qyParm_touchHandler = ^{
        kStrongObj(self);
        
        [self.inputView reset];
        
    };

    QYCLA_HNPrivateChatInputController *inputView = [[QYCLA_HNPrivateChatInputController alloc] initWithFrame:CGRectMake(0, self.view.height - FOOTVIEWHEIGHT, self.view.frame.size.width, FOOTVIEWHEIGHT)];
    [inputView.textView.qyParm_keyboardButton removeFromSuperview];
    [inputView.textView.qyParm_micButton removeFromSuperview];
    [inputView.textView.qyParm_giftButton removeFromSuperview];
    [inputView.textView.qyParm_callButton removeFromSuperview];
    inputView.delegate = self;
    [inputView.textView qyFunc_sxDetail];
    
    [self.view addSubview:inputView];
    self.inputView = inputView;
    
   
}

- (void)inputController:(QYCLA_HNPrivateChatInputController *)inputController didChangeHeight:(CGFloat)height {
    __weak typeof(self) ws = self;
    
    
    [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{

        CGRect inputFrame = ws.inputView.frame;
        inputFrame.size.height = height;
        inputFrame.origin.y = self.view.height - height;
        
        ws.inputView.frame = inputFrame;
        
        CGRect detailFrame = ws.containerView.frame;
        
        CGFloat containerY = inputFrame.origin.y - ws.containerView.height;
    
        if (containerY <= 44) {
            
            detailFrame.origin.y = 44;
            
            detailFrame.size.height = inputFrame.origin.y - 44 - kSafeAreaBottomHeight;

        } else {
            
            detailFrame.size.height = PRIVATE_CHAT_DETAIL_HEIGHT - self.inputView.textView.height - kSafeAreaBottomHeight - XZSayHiView_Height - kScaleWidth(15);
            
            detailFrame.origin.y = inputFrame.origin.y - detailFrame.size.height + 4;

        }

        ws.containerView.frame = detailFrame;
        

        
    } completion:^(BOOL finished) {
       [self.detail qyFunc_scrollToBottomWithAnimated:YES];
    }];
}


- (void)inputController:(QYCLA_HNPrivateChatInputController *)inputController didSendMessage:(NSString *)msg {
    
    if (msg.length <= 0 || [msg stringByReplacingOccurrencesOfString:@" " withString:@""].length <= 0) {




        [self.inputView.textView.qyParm_inputTextView becomeFirstResponder];
        return;
    }
    
    [self.detail qyFunc_sendMessageWithText:msg];
    
}



- (void)qyFunc_inputControllerDidTouchPhoto:(QYCLA_HNPrivateChatInputController *)inputController {
    
    [self.detail qyFunc_sendMessageWithPhoto];
}



- (void)qyFunc_inputControllerDidTouchVideo:(QYCLA_HNPrivateChatInputController *)inputController {
    
    [self.detail qyFunc_sendMessageWithVideo];
}

- (void)qyFunc_inputControllerDidTouchHi:(QYCLA_HNPrivateChatInputController *)inputController {
    
    [self.detail qyFunc_sendMessageWithHi];
    
}

- (void)qyFunc_inputControllerDidTouchHi:(QYCLA_HNPrivateChatInputController *)inputController didSendMessage:(NSString *)msg {
    [self.detail qyFunc_sendMessageWithHiMsg:msg];
}

- (void)qyFunc_inputControllerDidTouchTaskPhoto {
    [self.detail qyFunc_taskPhoto];
}

- (void)qyFunc_inputControllerDidTouchGiftSendPath:(XZGiftItemBaseModel *)gift {
    [self.detail qyFunc_sendGiftUrlString:gift];
}


- (void)qyFunc_showView {
    
    self.containerView.top = self.view.height;
    self.inputView.top  = self.view.height;
    self.view.hidden = NO;
    
    [UIView animateWithDuration:0.3 animations:^{
        self.inputView.bottom  = self.view.height;
        self.containerView.bottom = self.view.height - self.inputView.height;
    }];
}

- (void)qyFunc_hideView {
    
    [self.view endEditing:YES];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.view.height;
        self.inputView.top  = self.view.height;
    } completion:^(BOOL finished) {
        self.view.hidden = YES;
        
        if (self.qyParm_updateHandler) {
            self.qyParm_updateHandler();
        }
        
        [self.view removeFromSuperview];
        [self removeFromParentViewController];
        
        [self.inputView qyFunc_deallocView];
        
    }];
    
}

- (void)xz_sayHiData {
    
    NSDictionary *qyParm_dict = @{
        @"to_user_id" : self.user_id
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/sayHiList") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        self.inputView.qyParm_sayHiView.titles = responseObject[@"d"][@"list"];




        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
}


- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
    
    
}

@end
