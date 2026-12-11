//
//  QYCLA_JungleBagMainView.m
//  QYPUCT
//
//  Created by wqw on 2022/4/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_JungleBagMainView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_LiveJungleBagVM.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_JungleBagLogView.h"
#import "LEEAlert.h"
#import "QYCLA_EggInstructionView.h"

#import "QYCLA_SVGPas.h"
#import "QYCLA_JungleBagRuleView.h"

@interface QYCLA_JungleBagMainView ()<UIGestureRecognizerDelegate,UITextFieldDelegate,SVGAPlayerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIButton *containerTopimg;


@property(nonatomic, weak) UILabel *countLab;;
@property(nonatomic, weak) UILabel *coinLab;


@property(nonatomic, weak) UIView *countView;

@property(nonatomic, strong) QYCLA_JungleBagConfigModel *configModel;


@property(nonatomic, strong) SVGAPlayer *centPlayer;
@property(nonatomic, assign) BOOL isPlaying;


@property(nonatomic, assign) BOOL ismyLive;
@end


@implementation QYCLA_JungleBagMainView

- (instancetype)initWithFrame:(CGRect)frame withIsMyLive:(BOOL)ismyLive
{
    self = [super initWithFrame:frame];
    if (self) {
        self.ismyLive = ismyLive;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_showView];
    
        [self getData];

    }
    return self;
}



- (void)touchBuy {

    if (!self.to_user_id.isNotBlank) {
        return;;
    }
    /////////
    MJWeakSelf
    [QYCLA_LiveJungleBagVM qyFunc_openLuckyBagWithParameters:@{@"number":self.countLab.text,@"to_user_id":self.to_user_id} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSString *user_coin = [NSString stringWithFormat:@"%@", [responseObject valueForKey:@"user_coin"]];
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_coin = user_coin;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
//        if (responseObject[kPushData]) {
//            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:responseObject[kPushData] groupId:@"138"];
//        }
        weakSelf.isPlaying = true;
        
        MJWeakSelf
        [KKPSVG playByName2:@"junglebag_start" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.centPlayer.videoItem = videoItem;
            [weakSelf.centPlayer startAnimation];
            
            [UIView animateWithDuration:0.2 animations:^{
                [weakSelf.containerView viewWithTag:88989].alpha = 0;
            }];
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.4 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [UIView animateWithDuration:0.3 animations:^{
                    weakSelf.containerView.alpha = 0;
                } completion:^(BOOL finished) {
    //                [self removeFromSuperview];
                }];
            });
        }];

    }];
}

- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player{
    [UIView animateWithDuration:0.3 animations:^{
        self.alpha = 0;
    }completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}


- (void)getData {
    MJWeakSelf
    [QYCLA_LiveJungleBagVM qyFunc_luckyBagConfigWithParameters:@{@"get_conf":@"N"} qySucHandler:^(id  _Nonnull responseObject) {
        QYCLA_JungleBagConfigModel *model = [QYCLA_JungleBagConfigModel yy_modelWithDictionary:responseObject];
        weakSelf.configModel = model;
        [weakSelf reloadView];
    }];
}


- (void)reloadView {
    if (self.ismyLive) {
        [((UIButton *)self.countLab) setTitle:[NSString stringWithFormat:@"当前拥有%@颗",@(self.configModel.jungle_star_num).stringValue] forState:UIControlStateNormal];

        NSString *counstr = @(self.configModel.total_star_num).stringValue;
        NSString *stra = [NSString stringWithFormat:@"已累计获得%@颗丛林之星",counstr];
        NSMutableAttributedString *atr = [QYCLA_YZEGlobalTool qyFunc_markString:stra color:kColor(0x0D5A2F) font:kGlobelRegularFont(14)];
        [atr yy_setColor:kColor(0xF46F07) range:[stra rangeOfString:counstr]];
        self.coinLab.attributedText = atr;
    }else{
        self.coinLab.text = @(self.configModel.bag_price).stringValue;
    }
}


- (void)touchRule {
    QYCLA_JungleBagRuleView *view = [QYCLA_JungleBagRuleView new];
    [self showOtherView:true :view];
}


- (void)touchRecord {
    QYCLA_JungleBagLogView *view = [QYCLA_JungleBagLogView new];
    view.isMylive = self.ismyLive;
    [self showOtherView:false :view];
}

- (void)showOtherView:(BOOL)isRule :(UIView *)view{
    
    LEEAlert.actionsheet.config
    .LeeCustomView(view)
    .LeeBackGroundColor([UIColor clearColor])
    .LeeShadowColor([UIColor clearColor])
    .LeeHeaderColor([UIColor clearColor])
    .LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0))
    .LeeHeaderColor([UIColor clearColor])
    .LeeBackgroundStyleTranslucent(0)
    .LeeActionSheetBottomMargin(-kSafeAreaBottomHeight)
    .LeeActionSheetBackgroundColor([UIColor clearColor])
    .LeeCornerRadii(CornerRadiiMake(0, 0, 0, 0))
    .LeeAvoidKeyboard(false)
    .LeeIsScrollEnabled(false)
    .LeeMaxWidth(kWidth)
    .LeeQueue(true)
    .LeePriority(100)
    .LeeClickBackgroundClose(true)
    .LeeCloseComplete(^{
        [self.containerTopimg setBackgroundImage:kIMAGEMake(@"jungle_top1") forState:UIControlStateNormal];
    })
    .LeeShow();
    
    [self.containerTopimg setBackgroundImage:kIMAGEMake(isRule?@"jungle_top3":@"jungle_top2") forState:UIControlStateNormal];
    
}

- (void)touchCount {
    NSArray *arr = @[@"99 长长久久",@"66 一切顺利",@"10 十全十美",@"1 一心一意"];
    CGFloat h = kScaleWidth((29+6) * (arr.count + 1) + 22);
    CGFloat y = kScaleWidth(195 + 150);
    if (!self.countView) {
        UIView *countView = [UIView new];
        self.countView = countView;
        [self.containerView addSubview:countView];
        countView.frame = CGRectMake(kScaleWidth(112), y , kScaleWidth(151), 0);
        countView.layer.masksToBounds = true;
        
        UIImageView *bgimg = [[UIImageView alloc]initWithImage:[kIMAGEMake(@"jungle_ctbg") qyFunc_defaultCapInsetsResizableImage]];
        [countView addSubview:bgimg];
        [bgimg whc_AutoSize:0 top:0 right:0 bottom:0];
        bgimg.contentMode = UIViewContentModeScaleToFill;
        
        CGFloat top = kScaleWidth(12);
        for (NSInteger idx = 0; idx<arr.count; idx++) {
            UIButton *but1 = [UIButton newBtnByPram:kColor(0xA54A00) font:kGlobelSemiboldFont(14) title:arr[idx]];
            [but1 setBackgroundImage:kIMAGEMake(@"jungle_ctctbg") forState:UIControlStateNormal];
            [countView addSubview:but1];
            but1.whc_Size(kScaleWidth(120), kScaleWidth(29)).whc_CenterX(0).whc_TopSpace(top);
            [but1 addTarget:self action:@selector(touchCountBtn:) forControlEvents:UIControlEventTouchUpInside];
            but1.tag = idx;
            top += kScaleWidth(36);
        }
        
        UITextField *botview = [UITextField new];
        botview.delegate = self;
        [countView addSubview:botview];
        botview.whc_Size(kScaleWidth(120), kScaleWidth(29)).whc_TopSpace(top).whc_CenterX(0);
        botview.textAlignment = NSTextAlignmentCenter;
        botview.keyboardType = UIKeyboardTypeNumberPad;
        botview.font = kGlobelSemiboldFont(14);
        botview.textColor = kColor(0xA54A00);
        botview.backgroundColor = kColor(0xD18100);
        botview.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kColor(0xA54A00)} text:@"自定义数量"];
        botview.layer.cornerRadius = kScaleWidth(14.5);
        
        botview.tag = 788;
    }
    
    if (self.countView.height != 0) {
        [self hideCountView];
        return;;
    }
    
    
    self.countView.height = 0;
    [UIView animateWithDuration:0.4 animations:^{
        self.countView.height = h;
        self.countView.mj_y = y-h;
    }];
    

}



- (void)textFieldDidEndEditing:(UITextField *)textField{
    NSInteger str = textField.text.integerValue;
    if (str == 0) {
        str = 1;
    }else if (str > 100){
        str = 100;
    }
    [self changeCount:@(str).stringValue];
    textField.text = self.countLab.text;
}

- (void)touchCountBtn:(UIButton *)sender {
    NSArray *arr = @[@"99",@"66",@"10",@"1"];
    [self changeCount:arr[sender.tag]];
    [self hideCountView];
}

- (void)changeCount:(NSString *)str {
    self.countLab.text = str;
    if (!self.configModel) {
        self.coinLab.text = @(str.integerValue * 200).stringValue;
        return;
    }
    self.coinLab.text = @(str.integerValue * self.configModel.bag_price).stringValue;
}


- (void)qyFunc_setUpView {

    CGFloat containerViewW = kScaleWidth(375);
    CGFloat containerViewH = kScaleWidth(505) ;
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);

    UIImageView *bgView = [UIImageView qyFunc_markImageByName:@"jungle_bg"];
    [containerView addSubview:bgView];
    [bgView whc_AutoSize:0 top:0 right:0 bottom:0];

    
    SVGAPlayer *plae = [SVGAPlayer new];
    plae.tag = 88989;
    plae.userInteractionEnabled = false;
    [containerView addSubview:plae];
    [plae whc_AutoSize:0 top:0 right:0 bottom:0];

    
    UIButton *topimg = [UIButton new];
    topimg.userInteractionEnabled = false;
    [topimg setBackgroundImage:kIMAGEMake(@"jungle_top1") forState:UIControlStateNormal];
    
//    UIImageView *topimg = [UIImageView qyFunc_markImageByName:@"jungle_top1"];
    [containerView addSubview:topimg];
    topimg.whc_Height(kScaleWidth(93)).whc_LeftSpace(0).whc_TopSpace(0).whc_RightSpace(0);
    self.containerTopimg = topimg;
    
    
    UIButton *rightbtn1 = [UIButton newBtnByPram:kColor(0xE3E3E3) font:kGlobelRegularFont(10) title:@"玩法"];
    rightbtn1.backgroundColor = kRGBColor(0x000000, 0.3);
    kCornerViewBorderRadius(rightbtn1, kScaleWidth(16), 1, kColor(0xE3E3E3));
    [containerView addSubview:rightbtn1];
    
    UIButton *rightbtn12 = [UIButton newBtnByPram:kColor(0xE3E3E3) font:kGlobelRegularFont(10) title:@"记录"];
    rightbtn12.backgroundColor = kRGBColor(0x000000, 0.3);
    kCornerViewBorderRadius(rightbtn12, kScaleWidth(16), 1, kColor(0xE3E3E3));
    [containerView addSubview:rightbtn12];
    
    [rightbtn1 addTarget:self action:@selector(touchRule) forControlEvents:UIControlEventTouchUpInside];
    [rightbtn12 addTarget:self action:@selector(touchRecord) forControlEvents:UIControlEventTouchUpInside];
    rightbtn1.whc_SizeWH(kScaleWidth(32)).whc_RightSpace(kScaleWidth(20)).whc_TopSpace(kScaleWidth(100));
    rightbtn12.whc_SizeEqualView(rightbtn1).whc_CenterXToView(0, rightbtn1).whc_TopSpaceToView(kScaleWidth(20), rightbtn1);
    


    UILabel *topLab = [UILabel newLabByColor:kColor(0xDAFFDB) font:kGlobelSemiboldFont(12)];
    topLab.text = self.ismyLive?@"    每达36颗丛林之星自动清零，重新计算   ":@"    为心爱的主播开启福袋吧！   ";
    topLab.backgroundColor = kRGBColor(0x000000, 0.4);
    topLab.layer.cornerRadius = kScaleWidth(13);
    topLab.layer.masksToBounds = true;
    [containerView addSubview:topLab];
    topLab.whc_Height(kScaleWidth(26)).whc_CenterX(0).whc_WidthAuto().whc_TopSpace(kScaleWidth(100));
    
    
    
    
    if (!self.ismyLive) {
        UIImageView *countimg = [UIImageView qyFunc_markImageByName:@"jungle_count"];
        [containerView addSubview:countimg];
        countimg.whc_Size(kScaleWidth(200), kScaleWidth(40)).whc_CenterX(0).whc_TopSpace(kScaleWidth(348));
        
        UIImageView *righimg = [UIImageView qyFunc_markImageByName:@"jungle_countrg"];
        [countimg addSubview:righimg];
        righimg.whc_SizeWH(kScaleWidth(28)).whc_TopSpace(kScaleWidth(4)).whc_RightSpace(kScaleWidth(40));
        
        
        UILabel *cencountLab = [UILabel newLabByColor:kColor(0xFFF3E4) font:kImpactFont(18)];
        cencountLab.shadowColor = kRGBColor(0x5B2309, 0.45);
        cencountLab.shadowOffset = CGSizeMake(0, 1);

        cencountLab.text = @"1";
        [countimg addSubview:cencountLab];
        cencountLab.whc_CenterX(0).whc_CenterYToView(0, righimg);
        self.countLab = cencountLab;
        
        UIButton *ciuntBnt = [UIButton new];
        [containerView addSubview:ciuntBnt];
        ciuntBnt.whc_SizeEqualView(countimg).whc_CenterToView(CGPointZero, countimg);
        [ciuntBnt addTarget:self action:@selector(touchCount) forControlEvents:UIControlEventTouchUpInside];
        
        
        UIButton *sendBnt = [UIButton new];
        [sendBnt setBackgroundImage:kIMAGEMake(@"jungle_sendbg") forState:UIControlStateNormal];
        [containerView addSubview:sendBnt];
        sendBnt.whc_Size(kScaleWidth(200), kScaleWidth(50)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(20), countimg);
        [sendBnt addTarget:self action:@selector(touchBuy) forControlEvents:UIControlEventTouchUpInside];
        UILabel *coinLab = [UILabel newLabByColor:kWhiteColor font:kImpactFont(14)];
        coinLab.shadowColor = kColor(0xDC5F19);
        coinLab.shadowOffset = CGSizeMake(1, 1);

        self.coinLab = coinLab;
        [sendBnt addSubview:coinLab];
        coinLab.whc_CenterX(kScaleWidth(8)).whc_BottomSpace(kScaleWidth(6));
        
        UIImageView *coinimg = [[UIImageView alloc]initWithImage:kLitCoinImage];
        [sendBnt addSubview:coinimg];
        coinimg.whc_SizeWH(kScaleWidth(12)).whc_CenterYToView(0, coinLab).whc_RightSpaceToView(5, coinLab);
        coinLab.text = @"0";
        
        
        

    }else{
        
        UIButton *but1 = [UIButton newBtnByPram:kColor(0xA54A00) font:kGlobelSemiboldFont(14) title:@"当前拥有00颗"];
        [but1 setBackgroundImage:kIMAGEMake(@"jungle_ctctbg") forState:UIControlStateNormal];
        self.countLab = but1;
        
        UILabel *coinlab = [UILabel new];
        coinlab.font = kGlobelRegularFont(14);
        coinlab.text = @"已累计获得00颗丛林之星";
        self.coinLab = coinlab;
        
        
        [containerView addSubview:but1];
        [containerView addSubview:coinlab];

        but1.whc_Size(kScaleWidth(136), kScaleWidth(36)).whc_CenterX(0).whc_TopSpace(kScaleWidth(360));
        coinlab.whc_CenterX(0).whc_TopSpaceToView(kMargin15, but1);
    }
    
    
    
    
    
    [KKPSVG playByName2:self.ismyLive?@"junglebag_lod2":@"junglebag_lod" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        plae.videoItem = videoItem;
        [plae startAnimation];
    }];

    
    
    
    
    UIImageView *coinimg2 = [[UIImageView alloc]initWithImage:kLitCoinImage];
    [containerView addSubview:coinimg2];
    coinimg2.whc_SizeWH(kScaleWidth(12)).whc_LeftSpace(kMargin16).whc_BottomSpace(kScaleWidth(20));
    

    UILabel *coinLab2 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(14)];
    [containerView addSubview:coinLab2];
    
    coinLab2.text = [[QYCLA_UserDefaults qyFunc_getUserModel].user_coin qyFunc_returnMaxLengthStr:6];
    coinLab2.whc_CenterYToView(0, coinimg2).whc_LeftSpaceToView(3, coinimg2);
    
    UIButton *rechbut1 = [UIButton newBtnByPram:kColor(0xFFD63E) font:kGlobelRegularFont(12) title:@"充值"];
    [containerView addSubview:rechbut1];
    rechbut1.whc_CenterYToView(0, coinLab2).whc_LeftSpaceToView(1, coinLab2);
    [rechbut1 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
            coinLab2.text = [[QYCLA_UserDefaults qyFunc_getUserModel].user_coin qyFunc_returnMaxLengthStr:6];
        }];
    }];
    
    
    
    UILabel *bottmLab = [UILabel newLabByColor:[kColor(0xE3FFD2) colorWithAlphaComponent:0.5] font:kGlobelRegularFont(10)];
    bottmLab.text = @"理性游戏，娱乐为主，适度消费";
    [containerView addSubview:bottmLab];
    bottmLab.whc_CenterX(0).whc_BottomSpace(kScaleWidth(18));
    
    
    SVGAPlayer *plae333 = [SVGAPlayer new];
    plae333.userInteractionEnabled = false;
    [containerView addSubview:plae333];
    [plae333 whc_AutoSize:0 top:0 right:0 bottom:0];
    [KKPSVG playByName2:@"junglebag_yhc" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        plae333.videoItem = videoItem;
        [plae333 startAnimation];
    }];


    
    
    

    SVGAPlayer *pla2e = [SVGAPlayer new];
    pla2e.loops = 1;
    pla2e.delegate = self;
    pla2e.clearsAfterStop = false;
    pla2e.userInteractionEnabled = false;
    [self addSubview:pla2e];
    self.centPlayer = pla2e;
    pla2e.whc_BottomSpace(0).whc_SizeEqualView(plae).whc_CenterX(0);

}









- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
    
//    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didEnterBackgroud) name:UIApplicationDidEnterBackgroundNotification object:nil];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if (self.isPlaying) {
        return NO;
    }
    
    
    UITextField *tex = [self.countView viewWithTag:788];
    if ([touch.view isDescendantOfView:tex]) {
        return false;
    }
    if (tex.isFirstResponder) {
        [self endEditing:true];
        return NO;
    }
    
    
    if (self.countView.height != 0) {
        [self hideCountView];
        return NO;
    }

    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    
    return YES;
}

- (void)hideCountView {
    CGFloat y = self.countView.whc_maxY;
    [UIView animateWithDuration:0.3 animations:^{
        self.countView.alpha = 0;
    }completion:^(BOOL finished) {
        self.countView.alpha = 1;
        self.countView.height = 0;
        self.countView.mj_y = y;
    }];

}



- (void)qyFunc_hideView {
    
    
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)qyFunc_showView {
    
    
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
    
}


@end
