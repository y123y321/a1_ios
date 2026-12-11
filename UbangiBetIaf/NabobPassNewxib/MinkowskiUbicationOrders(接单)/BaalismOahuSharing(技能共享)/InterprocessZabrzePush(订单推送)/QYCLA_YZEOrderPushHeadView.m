
#import "QYCLA_YZEOrderPushHeadView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_XZTimeCountdown.h"
#import "QYCLA_PrivateChatDetailBaseModel.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_DispathcCenterModel.h"
#import "QYCLA_DispatchCenterMainVC.h"

#import "QYCLA_BeckoningVM.h"

@interface QYCLA_YZEOrderPushHeadView()

@property (nonatomic, weak) UIImageView *userImg;
@property (nonatomic, weak) UILabel *qyParm_contentLab;

@property (nonatomic, weak) UILabel *qyParm_contentLab2;


@property (nonatomic, weak) UILabel *botLab1;
@property (nonatomic, weak) UILabel *botLab2;


@property (nonatomic, weak) QYCLA_GradientButton *qyParm_rightBtn;
@property (nonatomic, strong) QYCLA_PrivateChatDetailBaseModel *model;

@property (nonatomic, strong) QYCLA_XZTimeCountdown *timer;


@property(nonatomic,assign)CGPoint qyParm_initialPoint;

@property(nonatomic,assign)CGPoint startPoint;

@property(nonatomic,assign)CGPoint qyParm_currtPoint;


@property (nonatomic, strong) QYCLA_XdlmCardOrderModel *xdlmModel;

@end

@implementation QYCLA_YZEOrderPushHeadView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self eiliao_setUpView];
        [self addGet];

    }
    return self;
}

- (instancetype)initWithFrame2:(CGRect)frame{
    
    if (self = [super initWithFrame:frame]) {
        
        [self eiliao_setUpView1];
        [self addGet];

    }
    return self;
}
- (instancetype)initWithFrame3:(CGRect)frame{
    
    if (self = [super initWithFrame:frame]) {
        [self eiliao_setUpView2];
        self.userInteractionEnabled = true;
        MJWeakSelf
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf hideView:false];
        }]];
    }
    return self;
}

- (instancetype)initWithFrame4:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self eiliao_setUpView3];
        self.userInteractionEnabled = true;
        MJWeakSelf
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf hideView:false];
        }]];
    }
    return self;
}

- (void)addGet {
    self.userInteractionEnabled = true;
    MJWeakSelf
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf hideView:true];
    }]];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{

    UITouch *touchs = [touches anyObject];
    CGPoint startP = [touchs locationInView:self];
    self.startPoint = startP;
}
- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    UITouch *touc = [touches anyObject];
    CGPoint movePoint = [touc locationInView:self];
    self.qyParm_currtPoint = movePoint;

    if (self.qyParm_currtPoint.y > self.startPoint.y) {
        return;
    }
    CGFloat dy = self.qyParm_currtPoint.y - self.startPoint.y;
    CGPoint center = self.center;
    center.y += dy;
    self.center = center;
}
- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    if (self.qyParm_initialPoint.y/2.0 < self.center.y) {
        self.center = self.qyParm_initialPoint;
    }else{
        [UIView animateWithDuration:0.2 animations:^{
            [self setMj_y:- self.height - kStatusBarHeight];
        } completion:^(BOOL finished) {
            [self qyFunc_deallocView];
        }];
    }
}
- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{

}
- (void)qyFunc_deallocView {
    if (self.canshowBlock) {
        self.canshowBlock(true);
    }
    [self.timer stop];
    self.timer = nil;
    [self removeFromSuperview];
}
- (void)clickClose {
    [self qyFunc_deallocView];
}

- (void)request:(BOOL)agree {
    NSString *url = qyParm_MCOTechnicianOrderRefuse;
    if (agree) {
        url = qyParm_MCOTechnicianOrderAccept;
    }
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:@{kHMD("order_id") : self.model.order.order_id} qySucHandler:^(id  _Nonnull responseObject) {


        kStrongObj(self);
        [self hideView:true];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        kStrongObj(self);
        [self hideView:false];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:YES];
}

- (void)clickLeft {
    [self request:false];
}

- (void)clickRight {
    [self request:true];
}

- (void)hideView:(BOOL)push {
    if (self.canshowBlock) {
        self.canshowBlock(true);
    }
    MJWeakSelf
    [UIView animateWithDuration:0.2 animations:^{
        [weakSelf setMj_y:- weakSelf.height - kStatusBarHeight];
        if (push) {
            [weakSelf pushPrivateVC];
        }
    } completion:^(BOOL finished) {
        [weakSelf qyFunc_deallocView];
    }];
}

- (void)setViewData:(NSDictionary *)data{
    self.qyParm_initialPoint = CGPointMake(kWidth/2, kStatusBarHeight+5+self.height/2);
    QYCLA_PrivateChatDetailBaseModel *model = [QYCLA_PrivateChatDetailBaseModel yy_modelWithJSON:[data yy_modelToJSONString]];
    HNPrivateChatOrderModel *order = model.order;
    
    [self.userImg qyFunc_setImageWithUrl:model.fromUser.user_avatar];
    
    
    
    NSMutableAttributedString *contentAttri = [QYCLA_YZEGlobalTool qyFunc_markString:order.skill_name color:kTitleColor222 font:kGlobelMediumFont(16)];
    [contentAttri appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"   %@",order.order_single_coin] color:kRedColor font:kGlobelMediumFont(16)]];
    [contentAttri appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kCoinNameTechnician color:kRedColor font:kGlobelMediumFont(12)]];
    
     

    [self.qyParm_contentLab setAttributedText:contentAttri];
    
    self.botLab1.text = [NSString stringWithFormat:@"  %@  ",order.order_accompany_type];
    self.botLab2.text = [NSString stringWithFormat:@"  %@  ",order.order_skill_unit];

    self.model = model;
    
        

    kWeakObj(self);
    [self.timer StarTime:60 qyParm_timeCallBack:^(NSString * _Nonnull time) {
        kStrongObj(self);
        if ([time isEqualToString:@"0"]) {



            [self hideView:false];
        }
    } type:(XZTimeCountdownTimeTypeMMSS)];

    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOPrivateChatPushVCNotification toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *user_id = [userInfo valueForKey:@"user_id"];



        if ([user_id isEqualToString:model.fromUser.user_id]) {
            [self hideView:false];
        }
    }];
}


- (void)eiliao_setUpView {
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("order_push_head_bg"))];

    [self addSubview:img];
    [img whc_AutoSize:0 top:0 right:0 bottom:0];
    
    
    
    UIImageView *userImg = [[UIImageView alloc]init];
    [self addSubview:userImg];
    kCornerViewBorderRadius(userImg, kScaleWidth(12), 0, [UIColor clearColor]);
    self.userImg = userImg;
    
    
    UILabel *lab = [UILabel new];
    [self addSubview:lab];
    self.qyParm_contentLab = lab;
    
    
    UILabel *lab1 = [UILabel new];
    lab1.textColor = kTitleColor666;
    lab1.font = kGlobelRegularFont(10);
    lab1.backgroundColor = kLineColor;
    [self addSubview:lab1];
    self.botLab1 = lab1;
    
    UILabel *lab12 = [UILabel new];
    lab12.textColor = kTitleColor666;
    lab12.font = kGlobelRegularFont(10);
    lab12.backgroundColor = kLineColor;
    [self addSubview:lab12];
    self.botLab2 = lab12;

    kCornerViewBorderRadius(lab1, 3, 0, [UIColor clearColor]);
    kCornerViewBorderRadius(lab12, 3, 0, [UIColor clearColor]);

    
    
    UIButton *qyParm_rightBtn = [[UIButton alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(76), kScaleWidth(28))];
    qyParm_rightBtn.backgroundColor = kThemeColor;
    [qyParm_rightBtn setTitle:@"立即接单" forState:UIControlStateNormal];
    [qyParm_rightBtn.titleLabel setFont:kGlobelMediumFont(11)];
    [qyParm_rightBtn setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    [qyParm_rightBtn addTarget:self action:@selector(clickRight) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_rightBtn];
    kCornerViewBorderRadius(qyParm_rightBtn, kScaleWidth(14), 0, kColor(0x000000));
    
    
    userImg.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(22)).whc_Size(kScaleWidth(24), kScaleWidth(24));

    lab.whc_CenterYToView(0, userImg).whc_LeftSpaceToView(8, userImg);
    qyParm_rightBtn.whc_RightSpace(kMargin16).whc_CenterY(0).whc_Size(kScaleWidth(76), kScaleWidth(28));
    lab1.whc_TopSpaceToView(8, lab).whc_LeftSpaceEqualView(lab).whc_Height(kScaleWidth(18));
    lab12.whc_CenterYToView(0, lab1).whc_LeftSpaceToView(8, lab1).whc_Height(kScaleWidth(18));
}




- (void)eiliao_setUpView1 {
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("order_push_head_bg"))];

    [self addSubview:img];
    [img whc_AutoSize:0 top:0 right:0 bottom:0];
 
    UIImageView *userImg = [[UIImageView alloc]init];
    [self addSubview:userImg];
    kCornerViewBorderRadius(userImg, kScaleWidth(12), 0, [UIColor clearColor]);
    self.userImg = userImg;
    
    
    UILabel *lab = [UILabel new];
    [self addSubview:lab];
    self.qyParm_contentLab = lab;
    
    
    UILabel *lab1 = [UILabel new];
    lab1.textColor = kTitleColor222;
    lab1.font = kGlobelMediumFont(14);
    [self addSubview:lab1];
    self.botLab1 = lab1;
    

    
    userImg.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(22)).whc_Size(kScaleWidth(24), kScaleWidth(24));

    lab.whc_CenterYToView(0, userImg).whc_LeftSpaceToView(8, userImg);
    lab1.whc_TopSpaceToView(kScaleWidth(10), lab).whc_LeftSpaceEqualView(userImg).whc_RightSpace(kMargin16);

}


- (void)setViewData2:(NSDictionary *)data{
    self.qyParm_initialPoint = CGPointMake(kWidth/2, kStatusBarHeight+5+self.height/2);
    QYCLA_PrivateChatDetailBaseModel *model = [QYCLA_PrivateChatDetailBaseModel yy_modelWithJSON:[data yy_modelToJSONString]];
    
    [self.userImg qyFunc_setImageWithUrl:model.fromUser.user_avatar];
    
    
    
    
    NSMutableAttributedString *contentAttri = [QYCLA_YZEGlobalTool qyFunc_markString:model.fromUser.user_nickname color:kTitleColor222 font:kGlobelMediumFont(12)];

    [self.qyParm_contentLab setAttributedText:contentAttri];
    
    self.botLab1.text =  model.content;

    self.model = model;
    
        

    kWeakObj(self);
    [self.timer StarTime:5 qyParm_timeCallBack:^(NSString * _Nonnull time) {
        kStrongObj(self);
        if ([time isEqualToString:@"0"]) {



            [self hideView:false];
        }
    } type:(XZTimeCountdownTimeTypeMMSS)];

    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOPrivateChatPushVCNotification toHandler:^(NSDictionary *routerParameters) {
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *user_id = [userInfo valueForKey:@"user_id"];



        if ([user_id isEqualToString:model.fromUser.user_id]) {
            [self hideView:false];
        }
    }];

}




- (QYCLA_XZTimeCountdown *)timer{
    if (!_timer) {
        _timer = [[QYCLA_XZTimeCountdown alloc]init];
    }
    return _timer;
}




- (void)pushPrivateVC {
    QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
    for (UIViewController *vc in [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.viewControllers) {
        if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
            QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
            if ([chat1.user_id isEqualToString:_model.fromUser.user_id]) {
                qyParm_chat = chat1;
                break;
            }
        }
    }
    if (!qyParm_chat) {
        [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:_model.fromUser.user_id];
    }
}


- (void)eiliao_setUpView2 {
    self.layer.borderWidth = 1;
    self.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;

    self.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
    self.layer.cornerRadius = 12;
    self.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
    self.layer.shadowOffset = CGSizeMake(0,0);
    self.layer.shadowOpacity = 1;
    self.layer.shadowRadius = 4;
    
 
    
    
    UIImageView *userImg = [[UIImageView alloc]init];
    [self addSubview:userImg];
    kCornerViewBorderRadius(userImg, kScaleWidth(12), 0, [UIColor clearColor]);
    self.userImg = userImg;
    
    
    UILabel *lab = [UILabel new];
    [self addSubview:lab];
    self.qyParm_contentLab = lab;
    
    
    UILabel *lab1 = [UILabel new];
    lab1.textColor = kTitleColor666;
    lab1.font = kGlobelRegularFont(10);
    lab1.backgroundColor = kLineColor;
    [self addSubview:lab1];
    self.botLab1 = lab1;
    
    UILabel *lab12 = [UILabel new];
    lab12.textColor = kTitleColor666;
    lab12.font = kGlobelRegularFont(10);
    lab12.backgroundColor = kLineColor;
    [self addSubview:lab12];
    self.botLab2 = lab12;

    UILabel *lab3 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    lab3.numberOfLines = 0;
    [self addSubview:lab3];
    self.qyParm_contentLab2 = lab3;

    kCornerViewBorderRadius(lab1, 3, 0, [UIColor clearColor]);
    kCornerViewBorderRadius(lab12, 3, 0, [UIColor clearColor]);

    
    
    UIButton *qyParm_rightBtn = [[UIButton alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(54), kScaleWidth(28))];
    qyParm_rightBtn.backgroundColor = kThemeColor;
    [qyParm_rightBtn setTitle:@"抢单" forState:UIControlStateNormal];
    [qyParm_rightBtn.titleLabel setFont:kGlobelMediumFont(11)];
    [qyParm_rightBtn setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    [qyParm_rightBtn addTarget:self action:@selector(clickRight2) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_rightBtn];
    kCornerViewBorderRadius(qyParm_rightBtn, kScaleWidth(14), 0, kColor(0x000000));
    
    
    userImg.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(12)).whc_Size(kScaleWidth(24), kScaleWidth(24));

    lab.whc_CenterYToView(0, userImg).whc_LeftSpaceToView(8, userImg);
    qyParm_rightBtn.whc_RightSpace(kMargin16).whc_TopSpace(kScaleWidth(24)).whc_Size(kScaleWidth(54), kScaleWidth(28));
    lab1.whc_TopSpaceToView(8, lab).whc_LeftSpaceEqualView(lab).whc_Height(kScaleWidth(18));
    lab12.whc_CenterYToView(0, lab1).whc_LeftSpaceToView(8, lab1).whc_Height(kScaleWidth(18));

    lab3.whc_TopSpaceToView(kScaleWidth(8), lab1).whc_LeftSpaceEqualView(lab1).whc_RightSpace(kScaleWidth(75)).whc_HeightAuto();
    lab3.alpha = 0;
    
    UIButton *upBut = [UIButton new];
    [upBut setImage:[kIMAGEMake(kHMD("my_bill_detail_down")) imageChangeColor:kBackgroundColor] forState:UIControlStateNormal];
    [upBut setImage:[kIMAGEMake(kHMD("my_bill_detail_up")) imageChangeColor:kBackgroundColor] forState:UIControlStateSelected];
    [self addSubview:upBut];
    MJWeakSelf
    [upBut addTarget:self action:@selector(touchUpBtn:) forControlEvents:UIControlEventTouchUpInside];
    upBut.whc_CenterX(0).whc_BottomSpace(kScaleWidth(8)).whc_Size(kScaleWidth(13), kScaleWidth(13));
}
- (void)touchUpBtn:(UIButton *)sender {
    sender.selected = !sender.selected;
    MJWeakSelf
    [UIView animateWithDuration:0.2 animations:^{
        weakSelf.height = kScaleWidth(84) + (sender.selected?weakSelf.qyParm_contentLab2.height+13:0);
        weakSelf.qyParm_contentLab2.alpha = sender.selected?1:0;
    } completion:^(BOOL finished) {
        weakSelf.qyParm_initialPoint = CGPointMake(kWidth/2, kStatusBarHeight+5+weakSelf.height/2);
    }];
}
 


- (void)setViewData3:(NSDictionary *)data{
    self.qyParm_initialPoint = CGPointMake(kWidth/2, kStatusBarHeight+5+self.height/2);
    
    QYCLA_DispathcCenterModel *model = [QYCLA_DispathcCenterModel yy_modelWithDictionary:data];

    
    [self.userImg qyFunc_setImageWithUrl:model.user_avatar];
    
    
    
    NSMutableAttributedString *contentAttri = [QYCLA_YZEGlobalTool qyFunc_markString:model.skill_name color:kTitleColor222 font:kGlobelMediumFont(16)];
    [contentAttri appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"   %@",model.order_coin] color:kRedColor font:kGlobelMediumFont(16)]];
    
     

    [self.qyParm_contentLab setAttributedText:contentAttri];
    
    self.botLab1.text = [NSString stringWithFormat:@"  %@  ",model.accompany_type];
    self.botLab2.text = [NSString stringWithFormat:@"  %@  ",model.skill_unit];

    self.model = model;
    
    self.qyParm_contentLab2.text = kstrForMat(@"其他期望：", model.wish_desc.isNotBlank?model.wish_desc:@"无");
    
    kWeakObj(self);
    [self.timer StarTime:10 qyParm_timeCallBack:^(NSString * _Nonnull time) {
        kStrongObj(self);
        if ([time isEqualToString:@"0"]) {

            [self hideView:false];
        }
    } type:(XZTimeCountdownTimeTypeMMSS)];
}


- (void)clickRight2 {
    MJWeakSelf
    [[RequestManager
      shareInstance]qyFunc_requestWithPath:kHMD("technician/order/acceptReleaseOrder") pamameters:@{kHMD("release_order_id"):((QYCLA_DispathcCenterModel *)self.model).release_order_id} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dat =  responseObject[@"d"];

        [weakSelf hideView:false];
        [weakSelf pushOrderCenter];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf hideView:false];
    }showLoading:true];

}

- (void)pushOrderCenter {
    for (UIViewController *vc in [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.viewControllers) {
        if ([vc isKindOfClass:[QYCLA_DispatchCenterMainVC class]]) {
            return;
        }
    }
    QYCLA_DispatchCenterMainVC *order = [[QYCLA_DispatchCenterMainVC alloc] init];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:order animated:YES];
}



- (void)eiliao_setUpView3 {
    self.qyParm_initialPoint = CGPointMake(kWidth/2, kStatusBarHeight+5+self.height/2);

    UIImageView *imgbg = [UIImageView qyFunc_markImageByName:@"xddxh_pd_bg"];
    [self addSubview:imgbg];
    imgbg.whc_Size(kWidth, kScaleWidth(171)).whc_Center(0, 0);
    
    UILabel *lefLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    lefLab.text = @"派单中心";
    [self addSubview:lefLab];
    lefLab.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    
    UILabel *cenLab = [UILabel new];
    [self addSubview:cenLab];
    self.qyParm_contentLab = cenLab;
    cenLab.whc_LeftSpace(kMargin16).whc_TopSpaceToView(8, lefLab).whc_RightSpace(kMargin16).whc_HeightAuto();
    cenLab.numberOfLines = 0;
    

    UIButton *centBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(16) title:@"抢单"];
    [self addSubview:centBtn];
    self.qyParm_rightBtn = centBtn;
    [centBtn setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(kScaleWidth(200), kScaleWidth(40))] forState:UIControlStateNormal];
    
    centBtn.whc_Size(kScaleWidth(200), kScaleWidth(40)).whc_CenterX(0).whc_BottomSpace(kScaleWidth(14));
    
    [centBtn addTarget:self action:@selector(touchQiangdan:) forControlEvents:UIControlEventTouchUpInside];
    
}

- (void)setViewData4:(NSDictionary *)data{
    
    QYCLA_XdlmCardOrderModel *model = [QYCLA_XdlmCardOrderModel yy_modelWithDictionary:data];
    self.xdlmModel = model;
    
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:[model.user_nickname qyFunc_returnMaxLengthStr:5] color:kThemeColor font:kGlobelRegularFont(14)];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"下了一单心动的信号，赶紧抢单吧～%@（此订单为%@）",(kWidth==375?@"":@"\n"),model.skill_name] color:kTitleColor222 font:kGlobelRegularFont(14)]];
    
    self.qyParm_contentLab.attributedText = att1;

    kWeakObj(self);
    [self.timer StarTime:10 qyParm_timeCallBack:^(NSString * _Nonnull time, NSInteger second) {
        kStrongObj(self);
        [self.qyParm_rightBtn setTitle:[NSString stringWithFormat:@"抢单%@",time] forState:UIControlStateNormal];
        if ([time isEqualToString:@"0"]) {
            [self hideView:false];
        }
    }];

}

- (void)touchQiangdan:(UIButton *)sender {
    [self hideView:false];
    MJWeakSelf
    QYCLA_XdlmCardOrderModel *ordeMoeld = self.xdlmModel;
    [QYCLA_BeckoningVM qyFunc_xdlmAcceptOrderWithOrder:ordeMoeld qySucHandler:^(id  _Nonnull responseObject) {
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    }];
}

@end
