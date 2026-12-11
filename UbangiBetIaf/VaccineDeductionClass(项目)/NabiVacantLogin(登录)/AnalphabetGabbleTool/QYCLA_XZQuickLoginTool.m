
#import "QYCLA_XZQuickLoginTool.h"
#import <NTESQuickPass/NTESQuickPass.h>
#import "QYCLA_SPButton.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_LoginSelectVC.h"


@interface QYCLA_XZQuickLoginTool ()<NTESQuickLoginManagerDelegate>

@property (nonatomic, assign) BOOL qyParm_shouldQL;

@property (copy, nonatomic) NSString *token;

@property (copy, nonatomic) NSString *accessToken;

@property (nonatomic, strong) NTESQuickLoginModel *qyParm_customModel;

@property (nonatomic , copy ) void (^qyParm_failBlock)(void);


@property (strong, nonatomic) NSArray *qyParm_fastLogins;

@end

@implementation QYCLA_XZQuickLoginTool

+ (instancetype)sharedInstance
{
    static QYCLA_XZQuickLoginTool *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[QYCLA_XZQuickLoginTool alloc] init];
    });
    return instance;
}

- (void)qyFunc_registerQuickLogin:(void (^)(BOOL))response {
    self.qyParm_shouldQL = [[NTESQuickLoginManager sharedInstance] shouldQuickLogin];
    [NTESQuickLoginManager sharedInstance].delegate = self;
    if (self.qyParm_shouldQL) {
        if (response) {
            response(true);
        }
        [[NTESQuickLoginManager sharedInstance] registerWithBusinessID:BUSINESS_ID];
    }
}



- (void)authorizeCTCMCULoginWithText:(NSString *)title loginBlock:(void (^)(void))block{
    MJWeakSelf
    [[NTESQuickLoginManager sharedInstance] CUCMCTAuthorizeLoginCompletion:^(NSDictionary * _Nonnull qyParm_resultDic) {
        NSNumber *boolNum = [qyParm_resultDic objectForKey:kHMD("success")];

        BOOL success = [boolNum boolValue];
        if (success) {
            [QYCLA_BuriedPointTool insertData:kHMD("one_login_success")];

            weakSelf.accessToken = [qyParm_resultDic objectForKey:kHMD("accessToken")];

            block();
            [weakSelf qyFunc_closeQuickView];
        } else {
            [QYCLA_BuriedPointTool insertData:kHMD("one_login_failed")];


            
            NSString *resultCode = [qyParm_resultDic objectForKey:kHMD("resultCode")];

            [Toast showTipsViewWithString:kstrForMat(@"一键登录失败错误码", resultCode)];
            if ([resultCode isEqualToString:kHMD("200020")]) {

                kLog(@"取消登录");
            }
            if ([resultCode isEqualToString:kHMD("200020")]) {

                kLog(@"取消登录");
            }
            if ([resultCode isEqualToString:kHMD("200060")]) {

                kLog(@"切换登录方式");
                
            }
            
        }
    }];
    
    
}



- (void)getPhoneNumberWithText:(NSString *)title successBlock:(void (^)(void))block qyParm_failBlock:(void (^)(void))qyParm_failBlock {
    if (!self.qyParm_shouldQL) {
        kLog(@"不允许一键登录");
        if (qyParm_failBlock) {
            qyParm_failBlock();
        }
        return;
    }
    
    self.qyParm_failBlock = qyParm_failBlock;
    [[NTESQuickLoginManager sharedInstance] getPhoneNumberCompletion:^(NSDictionary * _Nonnull qyParm_resultDic) {
        NSNumber *boolNum = [qyParm_resultDic objectForKey:kHMD("success")];
        BOOL success = [boolNum boolValue];
        if (success) {
            self.token = [qyParm_resultDic objectForKey:kHMD("token")];

            if (block) {
                block();
            }
        }else{
            if (qyParm_failBlock) {
                qyParm_failBlock();
            }
        }
    }];

}
- (void)showQuickLoginViewByVC:(UIViewController *)vc loginBlock:(void (^)(NSString * _Nonnull, NSString * _Nonnull))block qyParm_failBlock:(void (^)(void))qyParm_failBlock isLogin:(BOOL)isLogin{
    MJWeakSelf;
    
    [QYCLA_BuriedPointTool insertData:kHMD("local_umber")];

    
    [self getPhoneNumberWithText:@"" successBlock:^{



        [QYCLA_BuriedPointTool insertData:kHMD("one_login_success_sdk")];


        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf setCustomUI:vc isLogin:isLogin];
            [weakSelf authorizeCTCMCULoginWithText:@"" loginBlock:^{




                block(weakSelf.token,weakSelf.accessToken);
            }];
        });
    } qyParm_failBlock:^{
        [QYCLA_BuriedPointTool insertData:kHMD("one_login_failed_sdk")];

        qyParm_failBlock();
    }];
    
    
}
- (void)showQuickLoginViewByVC2:(UIViewController *)vc loginBlock:(void (^)(NSString * _Nonnull, NSString * _Nonnull))block qyParm_failBlock:(void (^)(void))qyParm_failBlock isLogin:(BOOL)isLogin{
    MJWeakSelf;
    [QYCLA_BuriedPointTool insertData:kHMD("local_umber")];

    [self getPhoneNumberWithText:@"" successBlock:^{



        [QYCLA_BuriedPointTool insertData:kHMD("one_login_success_sdk")];


        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf setCustomUI2:vc isLogin:isLogin];
            [weakSelf authorizeCTCMCULoginWithText:@"" loginBlock:^{




                block(weakSelf.token,weakSelf.accessToken);
            }];
        });
    } qyParm_failBlock:^{
        [QYCLA_BuriedPointTool insertData:kHMD("one_login_failed_sdk")];

        qyParm_failBlock();
    }];
    
    
}




- (void)setCustomUI :(UIViewController *)vc isLogin:(BOOL)isLogin{
    NTESQuickLoginModel *model = [[NTESQuickLoginModel alloc] init];
    model.presentDirectionType = NTESPresentDirectionPresent;
    model.navBarHidden = true;
    model.backgroundColor = [UIColor whiteColor];
    model.faceOrientation = NTESInterfaceOrientationPortrait;
    model.authWindowPop = NTESAuthWindowPopFullScreen;
    model.popBackgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5];
    
    model.isOpenSwipeGesture = true;
    model.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    
    if (@available(iOS 13.0, *)) {
        model.statusBarStyle = UIStatusBarStyleDarkContent;
    } else {
        model.statusBarStyle = UIStatusBarStyleDefault;
    }
    model.logoImg = [UIImage imageNamed:@"login_bgn1"];
    

    model.logoWidth = kScaleWidth(375);
    model.logoHeight = kScaleWidth(300);
    model.logoHidden = NO;
    model.logoOffsetTopY = -1;
    model.logoOffsetX = 0;
    
    model.numberColor = kTitleColor222;
    model.numberFont = kGlobelMediumFont(24);
    model.numberOffsetX = 0;
    model.numberHeight = 27;
    model.numberOffsetTopY = kScaleWidth(230);
    
    model.brandColor = kTitleColor999;
    model.brandFont = kGlobelRegularFont(10);
    model.brandWidth = 200;
    model.brandBackgroundColor = [UIColor clearColor];
    model.brandHeight = 25;
    model.brandOffsetX = 0;
    model.brandOffsetTopY = kScaleWidth(300);
    model.brandHidden = true;
    
    model.logBtnTextFont = kGlobelRegularFont(16);
    model.logBtnTextColor = [UIColor whiteColor];
    model.logBtnText = @"本机号码一键登录";
    model.logBtnRadius = kScaleWidth(20);
    model.logBtnHeight = kScaleWidth(40);
    model.logBtnUsableBGColor = kThemeColor;
    model.logBtnOffsetTopY = kScaleWidth(370);
    CGFloat leftmarign = (kWidth - kScaleWidth(240))/2;
    model.logBtnOriginLeft = leftmarign;
    model.logBtnOriginRight = leftmarign;
    model.appPrivacyOriginBottomMargin = 20;
    model.appPrivacyOriginLeftMargin = 49;
    model.appPrivacyOriginRightMargin = 30;


    
    
    model.checkboxWH = 11;
    model.privacyFont = kGlobelRegularFont(10);
    model.appPrivacyText = [NSString stringWithFormat:@"登录本界面并同意授权《默认》,《%@用户协议》和《%@隐私政策》进行本机号码登录",kPRODUCTNAME,kPRODUCTNAME];
    model.appFPrivacyText = [NSString stringWithFormat: @"《%@用户协议》",kPRODUCTNAME];
    model.appSPrivacyText = [NSString stringWithFormat: @"《%@隐私政策》",kPRODUCTNAME];
    model.privacyColor = kTitleColor666;
    model.protocolColor = kThemeColor;
    model.appFPrivacyURL = [qyParm_MCORegistPtotocol qyFunc_returnWebUrl];
    model.appSPrivacyURL = [qyParm_MCOPrivacyPtotocol qyFunc_returnWebUrl];
    
    model.checkedImg = [UIImage imageNamed:kHMD("set_room_select_yes")];

    model.uncheckedImg = [UIImage imageNamed:kHMD("set_room_select_no")];
    model.checkboxWH = 15;
    
    model.appPrivacyOriginBottomMargin = kScaleWidth(45 + (kIsiPhoneX?10:0));
    model.privacyState = [[NSUserDefaults standardUserDefaults] boolForKey:kHMD("qyFunc_pricst")];

    
    model.closePopImg = [QYCLA_Image qyFunc_imageNamed:kHMD("quick_icon_close")];

    model.closePopImgOriginY = kScaleWidth(6);
    model.closePopImgOriginX = kScaleWidth(6);
    
    model.navReturnImg = [UIImage backNavBlack];

    [model setPrograssHUDBlock:^(UIView * _Nullable prograssHUDBlock) {
        [Toast showTipsViewWithString:@"请勾选同意隐私协议"];
    }];
    
    
    __block UIView *popVIew = [UIView new];
    MJWeakSelf;
    model.customViewBlock = ^(UIView * _Nullable customView) {
        UIButton *otherBtn = [[UIButton alloc] init];
        [otherBtn setTitle:@"登录其它手机号" forState:(UIControlStateNormal)];
        [otherBtn setTitleColor:kThemeColor forState:(UIControlStateNormal)];
        otherBtn.titleLabel.font = kGlobelRegularFont(16);
        [otherBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            [weakSelf qyFunc_closeQuickView];
        }];
        kCornerViewBorderRadius(otherBtn, kScaleWidth(20), 1, kThemeColor);
        [customView addSubview:otherBtn];
        [otherBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(customView);
            make.top.equalTo(customView).mas_offset(kScaleWidth(430));
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
        }];
        
        UIView *qyParm_contenView = [self creatOtherView];
        [customView addSubview:qyParm_contenView];
        [qyParm_contenView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(otherBtn.mas_bottom).offset(kIsiPhoneX ? kScaleWidth(150) : kScaleWidth(30));
            make.centerX.equalTo(customView);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(300), kScaleWidth(88)));
        }];
        
        
        UIButton *qyParm_cancleButton = [UIButton newBtnByPram:kTitleColor666 font:kGlobelRegularFont(14) title:@"  问题反馈"];
        [qyParm_cancleButton setImage:[kIMAGEMake(kHMD("login_help")) kkkimageWithTintColor:kTitleColor666] forState:UIControlStateNormal];

        [qyParm_cancleButton addTarget:self action:@selector(qyParm_cancle) forControlEvents:UIControlEventTouchUpInside];
        [customView addSubview:qyParm_cancleButton];
        qyParm_cancleButton.whc_Height(kNoStatusNavigationBarHeight).whc_RightSpace(20).whc_TopSpace(kStatusBarHeight);

        
        if ([[NSUserDefaults standardUserDefaults] boolForKey:kHMD("qyFunc_pricst")]) {

            return;;
        }
        UIView *viewsho = [UIView new];
        viewsho.alpha = 0;
        viewsho.backgroundColor = kRGBColor(0x000000, 0.6);
        viewsho.layer.cornerRadius = 12;
        [customView addSubview:viewsho];
        viewsho.whc_Size(kScaleWidth(200), 40).whc_LeftSpace(10).whc_BottomSpace(kSafeAreaBottomHeight + 75);
        UILabel *lab23 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(14)];
        lab23.text = @"请先勾选同意后再进行登录";
        [viewsho addSubview:lab23];
        lab23.whc_Center(0, 0);
        UIImageView *img123 = [UIImageView qyFunc_markImageByName:kHMD("icon_jiao")];

        [viewsho addSubview:img123];
        img123.whc_LeftSpace(8+6).whc_BottomSpace(-img123.height);
        
        [UIView animateWithDuration:0.3 delay:1 options:UIViewAnimationOptionCurveEaseOut animations:^{
            viewsho.alpha = 1;
        }completion:^(BOOL finished) {
//            [UIView animateWithDuration:0.3 delay:3 options:UIViewAnimationOptionCurveEaseOut animations:^{
//                viewsho.alpha = 0;
//            } completion:^(BOOL finished) {
//                [viewsho removeFromSuperview];
//            }];
        }];
        popVIew = viewsho;
    };
    
    [model setCheckActionBlock:^(BOOL isChecked) {
        popVIew.alpha = 0;
    }];
    
    self.qyParm_customModel = model;
    self.qyParm_customModel.currentVC = vc;
    self.qyParm_customModel.rootViewController = vc;
    [[NTESQuickLoginManager sharedInstance] setupModel:self.qyParm_customModel];
}

- (void)qyParm_cancle {
    [[NTESQuickLoginManager sharedInstance] closeAuthController:^{
        [QYCLA_MGJRouter openURL:kHMD("xz_/OtOtOtherLogin")];
    }];
}

- (void)setCustomUI2 :(UIViewController *)vc isLogin:(BOOL)isLogin{
    NTESQuickLoginModel *model = [[NTESQuickLoginModel alloc] init];
    model.presentDirectionType = NTESPresentDirectionPresent;
    model.backgroundColor = [UIColor whiteColor];
    model.faceOrientation = UIInterfaceOrientationPortrait;
    model.authWindowPop = NTESAuthWindowPopBottom;
    model.authWindowWidth = kWidth;
    model.authWindowHeight = kScaleWidth(340);
    model.popBackgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5];

    model.isOpenSwipeGesture = true;
    model.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;

    if (@available(iOS 13.0, *)) {
        model.statusBarStyle = UIStatusBarStyleDarkContent;
    } else {
        model.statusBarStyle = UIStatusBarStyleDefault;
    }

    model.logoHidden = true;
    model.numberColor = kTitleColor222;
    model.numberFont = kGlobelMediumFont(23);
    model.numberOffsetX = 0;
    model.numberHeight = 28;
    model.numberOffsetTopY = kScaleWidth(74);
    
    model.brandColor = kTitleColor999;
    model.brandFont = kGlobelRegularFont(11);
    model.brandWidth = 202;
    model.brandBackgroundColor = [UIColor clearColor];
    model.brandHeight = 26;
    model.brandOffsetX = 0;
    model.brandOffsetTopY = kScaleWidth(290);

    model.logBtnTextFont = kGlobelMediumFont(14);
    model.logBtnTextColor = kWhiteColor;
    model.logBtnText = isLogin?@"本机号码一键登录":@"本机号码一键绑定";
    model.logBtnRadius = 20;
    model.logBtnHeight = 40;
    model.logBtnUsableBGColor = kThemeColor;

    model.logBtnOffsetTopY = kScaleWidth(120);
    model.logBtnOriginLeft = 70;
    model.logBtnOriginRight = 70;
    
    model.appPrivacyOriginLeftMargin = 49;
    model.appPrivacyOriginRightMargin = 30;




    model.checkboxWH = 11;
    model.privacyFont = kGlobelRegularFont(10);
    model.appPrivacyText =[NSString stringWithFormat:@"登录本界面并同意授权《默认》,《%@用户协议》和《%@隐私政策》%@",kPRODUCTNAME,kPRODUCTNAME,isLogin?@"进行本机号码登录":@"进行本机号码绑定"];
    model.appFPrivacyText = [NSString stringWithFormat: @"《%@用户协议》",kPRODUCTNAME];
    model.appSPrivacyText = [NSString stringWithFormat: @"《%@隐私政策》",kPRODUCTNAME];
    model.privacyColor = kTitleColor666;
    model.protocolColor = kThemeColor;
    model.appFPrivacyURL = [qyParm_MCORegistPtotocol qyFunc_returnWebUrl];
    model.appSPrivacyURL = [qyParm_MCOPrivacyPtotocol qyFunc_returnWebUrl];

    model.checkedImg = [UIImage imageNamed:kHMD("set_room_select_yes")];

    model.uncheckedImg = [UIImage imageNamed:kHMD("set_room_select_no")];

    model.appPrivacyOriginTopMargin = kScaleWidth(245);
    model.privacyState = YES;
    model.closePopImg = [QYCLA_Image qyFunc_imageNamed:kHMD("quick_icon_close")];

    model.closePopImgOriginY = kScaleWidth(6);
    model.closePopImgOriginX = kScaleWidth(6);

    model.navReturnImg = [UIImage backNavBlack];

    
    model.customViewBlock = ^(UIView * _Nullable customView) {
        UILabel *qyParm_titleLab = [[UILabel alloc] init];
        qyParm_titleLab.text = isLogin?@"一键登录":@"绑定手机号";
        qyParm_titleLab.textColor = kTitleColor222;
        qyParm_titleLab.font = kGlobelRegularFont(16);
        [customView addSubview:qyParm_titleLab];
        [qyParm_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(customView);
            make.top.equalTo(customView).mas_offset(kScaleWidth(16));
            make.height.mas_equalTo(16);
        }];

        if (!isLogin) {
            UIButton *but1 = [UIButton newBtnByPram:kThemeColor font:kGlobelMediumFont(14) title:@"绑定其它手机号"];
            but1.layer.borderColor = kThemeColor.CGColor;
            but1.layer.borderWidth = 1;
            but1.layer.cornerRadius = 20;
            [but1 addTarget:self action:@selector(otherClick) forControlEvents:UIControlEventTouchUpInside];
            
            [customView addSubview:but1];
            but1.whc_TopSpace(kScaleWidth(170)).whc_Height(40).whc_LeftSpace(70).whc_RightSpace(70);
        }
    };
    
    self.qyParm_customModel = model;
    self.qyParm_customModel.currentVC = vc;
    self.qyParm_customModel.rootViewController = vc;
    
    [[NTESQuickLoginManager sharedInstance] setupModel:self.qyParm_customModel];
}

- (void)otherClick {
    if (self.qyParm_failBlock) {
        self.qyParm_failBlock();
        [[NTESQuickLoginManager sharedInstance] closeAuthController:^{
            
        }];
    }
}
- (void)qyFunc_closeQuickView{
        [[NTESQuickLoginManager sharedInstance] closeAuthController:^{
            
        }];
}

- (UIView *)creatOtherView {
    
    UIView *qyParm_contenView = [[UIView alloc] init];
    
    UIImageView *qyParm_imgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("login_tip")]];

    [qyParm_contenView addSubview:qyParm_imgView];
    [qyParm_imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(qyParm_contenView);
        make.top.equalTo(qyParm_contenView);
    }];
    
    MJWeakSelf;
    NSMutableArray *qyParm_buttons = @[].mutableCopy;
    self.qyParm_fastLogins = [QYCLA_XZQuickLoginTool GetAvailableLogin];
    [self.qyParm_fastLogins enumerateObjectsUsingBlock:^(kLoginModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        UIButton *loginBtn = [UIButton new];
//        QYCLA_SPButton *loginBtn = [[QYCLA_SPButton alloc] init];
//        loginBtn.imagePosition = SPButtonImagePositionTop;
//        loginBtn.imageTitleSpace = 4;
        loginBtn.tag = obj.qyParm_platform;
        [loginBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *  sender) {
            [[NTESQuickLoginManager sharedInstance] closeAuthController:^{
                [QYCLA_MGJRouter openURL:kHMD("xz_/OtherLogin") withUserInfo:@{@"type":@(sender.tag)} completion:nil];
            }];
        }];
        [loginBtn setImage:[UIImage imageNamed:obj.imageName] forState:(UIControlStateNormal)];
        [qyParm_contenView addSubview:loginBtn];
        [qyParm_buttons addObject:loginBtn];
    }];
    
    if (qyParm_buttons.count > 1) {
        [qyParm_buttons mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:30 leadSpacing:20 tailSpacing:20];
        
        [qyParm_buttons mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(qyParm_imgView.mas_bottom).offset(kScaleWidth(15));
            make.height.mas_equalTo(kScaleWidth(55));
        }];
    } else {
        [qyParm_buttons mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(qyParm_imgView.mas_bottom).offset(kScaleWidth(18));
            make.centerX.equalTo(qyParm_contenView);
        }];
    }
    return qyParm_contenView;
}


- (void)authViewDealloc {
    
}

- (void)authViewDidAppear {
    
}

- (void)authViewDidDisappear {
    
}

- (void)authViewDidLoad {
    
}

- (void)authViewWillAppear {
    
}

- (void)authViewWillDisappear {
    
}

+ (NSArray *)GetAvailableLogin {
    
    NSMutableArray *arr = @[].mutableCopy;
    
//        kLoginModel *wechatModel = [kLoginModel qyFunc_loginModelWithImageName:@"icon_weixing" title:@"微信" qyParm_platform:SSDKPlatformTypeWechat];
//
//        [arr addObject:wechatModel];
        
    return arr;
}


- (void)pushLoginSelect:(NSArray *)array{
    QYCLA_LoginSelectVC *vc = [QYCLA_LoginSelectVC new];
    vc.dataArray = array;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
}


@end

@implementation kLoginModel

+ (instancetype)qyFunc_loginModelWithImageName:(NSString *)imageName title:(nonnull NSString *)title qyParm_platform:(SSDKPlatformType)qyParm_platform {
    
    kLoginModel *model = [[kLoginModel alloc] init];
    model.imageName = imageName;
    model.qyParm_platform = qyParm_platform;
    model.title = title;
    
    return model;
}


@end
