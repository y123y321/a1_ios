
#import "QYCLA_NewWalletVC.h"
#import "WHC_AutoLayout.h"
#import "HWPanModal.h"
#import "QYCLA_YZEWalletExchangeController.h"
#import "QYCLA_NavigationController.h"

#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_MyEarningVC.h"
#import "QYCLA_MyCoinController.h"


@interface XZNewWalletBaseView : UIView

@property (nonatomic, weak) UIImageView *qyParm_containerImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *qyParm_czButton;

@end

@implementation XZNewWalletBaseView

- (instancetype)init:(BOOL)isTop {
    if (self == [super init]) {
        [self initUI:isTop];
    }
    return self;
}

- (void)initUI:(BOOL)isTop {
    
    UIImageView *bgimg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:isTop?kHMD("wallet_tiantong_bg_img"):kHMD("wallet_tianxing_bg_img")]];

    [self addSubview:bgimg];

    
    UIImageView *qyParm_containerImageView = [[UIImageView alloc] init];
    qyParm_containerImageView.image =isTop? [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")]:kIMAGEMake(kHMD("technician_coin_icon"));


    [self addSubview:qyParm_containerImageView];
    self.qyParm_containerImageView = qyParm_containerImageView;
    
    
    
    NSArray *strings = @[kstrForMat(@"我的", kCoinName),kstrForMat(@"我的", kCoinNameTechnician)];

    
    UILabel *tidmLab = [UILabel new];
    tidmLab.textColor = kWhiteColor;
    tidmLab.font = kGlobelMediumFont(16);
    [self addSubview:tidmLab];
    tidmLab.text = isTop?strings[0]:strings[1];
    
    
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kWhiteColor;
    titleLabel.font = kGlobelMediumFont(26);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    
    UIButton *button = [[UIButton alloc] init];
    [button setTitle:@"充值" forState:(UIControlStateNormal)];
    [button setTitleColor:isTop?kThemeColor:kPinkColor forState:(UIControlStateNormal)];
    [button setBackgroundColor:kWhiteColor];
    button.titleLabel.font = kGlobelMediumFont(14);
    [self addSubview:button];
    _qyParm_czButton = button;
    
    
    [bgimg whc_AutoSize:0 top:0 right:0 bottom:0];
    tidmLab.whc_TopSpace(kScaleWidth(25)).whc_LeftSpace(kScaleWidth(27));
    qyParm_containerImageView.whc_LeftSpaceEqualView(tidmLab).whc_TopSpaceToView(kScaleWidth(20), tidmLab).whc_Size(kScaleWidth(38),kScaleWidth(38));
    

    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_containerImageView.mas_right).offset(kScaleWidth(8));
        make.right.equalTo(self).offset(kMargin16);
        make.centerY.equalTo(qyParm_containerImageView);
    }];

    
    [button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(27));
        make.top.offset(kScaleWidth(25));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(62), kScaleWidth(32)));
    }];
    
    


    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [button qyFunc_cornerAllCornersWithCornerRadius:kMargin16];
    });
    
}

@end

@interface QYCLA_NewWalletVC ()

@property (nonatomic, weak) XZNewWalletBaseView *qyParm_coinView;
@property (nonatomic, weak) XZNewWalletBaseView *qyParm_sweetheartView;

@property(nonatomic, strong) UILabel *qyParm_userDotLab;
@property(nonatomic, strong) UILabel *userDotLab2;

@property(nonatomic, strong) UILabel *qyParm_frozenDotLab;
@end

@implementation QYCLA_NewWalletVC

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("mine_wallet");

}


- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = kWhiteColor;
    
    
    self.gk_navTitle = @"我的钱包";
    
    [self eiliao_setUpNavigationBar];
    
    
    XZNewWalletBaseView *view1 = [[XZNewWalletBaseView alloc]init:true];
    XZNewWalletBaseView *view2 = [[XZNewWalletBaseView alloc]init:false];
    
    [self.view addSubview:view1];
    self.qyParm_coinView = view1;
    self.qyParm_sweetheartView = view2;

    if ([QYCLA_UserDefaults qyFunc_getUserModel].device_first_recharge_url.isNotBlank) {
//        UIImageView *imggg = [UIImageView qyFunc_markImageByName:@"recharge_urlp"];
//        [self.view addSubview:imggg];
//        imggg.userInteractionEnabled = true;
//        [imggg addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
//            [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[QYCLA_UserDefaults qyFunc_getUserModel].device_first_recharge_url];
//        }]];
//        imggg.whc_Size(kScaleWidth(94), kScaleWidth(34)).whc_RightSpaceEqualViewOffset(view1, kScaleWidth(10)).whc_TopSpaceEqualViewOffset(view1, -kScaleWidth(10));
    }

    
    
    view1.whc_Size(kScaleWidth(365), kScaleWidth(142)).whc_TopSpace(kScaleWidth(10)).whc_CenterX(0);
    
//    if (!kISTechnician) {
//        [self.view addSubview:view2];
//        view2.whc_SizeEqualView(view1).whc_TopSpaceToView(-kScaleWidth(6), view1).whc_CenterX(0);
//    }
    
    
    [self initChangeView];
    
    
//    UIButton *but = [UIButton new];
//    [but setBackgroundColor:kThemeColor];
//    [but setTitle:@"我要兑换" forState:UIControlStateNormal];
//    [but setTitleColor:kWhiteColor forState:UIControlStateNormal];
//    [but.titleLabel setFont:kGlobelMediumFont(14)];
//    [self.view addSubview:but];
//    but.whc_BottomSpace(MAX(kSafeAreaBottomHeight,20)).whc_CenterX(0).whc_Size(kScaleWidth(240),kScaleWidth(40));
//
//    kCornerViewBorderRadius(but, kScaleWidth(20), 0, [UIColor clearColor]);
    MJWeakSelf
//    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
//        QYCLA_YZEWalletExchangeController *vc = [QYCLA_YZEWalletExchangeController new];
//        QYCLA_NavigationController *nav = [[QYCLA_NavigationController alloc] initWithRootViewController:vc];
//        [weakSelf presentPanModal:nav];
//    }];

    [view1.qyParm_czButton addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        QYCLA_MyCoinController *myCoin = [[QYCLA_MyCoinController alloc] init];
        [weakSelf.navigationController pushViewController:myCoin animated:YES];
    }];
    [view2.qyParm_czButton addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        QYCLA_MyCoinController *myCoin = [[QYCLA_MyCoinController alloc] init];
        myCoin.qyParm_isTechnician = true;
        [weakSelf.navigationController pushViewController:myCoin animated:YES];

    }];
    view2.qyParm_czButton.hidden = true;
}

- (void)initChangeView {

//    UIView *changeView = [[UIView alloc]initWithFrame:CGRectMake(kMargin16, kScaleWidth(kISTechnician?145:290), kScaleWidth(343), kScaleWidth(194))];
    UIView *changeView = [[UIView alloc]initWithFrame:CGRectMake(kMargin16, kScaleWidth(145), kScaleWidth(343), kScaleWidth(194))];
    [self.view addSubview:changeView];
    
    changeView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
    changeView.layer.cornerRadius = 12;
    changeView.layer.shadowColor = [UIColor colorWithRed:139/255.0 green:85/255.0 blue:255/255.0 alpha:0.14].CGColor;
    changeView.layer.shadowOffset = CGSizeMake(0,2);
    changeView.layer.shadowOpacity = 1;
    changeView.layer.shadowRadius = 10;
    
    
    UILabel *line = [UILabel new];
    line.backgroundColor = kBackgroundColor;
    [changeView addSubview:line];
    line.whc_CenterX(0).whc_TopSpace(kScaleWidth(40)).whc_Size(1, 20);
    
    UIImageView *earImg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("earn_sweet_talk")]];

    [changeView addSubview:earImg];
    
    
    earImg.whc_TopSpace(kScaleWidth(22)).whc_LeftSpace(kScaleWidth(50)).whc_Size(kMargin16, kMargin16);
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor666 font:kRegularF14];
    UILabel *lab21 = [UILabel newLabByColor:kTitleColor666 font:kRegularF14];
    lab1.text = kstrForMat(@"可用", kDotName);
    lab21.text = kstrForMat(@"结算中", kDotName);

    
    
    UILabel *dotLab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(24)];
    self.qyParm_userDotLab = dotLab1;
    UILabel *dotLab12 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(24)];
    self.qyParm_frozenDotLab = dotLab12;
    dotLab1.textAlignment = NSTextAlignmentCenter;
    dotLab12.textAlignment = NSTextAlignmentCenter;

    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("right_new"))];


    
    UILabel *lab213 = [UILabel newLabByColor:kTitleColor666 font:kRegularF14];
    lab213.text = kstrForMat(@"可用", kDotName);
    UILabel *dotLab321 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(24)];
    self.userDotLab2 = dotLab321;

    
    UIButton *button = [[UIButton alloc] init];
    [button setTitle:@"兑换" forState:(UIControlStateNormal)];
    [button setTitleColor:kThemeColor forState:UIControlStateNormal];
    [button setBackgroundColor:kWhiteColor];
    button.titleLabel.font = kGlobelRegularFont(14);
    kCornerViewBorderRadius(button, kMargin16, 1, kThemeColor);
    
    [changeView addSubview:lab1];
    [changeView addSubview:lab21];
    [changeView addSubview:dotLab1];
    [changeView addSubview:dotLab12];
    [changeView addSubview:img];

    [changeView addSubview:lab213];
    [changeView addSubview:dotLab321];
    [changeView addSubview:button];

    lab1.whc_LeftSpaceToView(3, earImg).whc_CenterYToView(0, earImg);
    lab21.whc_RightSpace(kScaleWidth(50)).whc_CenterYToView(0, lab1);
    dotLab1.whc_TopSpaceToView(kScaleWidth(8), lab1).whc_LeftSpace(0).whc_RightSpaceToView(0, line);
    dotLab12.whc_TopSpaceEqualView(dotLab1).whc_RightSpace(0).whc_LeftSpaceToView(0, line);
    
    img.whc_RightSpace(kMargin16).whc_TopSpace(kScaleWidth(45));
    
    
    lab213.whc_TopSpace(kScaleWidth(113)).whc_LeftSpace(kScaleWidth(20));
    dotLab321.whc_LeftSpaceEqualView(lab213).whc_TopSpaceToView(kScaleWidth(8), lab213);
    button.whc_RightSpace(kMargin16).whc_CenterYToView(0, dotLab321).whc_Size(kScaleWidth(62), kScaleWidth(32));
    
    MJWeakSelf
    [button addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        QYCLA_ExchangeBaseController *vc = [QYCLA_ExchangeBaseController new];
        vc.qyParm_exchangeType = YZEExchangeGift;
        QYCLA_NavigationController *nav = [QYCLA_NavigationController rootVC:vc];
        [weakSelf presentPanModal:nav];
    }];
    
    changeView.userInteractionEnabled = true;
    [changeView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        QYCLA_MyEarningVC *myEarn = [[QYCLA_MyEarningVC alloc] init];
        [weakSelf.navigationController pushViewController:myEarn animated:YES];
    }]];
}


- (void)eiliao_setUpNavigationBar {
    
    UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_back) resourceImage:[UIImage backNavBlackStr]];;


    self.gk_navLeftBarButtonItem = backItem;
       
    UIBarButtonItem *qyParm_decoration = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_myDecoration) resourceImage:kHMD("shuoming")];

        
    self.gk_navRightBarButtonItem = qyParm_decoration;
}


- (void)qyFunc_back {
    [self.navigationController popViewControllerAnimated:true];
}

- (void)qyFunc_myDecoration {
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:  [qyParm_MCOWalletPtotocol qyFunc_returnWebUrl]];

}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
    [self.qyParm_coinView.titleLabel setText:[[QYCLA_UserDefaults qyFunc_getUserModel].user_coin qyFunc_getPriceTwoFloat]];
    [self.qyParm_sweetheartView.titleLabel setText:[[QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin qyFunc_getPriceTwoFloat]];

    self.qyParm_userDotLab.text = [[QYCLA_UserDefaults qyFunc_getUserModel].user_dot qyFunc_getPriceTwoFloat];
    self.qyParm_frozenDotLab.text = [[QYCLA_UserDefaults qyFunc_getUserModel].user_frozen_dot qyFunc_getPriceTwoFloat];
    self.userDotLab2.text = [[QYCLA_UserDefaults qyFunc_getUserModel].user_dot qyFunc_getPriceTwoFloat];

}


- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    
}





@end
