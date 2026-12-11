
#import "QYCLA_WQWEnterCodeVC.h"
#import "QYCLA_TFCursorView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_XZTimeCountdown.h"

@interface QYCLA_WQWEnterCodeVC ()
@property(nonatomic, weak) QYCLA_TFCursorView *codeView;
@end

@implementation QYCLA_WQWEnterCodeVC

- (void)viewDidLoad {
    [super viewDidLoad];

    [self qyFunc_setupUI];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.view.backgroundColor = kWhiteColor;
}

- (void)qyFunc_setupUI {
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("login_bgn1")];

    [self.view addSubview:img1];
    img1.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_HeightWidthRatio(0.84);

    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(24)];
    lab1.text = self.changeDevice?@"更换验证设备":@"请输入验证码";
    [self.view addSubview:lab1];
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
//    lab2.text = kstrForMat(@"短信已发送到 ", self.phone);
    lab2.text = [NSString stringWithFormat:@"短信已发送到 %@",[self.phone qyFunc_replaceWithString:@"****" range:NSMakeRange(3, 4)]];
    //kstrForMat(@"短信已发送到 ", self.phone);

    [self.view addSubview:lab2];

    QYCLA_TFCursorView *code4View = [[QYCLA_TFCursorView alloc] initWithCount:6 margin:9];
    [self.view addSubview:code4View];
    self.codeView = code4View;
    [code4View clickMaskView];
    MJWeakSelf
    code4View.enterEnd = ^(NSString * _Nonnull code) {
        if (weakSelf.loginByCode) {
            weakSelf.loginByCode(code ,weakSelf.phone);
        }
    };
    
    lab1.whc_CenterX(0).whc_TopSpace(kNavigationBarHeight+kScaleWidth(88));
    lab2.whc_TopSpaceToView(kScaleWidth(12), lab1).whc_CenterX(0);
    code4View.whc_Size(kWidth- kScaleWidth(40), kScaleWidth(60)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(24), lab2);


    UIButton *but1 = [UIButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(14) title:@"重新获取"];
    [self.view addSubview:but1];
    [but1 addTarget:self action:@selector(touchGetCode:) forControlEvents:UIControlEventTouchUpInside];
    [self showTime:but1];    
}

- (void)dealloc{
    [[QYCLA_XZTimeCountdown qyFunc_sharedTime] stop];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [[QYCLA_XZTimeCountdown qyFunc_sharedTime] stop];
}

- (void)touchGetCode:(UIButton *)sender {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getLoginCodeWithParameters:@{kHMD("phone"):self.phone} qySucHandler:^(NSArray * _Nonnull responseObject) {
        [weakSelf showTime:sender];
    }];
}

- (void)showTime:(UIButton *)but1 {
    but1.userInteractionEnabled = false;
    [but1 setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [[QYCLA_XZTimeCountdown qyFunc_sharedTime]StarTime:60 qyParm_timeCallBack:^(NSString * _Nonnull time, NSInteger second) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [but1 setTitle:kstrForMat(@"重新获取 ", kstrForMat(@(second).stringValue, @"s"))  forState:UIControlStateNormal];
            if (second == 0) {
                but1.userInteractionEnabled = true;
                [but1 setTitleColor:kTitleColor222 forState:UIControlStateNormal];
                [but1 setTitle:@"重新获取" forState:UIControlStateNormal];
            }
        });
    }];
}


@end
