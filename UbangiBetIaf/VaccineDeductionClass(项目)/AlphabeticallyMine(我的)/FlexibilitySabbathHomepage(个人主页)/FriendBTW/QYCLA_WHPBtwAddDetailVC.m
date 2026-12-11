
#import "QYCLA_WHPBtwAddDetailVC.h"
#import "QYCLA_WHPBtwMgrModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WHPUserIconView.h"
#import "QYCLA_PlaceholderTextView.h"

@interface QYCLA_WHPBtwAddDetailVC ()
@property(nonatomic, weak) QYCLA_WHPUserIconView *iconView1;
@property(nonatomic, weak) QYCLA_WHPUserIconView *iconView2;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_headImageView;

@property(nonatomic, weak) UILabel *qyParm_coinLab;

@property (nonatomic, weak) QYCLA_PlaceholderTextView *qyParm_signatureTV;

@end

@implementation QYCLA_WHPBtwAddDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"结成关系";
    self.gk_navBackgroundColor = [UIColor whiteColor];
    self.view.backgroundColor = kWhiteColor;

    [self setupUI];
    if (self.cateModel) {
        [self reloadView];
    }
}


- (void)reloadView{
    [self.iconView1 qyFunc_setUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar withSTitle:self.cateModel.intimacy_category_name];
    [self.iconView2 qyFunc_setUrl:self.user.user_avatar withSTitle:self.cateModel.intimacy_category_name];
    [self.qyParm_headImageView qyFunc_setImageWithUrl:self.cateModel.intimacy_category_icon_2];
    self.qyParm_coinLab.text = self.cateModel.intimacy_category_price;
    self.qyParm_signatureTV.text = self.cateModel.intimacy_category_declaration;
    
    
    [self.iconView1.qyParm_decorationImageView qyFunc_setImageWithUrl:self.cateModel.intimacy_category_avatar];
    [self.iconView2.qyParm_decorationImageView qyFunc_setImageWithUrl:self.cateModel.intimacy_category_avatar];

    UIColor *color1 = [UIColor colorWithHexString:self.cateModel.intimacy_category_text_color];
    UIImageView *img1 = [self.view viewWithTag:112];
    UIImageView *img2 = [self.view viewWithTag:113];
    UIImage *img1232 = [kIMAGEMake(kHMD("btw_sline")) kkkimageWithTintColor:color1];

    img1.image = img1232;
    img2.image = img1232;

}

- (void)sendGift:(UIButton *)sender {
    NSString *str = self.qyParm_signatureTV.text;
    if (!str.isNotBlank) {
        [Toast showTipsViewWithString:@"宣言不能为空"];
        return;
    }
    
    NSDictionary *par = @{kHMD("to_user_id"):self.user.user_id,kHMD("intimacy_category_id"):self.cateModel.intimacy_category_id,kHMD("declaration"):str};

    [QYCLA_CommonRequestManager qyFunc_btwApplyIntWithParameters:par qySucHandler:^(id  _Nonnull responseObject) {
        
        [self dismissViewControllerAnimated:true completion:^{
            [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:self.user.user_id];
            [Toast showTipsViewWithString:@"申请已发出"];
        }];
    }];
}

- (void)dealloc{
}


- (void)setupUI {
    
    QYCLA_WHPUserIconView *iconView = [QYCLA_WHPUserIconView new];
    [self.view addSubview:iconView];
    self.iconView1 = iconView;
    iconView.qyParm_levelLab.whc_BottomSpace(kScaleWidth(3));
    QYCLA_WHPUserIconView *iconView2 = [QYCLA_WHPUserIconView new];
    [self.view addSubview:iconView2];
    self.iconView2 = iconView2;
    iconView2.qyParm_levelLab.whc_BottomSpace(kScaleWidth(3));

    UIImageView *line1 = [UIImageView new];
    UIImageView *line2 = [UIImageView new];
    line1.tag = 112;
    line2.tag = 113;
    [self.view addSubview:line1];
    [self.view addSubview:line2];
    
    QYCLA_BUserImageView *cenimg = [QYCLA_BUserImageView new];
    cenimg.contentMode = UIViewContentModeScaleAspectFill;

    [self.view addSubview:cenimg];
    self.qyParm_headImageView = cenimg;
    
    UILabel *coinLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(12)];
    [self.view addSubview:coinLab];
    self.qyParm_coinLab = coinLab;
    
    UIImageView *coiimg = [UIImageView qyFunc_markImageByName:kHMD("coin_icon")];
    [self.view addSubview:coiimg];
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    lab1.text = @"送出信物结成关系，结成后对方可获得信物收益";
    [self.view addSubview:lab1];
    
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    lab2.text = [NSString stringWithFormat:@"发出申请后需要等待对方回应，如果对方拒绝后或24时对方未同意，消耗的%@会退还到您的账户中。",kCoinName];
    lab2.numberOfLines = 0;
    lab2.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:lab2];


    
    
    QYCLA_PlaceholderTextView *qyParm_signatureTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(30, 20, 20, 20);
    qyParm_signatureTV.layer.cornerRadius = 6;
    qyParm_signatureTV.backgroundColor = kThemeAlphaColor(0.1);
    qyParm_signatureTV.maxNumberOfWords = 12;
    qyParm_signatureTV.showTips = YES;
    qyParm_signatureTV.textAlignment = NSTextAlignmentCenter;
    qyParm_signatureTV.font = kGlobelRegularFont(12);
    qyParm_signatureTV.textColor = kThemeColor;
    self.qyParm_signatureTV = qyParm_signatureTV;
    
    [self.view addSubview:qyParm_signatureTV];
    
    
    
    iconView.whc_SizeWH(kScaleWidth(74)).whc_LeftSpace(kScaleWidth(27)).whc_TopSpace(kScaleWidth(6) + kNoStatusNavigationBarHeight);
    iconView2.whc_TopSpaceEqualView(iconView).whc_SizeEqualView(iconView).whc_RightSpace(kScaleWidth(27));
    line1.whc_Size(kScaleWidth(44), kScaleWidth(32)).whc_CenterYToView(kScaleWidth(3), iconView).whc_LeftSpaceToView(0, iconView);
    line2.whc_Size(kScaleWidth(44), kScaleWidth(32)).whc_CenterYToView(kScaleWidth(3), iconView).whc_RightSpaceToView(0, iconView2);
    cenimg.whc_SizeWH(kScaleWidth(68)).whc_CenterX(0).whc_CenterYToView(0, iconView);
    
    coinLab.whc_CenterX(10).whc_TopSpaceToView(8, cenimg);
    coiimg.whc_SizeWH(kMargin16).whc_RightSpaceToView(3, coinLab).whc_CenterYToView(0, coinLab);
    
    lab1.whc_CenterX(0).whc_TopSpaceToView(8, coiimg);

    qyParm_signatureTV.whc_Size(kScaleWidth(320), kScaleWidth(86)).whc_CenterX(0).whc_TopSpaceToView(kMargin16, lab1);

    UIButton *but1 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"赠送信物结成关系"];
    [self.view addSubview:but1];
    but1.layer.cornerRadius = kScaleWidth(20);
    but1.backgroundColor = kThemeColor;
    [but1 addTarget:self action:@selector(sendGift:) forControlEvents:UIControlEventTouchUpInside];
    
    but1.whc_Size(kScaleWidth(240), kScaleWidth(40)).whc_CenterX(0).whc_TopSpaceToView(kMargin16, qyParm_signatureTV);
    
    lab2.whc_LeftSpace(kScaleWidth(40)).whc_RightSpace(kScaleWidth(40)).whc_TopSpaceToView(kScaleWidth(12), but1);
    
    
    UILabel *coinLab2232 = [UILabel newLabByColor:kThemeColor font:kGlobelRegularFont(12)];
    [self.view addSubview:coinLab2232];
    coinLab2232.text = kstrForMat([QYCLA_UserDefaults qyFunc_getUserModel].user_coin, kCoinName);
    coinLab2232.tag = 7777;
    
    UIImageView *coiimg213 = [UIImageView qyFunc_markImageByName:kHMD("coin_icon")];
    [self.view addSubview:coiimg213];
    
    
    UIButton *but1231 = [UIButton newBtnByPram:kThemeColor font:kGlobelMediumFont(11) title:@"充值"];
    [self.view addSubview:but1231];
    but1231.layer.cornerRadius = kScaleWidth(14);
    but1231.backgroundColor = kThemeAlphaColor(0.1);
    [but1231 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
            coinLab2232.text = [NSString stringWithFormat:@"%@余额：%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
        }];
    }];

    
    coiimg213.whc_SizeWH(kMargin16).whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(15), lab2);
    coinLab2232.whc_LeftSpaceToView(5, coiimg213).whc_CenterYToView(0, coiimg213);
    but1231.whc_Size(kScaleWidth(54), kScaleWidth(28)).whc_RightSpace(kMargin16).whc_CenterYToView(0, coiimg213);
    
}



@end
