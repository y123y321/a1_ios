
#import "QYCLA_LoginSelectVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GradientButton.h"
#import "AppDelegate+Logout.h"

@interface QYCLA_LoginSelectVC ()

@property(nonatomic, weak) UIScrollView *contView;
@property(nonatomic, strong) NSArray <UIView *> *viewArrs;

@end

@implementation QYCLA_LoginSelectVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kWhiteColor;
    self.gk_navTitle = @"";
    self.gk_backStyle = GKNavigationBarBackStyleBlack;
    [self setupView];
    [self addSubView];
}


- (void)getCode {
    __block NSInteger index = 10;
    [self.viewArrs enumerateObjectsUsingBlock:^(UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        UIButton *but1 = obj.subviews[0];
        if (but1.selected) {
            index = obj.tag;
            *stop = true;
        }
    }];
    if (index < 10 || (NSUInteger)(index - 10) >= self.dataArray.count) return;
    NSDictionary *dic = self.dataArray[index - 10];
    NSString *token = [dic[@"token"] isKindOfClass:[NSString class]] ? dic[@"token"] : nil;
    if (!token.length) {
        [Toast showTipsViewWithString:@"请选择账号后重试"];
        return;
    }
    
    [[RequestManager shareInstance]qyFunc_requestWithPath:@"account/login/accountLogin" pamameters:@{kHMD("fast_login_token"):token} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];

        if ([data[@"key_id"] length] != 32) {
            [Toast showTipsViewWithString:@"登录未完成，请重新登录"];
            return;
        }
        if (self.changeAccount) {
            [(AppDelegate *)UIApplication.sharedApplication.delegate quiteIM];
        }

        QYCLA_UserModel *userModel = [QYCLA_UserModel qyFunc_modelWithJson:data];
        [QYCLA_UserDefaults qyFunc_storeUserModel:userModel];
        [QYCLA_CommonRequestManager qyFunc_getConfigInfoWithSuccessHandler:^{
        }];
        [QYCLA_YZEGlobalTool qyFunc_autoChooseRoot];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


- (void)touchView:(UITapGestureRecognizer *)gesture {
    [self.viewArrs enumerateObjectsUsingBlock:^(UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.layer.borderColor = kLineColor.CGColor;
        UIButton *but1 = obj.subviews[0];
        but1.selected = false;
    }];
    gesture.view.layer.borderColor = kThemeColor.CGColor;
    UIButton *but1 = gesture.view.subviews[0];
    but1.selected = true;

    NSLog(@"%ld",(long)gesture.view.tag);
}

- (void)addSubView {
    
    NSMutableArray *arr1 = [NSMutableArray array];
    CGFloat top = 0;
    for (int i = 0 + 10; i<self.dataArray.count + 10; i++) {
        UIView *view1 = [UIView new];
        [self.contView addSubview:view1];
        [arr1 addObject:view1];
        view1.whc_Size(kScaleWidth(300), kScaleWidth(64)).whc_LeftSpace(kScaleWidth(38)).whc_TopSpace(top);
        view1.backgroundColor = [UIColor whiteColor];
        view1.layer.cornerRadius = kScaleWidth(31);
        
        view1.layer.borderColor = kLineColor.CGColor;
        view1.layer.borderWidth = 1;
        top += kScaleWidth(62 + 16);
        view1.tag = i;
        [view1 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchView:)]];
        
        UIButton *but1 = [UIButton new];
        but1.userInteractionEnabled = false;
        [but1 setBackgroundImage:kIMAGEMake(kHMD("set_room_select_yes")) forState:UIControlStateSelected];
        [but1 setBackgroundImage:[kIMAGEMake(kHMD("blank_select_no")) kkkimageWithTintColor:kColor(0xdddddd)] forState:UIControlStateNormal];;
        [view1 addSubview:but1];
        but1.whc_CenterY(0).whc_RightSpace(kScaleWidth(16)).whc_SizeWH(kMargin16);

        UIImageView *img1 = [UIImageView new];
        [view1 addSubview:img1];
        img1.whc_SizeWH(kScaleWidth(42)).whc_CenterY(0).whc_LeftSpace(kMargin16/2);
        img1.layer.masksToBounds = true;
        img1.layer.cornerRadius = kScaleWidth(21);
        
        UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
        [view1 addSubview:lab1];
        UILabel *lab21 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
        [view1 addSubview:lab21];
        
        lab1.whc_LeftSpace(kScaleWidth(66)).whc_TopSpace(kScaleWidth(11));
        lab21.whc_LeftSpace(kScaleWidth(66)).whc_BottomSpace(kScaleWidth(10));

        
        NSDictionary *dic = self.dataArray[i-10];
        
        [img1 qyFunc_setImageWithUrl:dic[@"user_avatar"]];

        lab1.text = dic[@"user_nickname"];

        lab21.text = kstrForMat(@"ID：", dic[kHMD("user_number")]);

    }
    self.contView.contentSize = CGSizeMake(kWidth, top + 130);
    
    self.viewArrs = arr1;
    if (self.viewArrs.count > 0) {
        self.viewArrs[0].layer.borderColor = kThemeColor.CGColor;
        UIButton *but1 = self.viewArrs[0].subviews[0];
        but1.selected = true;
    }
}

- (void)setupView {
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("login_bgn1")];
    [self.view addSubview:img1];
    img1.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_HeightWidthRatio(0.84);

    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(24)];
    lab1.text = @"选择账号";
    [self.view addSubview:lab1];
    lab1.whc_CenterX(0).whc_TopSpace(kNavigationBarHeight+kScaleWidth(64));

    UIScrollView *scrview = [UIScrollView new];
    [self.view addSubview:scrview];
    self.contView = scrview;
    scrview.whc_Width(kWidth).whc_TopSpaceToView(kScaleWidth(50), lab1).whc_LeftSpace(0).whc_BottomSpace(0);

    
    QYCLA_GradientButton *loginButton = [[QYCLA_GradientButton alloc] init];
    [loginButton setTitle:@"进入APP" forState:UIControlStateNormal];
    [loginButton.titleLabel setFont:kGlobelRegularFont(16)];
    [loginButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
    loginButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    loginButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [loginButton addTarget:self action:@selector(getCode) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:loginButton];
    kCornerViewBorderRadius(loginButton, kScaleWidth(25), 0, [UIColor clearColor]);
    loginButton.whc_CenterX(0).whc_Size(kScaleWidth(260), kScaleWidth(50)).whc_BottomSpace(kScaleWidth(45));
    
    
    
    
}

@end


