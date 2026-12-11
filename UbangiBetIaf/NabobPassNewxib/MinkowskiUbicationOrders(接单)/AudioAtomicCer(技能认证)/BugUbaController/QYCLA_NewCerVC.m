
#import "QYCLA_NewCerVC.h"
#import "QYCLA_PerfectVC.h"
#import "QYCLA_UserCertificationController.h"

@interface QYCLA_NewCerVC ()


@end

@implementation QYCLA_NewCerVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_navTitle = @"实名认证";

    self.view.backgroundColor = kLineColor;
    
    UIView *btView = [[UIView alloc] init];
    btView.backgroundColor = [UIColor whiteColor];
    [self.view addSubview:btView];
    
    [btView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kMargin16 + kNavigationBarHeight) ;
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.bottom.offset(-kSafeAreaBottomHeight-10);
//        make.height.offset((kHeight-kNavigationBarHeight)*0.8);
    }];
    
    QYCLA_UserCertificationController *vc = [QYCLA_UserCertificationController new];
    vc.qyParm_isPlay = true;
    vc.isHidden = true;
    [btView addSubview:vc.view];
    
    [vc.view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(btView);
    }];
    
    kCornerViewBorderRadius(btView, kScaleWidth(12), 0, [UIColor clearColor]);
    
    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/tijiao") toHandler:^(NSDictionary *routerParameters) {

        QYCLA_PerfectVC *vc = [[QYCLA_PerfectVC alloc] init];
        [weakSelf.navigationController pushViewController:vc animated:true];
    }];
}




@end
