
#import "QYCLA_VoiceRoomSendNoticeView.h"
#import "WHC_AutoLayout.h"
#import <LEEAlert.h>
#import "QYCLA_PlaceholderTextView.h"
#import "SWEETGiftHeadLineModel.h"

@interface QYCLA_VoiceRoomSendNoticeView ()<UIGestureRecognizerDelegate>
@property (nonatomic, weak) QYCLA_PlaceholderTextView *qyParm_signatureTV;

@property(nonatomic, weak) UILabel *qyParm_coinLab;
@property(nonatomic, weak) UILabel *qyParm_mineCoinLab;

@property(nonatomic, assign) BOOL doingFast;
@property(nonatomic, strong) YYTimer *fastTime;


@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UIButton *gbqBtn;


@property (nonatomic, strong) SWEETAllNoticeConfigModel *cmodel;
@end

@implementation QYCLA_VoiceRoomSendNoticeView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self qyFunc_setupUI];
        [self qyFunc_getData];
        [self qyFunc_showView];

        [self qyFunc_addGesture];

    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);

        [self endEditing:true];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
    
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    return YES;
}
- (void)qyFunc_showView {
    self.backgroundColor = [UIColor clearColor];
    self.containerView.alpha = 0;
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.backgroundColor = kRGBColor(0x000000, 0.3);
        weakSelf.containerView.alpha = 1;
    }];
}


- (void)qyFunc_hideView {
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.backgroundColor = [UIColor clearColor];
        weakSelf.containerView.alpha = 0;
    } completion:^(BOOL finished) {
        [weakSelf removeFromSuperview];
    }];
}


- (void)qyFunc_getData {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/getAllPlatformBroadcastConfig") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *d = [responseObject valueForKey:@"d"];

        
        
        SWEETAllNoticeConfigModel *model = [SWEETAllNoticeConfigModel yy_modelWithDictionary:d];
        weakSelf.cmodel = model;
        [weakSelf reloadView];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [Toast showTipsViewWithString:@"网络异常"];
        [weakSelf qyFunc_hideView];
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

- (void)qyFunc_pushNotice {
    MJWeakSelf
    NSString *str = self.qyParm_signatureTV.text;
    if (str.length < 4) {
        [Toast showTipsViewWithString:@"最少输入5个字哦"];
        return;
    }
    NSString *coin = self.qyParm_coinLab.text;
    
    NSMutableDictionary *dic = @{@"content":str,@"room_id":self.room_id,kHMD("pay_coin"):coin}.mutableCopy;

    
    if (!self.gbqBtn.hidden && self.gbqBtn.selected) {
        [dic setValue:@"Y" forKey:kHMD("use_coupon")];

    }else{
        if (coin.integerValue > self.qyParm_mineCoinLab.text.integerValue) {
            [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"余额不足,请充值" message:@"" cancelHandler:^{
            } sureHandler:^{
                [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
                    weakSelf.qyParm_mineCoinLab.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;
                }];
            }];
            return;
        }
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/sendAllPlatformBroadcast") pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *d = [responseObject valueForKey:@"d"];

        
        [weakSelf qyFunc_hideView];
        [Toast showTipsViewWithString:@"发布成功!"];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

- (void)reloadView {
    self.qyParm_coinLab.text = self.cmodel.current_price;

    if (self.cmodel.broadcast_coupon.integerValue > 0) {
        self.containerView.whc_Height(360);
        self.gbqBtn.hidden = false;
        
        [self.gbqBtn setTitle:[NSString stringWithFormat:@"  使用广播券 %@/%@",self.cmodel.broadcast_coupon,self.cmodel.total_broadcast_coupon] forState:UIControlStateNormal];
    }

    
}

- (void)touchGbq:(UIButton *)sender {
    sender.selected = !sender.selected;
    if (sender.selected) {
        sender.layer.borderColor = kThemeAlphaColor(0.1).CGColor;
        sender.backgroundColor = kThemeAlphaColor(0.1);
    }else{
        sender.layer.borderColor = kLineColor.CGColor;
        sender.backgroundColor = kWhiteColor;
    }
}

- (void)touchWenhao {
    if (self.cmodel) {
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, 100, 20)];
        NSMutableAttributedString *att1 = [NSMutableAttributedString new];
        [att1 yy_appendString:@"\n"];

        for (NSDictionary *dic in self.cmodel.desc) {
            NSString *str1 = [dic objectForKey:kHMD("title")];

            NSString *str12 = [dic objectForKey:@"content"];

            [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(str1, @"") color:kTitleColor222 font:kGlobelRegularFont(14)]];
            [att1 yy_appendString:@"\n"];
            [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(str12, @"") color:kTitleColor666 font:kGlobelRegularFont(14)]];
            [att1 yy_appendString:@"\n\n"];
        }
        [att1 yy_appendString:@"\n"];

        att1.yy_lineSpacing = 3;
        LEEAlert.alert.config
        .LeeAddTitle(^(UILabel * _Nonnull label) {
            label.text = @"说明";
            label.font = kGlobelMediumFont(16);
            label.textColor = kTitleColor222;
        })
        .LeeAddContent(^(UILabel * _Nonnull label) {
            label.attributedText = att1;
        })
        .LeeMaxHeight(400)
        .LeeQueue(true)
        .LeePriority(120)
        .LeeClickBackgroundClose(true)
        .LeeShow();
    }
}


- (void)qyFunc_setupUI {
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = [UIColor whiteColor];
    containerView.alpha = 0;
    [self addSubview:containerView];
    containerView.layer.cornerRadius = 18;
    self.containerView = containerView;
    containerView.whc_Size(kScaleWidth(295), 320).whc_Center(0, 0);

    UILabel *titLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    [containerView addSubview:titLab];
    titLab.text = @"全服广播";
    
    UIButton *but1 = [UIButton new];
    [but1 setImage:kIMAGEMake(kHMD("wenh_dark")) forState:UIControlStateNormal];

    [containerView addSubview:but1];
    [but1 addTarget:self action:@selector(touchWenhao) forControlEvents:UIControlEventTouchUpInside];
    
    QYCLA_PlaceholderTextView *qyParm_signatureTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(16, 16, 16, 16);
    qyParm_signatureTV.layer.cornerRadius = 12;
    qyParm_signatureTV.backgroundColor = kBackgroundColor;
    qyParm_signatureTV.qyParm_placeholderColor = kTitleColor999;
    qyParm_signatureTV.maxNumberOfWords = 30;
    qyParm_signatureTV.showTips = YES;
    qyParm_signatureTV.font = kGlobelRegularFont(14);
    qyParm_signatureTV.textColor = kTitleColor222;
    [containerView addSubview:qyParm_signatureTV];
    qyParm_signatureTV.placeholder = @"请输入广播内容";
    self.qyParm_signatureTV = qyParm_signatureTV;
    
    
    MJWeakSelf

    UIButton *but1232 = [UIButton newBtnByPram:kTitleColor666 font:kGlobelMediumFont(14) title:@"取消"];
    but1232.layer.cornerRadius = 20;
    but1232.backgroundColor = kBackgroundColor;
    [containerView addSubview:but1232];
    [but1232 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];
    UIButton *but12322 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"发送"];
//    but12322.layer.cornerRadius = 20;
//    but12322.backgroundColor = kThemeColor;
    [but12322 setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(kScaleWidth(120), 40)] forState:UIControlStateNormal];

    
    [containerView addSubview:but12322];
    [but12322 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_pushNotice];
    }];

    UIView *bg1View = [UIView new];
    bg1View.backgroundColor = kThemeAlphaColor(0.1);
    bg1View.layer.cornerRadius = 14;
    [containerView addSubview:bg1View];
    
    
    UILabel *coinLab = [UILabel newLabByColor:kThemeColor font:kGlobelRegularFont(14)];
    [containerView addSubview:coinLab];
    self.qyParm_coinLab = coinLab;
    
    UIButton *leLab = [UIButton new];
    [leLab setImage:[kIMAGEMake(kHMD("allnotc_coin-")) kkkimageWithTintColor:kThemeColor] forState:UIControlStateNormal];



    [containerView addSubview:leLab];
    UIButton *leLab2 = [UIButton new];
    [leLab2 setImage:[kIMAGEMake(kHMD("allnotc_coin+")) kkkimageWithTintColor:kThemeColor] forState:UIControlStateNormal];

    [containerView addSubview:leLab2];

    
    UIImageView *imccoin = [[UIImageView alloc]initWithImage:kLitCoinImage];
    [containerView addSubview:imccoin];
    UILabel *coinLab232 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
    coinLab232.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;
    self.qyParm_mineCoinLab = coinLab232;
    [containerView addSubview:coinLab232];
    UIImageView *rught = [UIImageView qyFunc_markImageByName:kHMD("right_new")];
    [containerView addSubview:rught];
    
    UIButton *buttt1 = [UIButton new];
    [buttt1 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
            coinLab232.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_coin;
        }];
    }];
    [containerView addSubview:buttt1];
    
    
    UIButton *gbqBtn = [UIButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(12) title:@"    使用广播券  "];
    gbqBtn.contentEdgeInsets = UIEdgeInsetsMake(0, 10, 0, 10);
    [gbqBtn setImage:kIMAGEMake(kHMD("jw_gbq")) forState:UIControlStateNormal];

    [gbqBtn setImage:[kIMAGEMake(kHMD("jw_gbq")) kkkimageWithTintColor:kThemeColor] forState:UIControlStateSelected];

    [gbqBtn setTitleColor:kThemeColor forState:UIControlStateSelected];
    
    gbqBtn.layer.cornerRadius = kScaleWidth(14);
    gbqBtn.layer.borderColor = kLineColor.CGColor;
    gbqBtn.layer.borderWidth = 1;
    
    [gbqBtn addTarget:self action:@selector(touchGbq:) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:gbqBtn];
    self.gbqBtn = gbqBtn;
    gbqBtn.hidden = true;
    
    rught.whc_Size(12, 12).whc_RightSpaceEqualView(qyParm_signatureTV).whc_CenterYToView(0, coinLab);
    coinLab232.whc_RightSpaceToView(1, rught).whc_CenterYToView(0, rught).whc_WidthAuto();
    imccoin.whc_Size(kScaleWidth(12), kScaleWidth(12)).whc_CenterYToView(0, rught).whc_RightSpaceToView(3, coinLab232);
    buttt1.whc_RightSpaceEqualView(rught).whc_LeftSpaceEqualView(imccoin).whc_CenterYToView(0, imccoin).whc_HeightEqualView(coinLab232);

    gbqBtn.whc_TopSpaceToView(kMargin16, imccoin).whc_LeftSpace(kScaleWidth(20)).whc_Height(kScaleWidth(28));
    
    titLab.whc_TopSpace(16).whc_CenterX(0);
    but1.whc_LeftSpaceToView(5, titLab).whc_CenterYToView(0, titLab);
    qyParm_signatureTV.whc_Size(kScaleWidth(263), 140).whc_CenterX(0).whc_TopSpaceToView(16, titLab);

    but1232.whc_Size(kScaleWidth(120), 40).whc_BottomSpace(22).whc_LeftSpace(kScaleWidth(20));
    but12322.whc_SizeEqualView(but1232).whc_BottomSpace(22).whc_RightSpace(kScaleWidth(20));
    
    
    coinLab.whc_LeftSpaceEqualViewOffset(qyParm_signatureTV, kScaleWidth(36)).whc_Height(28).whc_TopSpaceToView(16, qyParm_signatureTV).whc_WidthAuto();
    leLab.whc_Size(28, 28).whc_CenterYToView(0, coinLab).whc_RightSpaceToView(kScaleWidth(7), coinLab);
    leLab2.whc_SizeEqualView(leLab).whc_CenterYToView(0, coinLab).whc_LeftSpaceToView(kScaleWidth(7), coinLab);
    bg1View.whc_HeightEqualView(coinLab).whc_CenterYToView(0, coinLab).whc_LeftSpaceEqualViewOffset(leLab, 0).whc_RightSpaceEqualViewOffset(leLab2, 0);
    

    [leLab addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf timeJian];
    }];

    [leLab2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf timeAdd];
    }];

    UILongPressGestureRecognizer *gems2 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(longclick2:)];
    [leLab addGestureRecognizer:gems2];

    UILongPressGestureRecognizer *gems = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(longclick:)];
    [leLab2 addGestureRecognizer:gems];
    coinLab.text = @"0";

}

- (void)longclick:(UILongPressGestureRecognizer*)sender{
    if (sender.state == UIGestureRecognizerStateBegan){
        self.doingFast = true;
    }else if (sender.state == UIGestureRecognizerStateEnded){
        self.doingFast = false;
    }
    [self changeCoin:true];
}
- (void)longclick2:(UILongPressGestureRecognizer*)sender{
    if (sender.state == UIGestureRecognizerStateBegan){
        self.doingFast = true;
    }else if (sender.state == UIGestureRecognizerStateEnded){
        self.doingFast = false;
    }
    [self changeCoin:false];
}

- (void)changeCoin:(BOOL)isAdd {
    if (self.doingFast && !self.fastTime) {
        self.fastTime = [YYTimer timerWithTimeInterval:0.2 target:self selector:isAdd?@selector(timeAdd):@selector(timeJian) repeats:true];
    }else{
        if (!self.doingFast) {
            [self.fastTime invalidate];
            self.fastTime = nil;
        }
    }
}

- (void)timeAdd {
    NSInteger cin = 500;
    if (self.cmodel) {
        cin = self.cmodel.incr.integerValue;
        NSInteger int1 = self.qyParm_coinLab.text.integerValue + cin;
        if (int1 > self.cmodel.limit.integerValue) {
            self.qyParm_coinLab.text = self.cmodel.limit;
            [Toast showTipsViewWithString:[NSString stringWithFormat:@"全服广播最高%@%@",self.cmodel.limit,kCoinName]];
            return;
        }
    }
    self.qyParm_coinLab.text = @(self.qyParm_coinLab.text.integerValue + cin).stringValue;
}
- (void)timeJian {
    NSInteger cin = 500;
    if (self.cmodel) {
        cin = self.cmodel.incr.integerValue;
        NSInteger int1 = self.qyParm_coinLab.text.integerValue - cin;
        if (int1 < self.cmodel.unit_price.integerValue) {
            self.qyParm_coinLab.text = self.cmodel.unit_price;
            [Toast showTipsViewWithString:[NSString stringWithFormat:@"全服广播最低%@%@",self.cmodel.unit_price,kCoinName]];
            return;
        }
    }

    self.qyParm_coinLab.text = @(self.qyParm_coinLab.text.integerValue - cin).stringValue;
}

@end
