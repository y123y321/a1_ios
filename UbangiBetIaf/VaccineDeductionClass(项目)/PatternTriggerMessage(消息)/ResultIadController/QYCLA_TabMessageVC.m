
#import "QYCLA_TabMessageVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_MessageBaseController.h"
#import "QYCLA_HotChatController.h"
#import "QYCLA_MessageFollowVC.h"
#import "SWEET_NewHotChatMainVC.h"
#import "QYCLA_DispatchCenterMainVC.h"

@interface QYCLA_TabMessageVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) NSArray *qyParm_vcArrs;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@end

@implementation QYCLA_TabMessageVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kBackgroundColor;
    UIImageView *bgUmg = [UIImageView  qyFunc_markImageByName:@"login_bgn2"];
    [self.view addSubview:bgUmg];
    [bgUmg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.offset(kScaleWidth(168));
    }];
    
    self.gk_navItemLeftSpace = kScaleWidth(12);
    self.gk_navBackgroundColor = [UIColor clearColor];
    
    UIButton *btn = [UIButton newBtnByPram:kTitleColor222 font:kGlobelSemiboldFont(24) title:@"消息"];
    UIImageView *img = [[UIImageView alloc] init];
    img.backgroundColor = kColor(0x6346EF);
    img.layer.cornerRadius = 2;
    img.layer.masksToBounds = true;
    [btn addSubview:img];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.centerX.equalTo(btn);
        make.width.mas_equalTo(kScaleWidth(17));
        make.height.mas_equalTo(kScaleWidth(4));
    }];
    
    self.gk_navLeftBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:btn];
    
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_listContainerView whc_AutoSize:0 top:kNavigationBarHeight right:0 bottom:0];
    
    
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"Y"]) {
        self.gk_navRightBarButtonItems = @[[UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_order) resourceImage:kHMD("icon_lxr")],[UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_ignoreAll) resourceImage:kHMD("ignore_fix")]];
    }else{
        self.gk_navRightBarButtonItems = @[[UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_ignoreAll) resourceImage:kHMD("ignore_fix")]];
    }
    
}

- (void)qyFunc_hot {
    [QYCLA_BuriedPointTool insertPointType:PointFrontPage];
    SWEET_NewHotChatMainVC *hotChat = [[SWEET_NewHotChatMainVC alloc] init];
    [self.navigationController pushViewController:hotChat animated:YES];
}

-(void)qyFunc_order {
    
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"Y"]) {
        UIViewController *qyParm_currentVc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        QYCLA_DispatchCenterMainVC *order = [[QYCLA_DispatchCenterMainVC alloc] init];
        [qyParm_currentVc.navigationController pushViewController:order animated:YES];
        kWeakObj(self);
        order.qyParm_backHandler = ^{
            kStrongObj(self)
        };
    }else{
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_user_status isEqualToString:@"N"]) {
            [QYCLA_YZEGlobalTool qyFunc_showTitle1:@"" content:[QYCLA_UserDefaults qyFunc_getUserModel].technician_user_cancel_desc btnTitle:@"知道了" rightAction:^{
            }];
        }else{
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"通过技能认证才能前往派单中心哦~" leftTitle:@"取消" rightRititle:@"去认证" rightAction:^{
                [QYCLA_YZEGlobalTool cofigSkillVCModel:nil];
            }];
        }
    }
}
- (void)qyFunc_ignoreAll {
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认清空所有未读数？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
        [QYCLA_CommonRequestManager qyFunc_cleanAllUnreadWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
            QYCLA_MessageBaseController *vc = weakSelf.qyParm_vcArrs[0];
            [vc qyFunc_ignoreAll];
        }];
    }];
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    JXCategoryIndicatorLineView *view = _qyParm_categoryView.indicators[0];
    if (index == 0) {
        self.qyParm_listContainerView.scrollView.scrollEnabled = NO;
        self.gk_navRightBarButtonItem.customView.hidden = false;
    }else{
        self.qyParm_listContainerView.scrollView.scrollEnabled = true;
        self.gk_navRightBarButtonItem.customView.hidden = true;
    }
    
    MJWeakSelf
    if (index == 2) {
        [UIView animateWithDuration:0.2 animations:^{
            weakSelf.tabBarController.tabBar.alpha = 0;
            
            self.gk_navBarAlpha = 1;
            //            [weakSelf wr_setNavBarTitleColor:kBackgroundColor];

        }];
    }else{
        [UIView animateWithDuration:0.2 animations:^{
            weakSelf.tabBarController.tabBar.alpha = 1;
            [weakSelf hideNavBar];
        }];
    }
}

- (NSArray *)qyParm_vcArrs{
    if (!_qyParm_vcArrs) {
        MJWeakSelf
        QYCLA_MessageBaseController *vc = [QYCLA_MessageBaseController new];
        NSArray *arr = @[vc];
        _qyParm_vcArrs = arr;
    }
    return _qyParm_vcArrs;
}


- (NSArray *)titles{
    if (!_titles) {
        _titles = @[@""];//@"消息",@"关注",@"热聊大厅""
    }
    return _titles;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [IQKeyboardManager sharedManager].enable = NO;
    [IQKeyboardManager sharedManager].enableAutoToolbar = NO;
}



- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];


    [IQKeyboardManager sharedManager].enable = YES;
    [IQKeyboardManager sharedManager].enableAutoToolbar = YES;
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    
    return self.qyParm_vcArrs[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}


- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth/4*3, 44)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(20);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(18);
        _qyParm_categoryView.titleColor = kTitleColor999;
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        _qyParm_categoryView.cellWidthIncrement = 0;
        _qyParm_categoryView.cellSpacing = kScaleWidth(24);
        _qyParm_categoryView.contentEdgeInsetLeft = 1;

        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.1;
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = true;
    }
    return _qyParm_categoryView;
}


- (void)viewToTop {
    QYCLA_MessageBaseController *category = [self.qyParm_listContainerView.validListDict objectForKey:@(0)];
    [category performSelector:@selector(viewToTop)];
}


@end

