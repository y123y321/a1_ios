
#import "AppDelegate+IMSDK.h"
#import "QYCLA_YZEUIKit.h"
#import "LEEAlert.h"
#import "WHC_AutoLayout.h"
#import "AppDelegate.h"

#import "QYCLA_WebBaseView.h"
#import <ZegoExpressEngine/ZegoExpressEngine.h>


@implementation AppDelegate (IMSDK)


- (void)qyFunc_initZego {
    ZegoEngineConfig *confg = [ZegoEngineConfig new];
    confg.advancedConfig = @{kHMD("prep_high_pass_filter"):kHMD("false")};

    [ZegoExpressEngine setEngineConfig:confg];
//    if ([YZEJPushEnvironment isEqualToString:@"dev"]) {
//        [ZegoExpressEngine setRoomMode:ZegoRoomModeSingleRoom];
//    }else{
        [ZegoExpressEngine setRoomMode:ZegoRoomModeMultiRoom];
//    }
    
    ZegoEngineProfile *pro = [ZegoEngineProfile new];
    pro.scenario = ZegoScenarioGeneral;
   
    pro.appID = [NSNumber numberWithString:sdkAppid].intValue;
//    1818333400;//zego_app_id;
    pro.appSign = AgoraKey;
//    @"8e5a6bb15d977a3d6be366c629c59682a88cf0ee8e38cd4648f2e8ad94ec3af7";//zego_app_sign;
    [ZegoExpressEngine createEngineWithProfile:pro eventHandler:nil];

}

- (void)qyFunc_initImSdk {
    
    [self qyFunc_initZego];
    
    [[QYCLA_YZEUIKit sharedInstance] initKit:sdkAppid accountType:@"" withConfig:[QYCLA_YZEUIKitConfig qyParm_defaultConfig]];
    
    
    BOOL first = [[NSUserDefaults standardUserDefaults] boolForKey:kHMD("first_yinsizhengce")];


    if (first) {
        [self initSm];
        return;
    }
    [self showAgree];
}
- (void)showAgree {

    UIView *viewBg = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth - kScaleWidth(32 + 32), kScaleWidth(490))];
    viewBg.backgroundColor = [UIColor clearColor];
    
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 40, kWidth - kScaleWidth(32 + 32), kScaleWidth(450))];
    view.backgroundColor = [UIColor whiteColor];
    [viewBg addSubview:view];
    
    UIImageView *iconImg = [[UIImageView alloc] init];
    iconImg.image = [UIImage imageNamed:@"launch_one_icon"];
    [viewBg addSubview:iconImg];
    iconImg.whc_CenterX(0).whc_TopSpace(0).whc_Size(kScaleWidth(116), kScaleWidth(130));

    
    
    QYCLA_GradientButton *but = [[QYCLA_GradientButton alloc] init];
    [but setTitle:@"同意" forState:UIControlStateNormal];
    [but setTitleColor:kWhiteColor forState:UIControlStateNormal];
    but.titleLabel.font = kGlobelMediumFont(15);
    but.qyParm_gradientType = YZEGradientTypeLeftToRight;
    but.qyParm_gradientColorArrays = @[kThemeColor2,kThemeColor3];
    [view addSubview:but];
    kCornerViewBorderRadius(but, 19, 0, [UIColor clearColor]);


    UIButton *but2 = [UIButton newBtnByPram:kColor(0x3C3C3C) font:kGlobelMediumFont(15) title:@"拒绝并退出"];
    kCornerViewBorderRadius(but2, 19, 0, kTitleColor999);
    but2.backgroundColor = kColor(0xF3F3F3);
    [view addSubview:but2];
    but2.whc_BottomSpace(12).whc_CenterX(0).whc_Width(kScaleWidth(240)).whc_Height(38);
    but.whc_BottomSpaceToView(-10, but2) .whc_Width(kScaleWidth(240)).whc_CenterX(0).whc_Height(38);

    [but2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:^{
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:kstrForMat(kPRODUCTNAME, @"仅会将您的信息用于提供服务和改善体验，我们将全力保障你的信息安全，请同意后使用。\n若您不同意本隐私政策，很遗憾我们将无法为您提供服务。") leftTitle:@"返回" leftAction:^{
                [self showAgree];
            }  rightRititle:@"退出APP" rightAction:^{
                exit(1);
            }];
        }];
    }];

    
    QYCLA_WebBaseView *webview = [[QYCLA_WebBaseView alloc] init];
    
    UIButton *qyParm_canleBtn = [[UIButton alloc] init];
    __weak typeof(qyParm_canleBtn) weakBtn = qyParm_canleBtn;
    [qyParm_canleBtn setImage:[UIImage backNavBlack] forState:(UIControlStateNormal)];
    [qyParm_canleBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        weakBtn.hidden = webview.hidden = true;
        iconImg.hidden = false;

    }];
    qyParm_canleBtn.hidden = webview.hidden = true;

    UILabel *titlab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(18) ];
    titlab1.text = @"温馨提示";
    [view addSubview:titlab1];
    titlab1.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(16), iconImg);
    
    
    NSMutableAttributedString *rule = [QYCLA_YZEGlobalTool qyFunc_markString:@"《用户协议》" color:kThemeColor font:kGlobelRegularFont(14)];
    NSMutableAttributedString *rule2 = [QYCLA_YZEGlobalTool qyFunc_markString:@"《隐私政策》" color:kThemeColor font:kGlobelRegularFont(14)];
    [rule yy_setTextHighlightRange:[rule.string rangeOfString:rule.string] color:kThemeColor backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        [webview setUrl:[qyParm_MCORegistPtotocol qyFunc_returnWebUrl]];
        qyParm_canleBtn.hidden = webview.hidden = false;
        iconImg.hidden = true;

    }];
    [rule2 yy_setTextHighlightRange:[rule.string rangeOfString:rule.string] color:kThemeColor backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        [webview setUrl:[qyParm_MCOPrivacyPtotocol qyFunc_returnWebUrl]];
        qyParm_canleBtn.hidden = webview.hidden = false;
        iconImg.hidden = true;

    }];

    
    NSMutableAttributedString *registAttri = [[NSMutableAttributedString alloc] init];
    [registAttri appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"欢迎使用%@App，%@非常重视保护用户(以下简称”您”)的个人信息和隐私，我们根据监管要求更新了希望通过一下帮助您直观、简介地了解我们在必要范围内收集和使用您的个人信息类型和业务场景，以及我们处理您个人信息的基本规则。为保障您正常使用我们的服务，维护平台基础功能的正常运行，优化产品性能，提升您的产品体验并保障您的账号安全。",kPRODUCTNAME,kPRODUCTNAME] color:kTitleColor666 font:kGlobelRegularFont(12)]];
    
    [registAttri insertAttributedString:rule atIndex:55];
    [registAttri insertAttributedString:rule2 atIndex:61];
  
    registAttri.yy_lineSpacing = 3;
    registAttri.yy_paragraphSpacing = 8;
    
    YYTextContainer *container = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(375 )-40 - kScaleWidth(32 + 32), MAXFLOAT)];
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:container text:registAttri];
    
    YYLabel *lab = [[YYLabel alloc] init];
    lab.numberOfLines = 0;
    lab.textLayout = layout;
    [view addSubview:lab];
    lab.whc_TopSpaceToView(16, titlab1).whc_LeftSpace(20).whc_Size(layout.textBoundingSize.width,  layout.textBoundingSize.height);
    
    kCornerViewBorderRadius(view, 10, 0, [UIColor clearColor]);

    [view addSubview:webview];
    [view addSubview:qyParm_canleBtn];
    [webview whc_AutoSize:10 top:10 right:10 bottom:10];
    qyParm_canleBtn.whc_SizeWH(kScaleWidth(30)).whc_TopSpace(10).whc_LeftSpace(10);
    
    [LEEAlert alert].config
    .LeeHeaderColor([UIColor clearColor])
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = viewBg;
    })
    .LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0))
    .LeeMaxWidth(kWidth - kScaleWidth(32 + 32))
    .LeeClickBackgroundClose(false)
    .LeeActionSheetBottomMargin(0.0f)
    .LeeActionSheetBackgroundColor([UIColor whiteColor])
    .LeeShow();
    [but addTarget:self action:@selector(agree) forControlEvents:UIControlEventTouchUpInside];
}



- (void)agree {
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    [ud setBool:true forKey:kHMD("first_yinsizhengce")];
    [ud synchronize];
    
    [LEEAlert closeWithCompletionBlock:nil];
    [self initSm];
}
- (void)initSm {
    [self qyFunc_activateDevice];
}


@end
