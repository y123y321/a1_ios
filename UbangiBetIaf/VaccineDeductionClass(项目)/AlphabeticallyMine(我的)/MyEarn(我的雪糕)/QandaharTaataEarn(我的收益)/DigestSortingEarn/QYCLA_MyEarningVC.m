
#import "QYCLA_MyEarningVC.h"

#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_MyEarningDetailVC.h"
#import "QYCLA_GradientView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_WebBaseController.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_MyTixianDetailVC.h"

@interface QYCLA_MyEarningVC () <JXPagerViewDelegate, JXCategoryViewDelegate>

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSArray <NSString *> *titles;

@property (nonatomic, strong) UIView *qyParm_headerView;
@property (nonatomic, strong) UILabel *qyParm_totalDotLab;
@property (nonatomic, strong) UILabel *qyParm_userDotLab;

@end
@implementation QYCLA_MyEarningVC

- (void)setupDetailView{
    self.view.backgroundColor = UIColor.whiteColor;
    
    [self.view addSubview:self.qyParm_headerView];
    
    self.qyParm_headerView.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kScaleWidth(175));
    
    [self.qyParm_totalDotLab setText:[[QYCLA_UserDefaults qyFunc_getUserModel].user_total_dot qyFunc_getPriceTwoFloat]];
    [self.qyParm_userDotLab setText:[NSString stringWithFormat:@"%@明细",kDotName]];
    
    QYCLA_MyEarningDetailVC *list = [[QYCLA_MyEarningDetailVC alloc]init];
    [self.view addSubview:list.view];
    [self addChildViewController:list];
    list.view.whc_TopSpaceToView(0, self.qyParm_headerView).whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0);
}

- (void)pushTixian {
    
    QYCLA_MyTixianDetailVC *exchange = [[QYCLA_MyTixianDetailVC alloc] init];
//    exchange.qyParm_exchangeType = YZEExchangeGift;
    [self.navigationController pushViewController:exchange animated:YES];

}

- (void)viewDidLoad {
    [super viewDidLoad];

    
    
// 公会  主播
    if ((![[QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id isEqualToString:@"0"]) || [[QYCLA_UserDefaults qyFunc_getUserModel].anchor_status isEqualToString:@"Y"]) {
        self.gk_navRightBarButtonItem   = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(pushTixian) title:@"提现记录"];
    }

    
    if(self.isJustShowDetail){
        self.gk_navTitle = kstrForMat(kDotName, @"明细");
        [self setupDetailView];
    }else{
        self.gk_navTitle = kstrForMat(@"我的", kDotName);
        
        _titles = @[@"结算中",kstrForMat(@"可用", kDotName)];
        
        [self setupCategoryView];
        [self updataHeader];
        kWeakObj(self);
        self.qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
            kStrongObj(self);
            [self updataHeader];
            QYCLA_MyEarningDetailVC *category = (QYCLA_MyEarningDetailVC *)self.qyParm_pagingView.currentList;
            kWeakObj(self);
            [category qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
                kStrongObj(self);
                [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
            }];
        }];
        CGFloat bottomHeight = kScaleWidth(55);
        if (kIsiPhoneX) {
            bottomHeight += kScaleWidth(15);
        }
        [self.qyParm_pagingView whc_AutoSize:0 top:kNavigationBarHeight right:0 bottom:bottomHeight];
        UIView *view = [UIView new];
        [view setBackgroundColor:[UIColor whiteColor]];
        [self.view addSubview:view];
        view.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(bottomHeight);
        
        QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
        qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
        qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
        [qyParm_exchangeButton addTarget:self action:@selector(exchangeClick) forControlEvents:UIControlEventTouchUpInside];
        qyParm_exchangeButton.layer.masksToBounds = true;
        qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(20);
        [qyParm_exchangeButton setTitle:@"兑换" forState:UIControlStateNormal];
        [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        
        [view addSubview:qyParm_exchangeButton];
        qyParm_exchangeButton.whc_Size(kScaleWidth(130), kScaleWidth(40)).whc_CenterX(0).whc_TopSpace(kScaleWidth(8));
    }
}

- (void)updataHeader {
    [self.qyParm_totalDotLab setText:[[QYCLA_UserDefaults qyFunc_getUserModel].user_total_dot qyFunc_getPriceTwoFloat]];
    [self.qyParm_userDotLab setText:[NSString stringWithFormat:@"结算中：%@     可用%@：%@",[[QYCLA_UserDefaults qyFunc_getUserModel].user_frozen_dot qyFunc_getPriceTwoFloat],kDotName,[[QYCLA_UserDefaults qyFunc_getUserModel].user_dot qyFunc_getPriceTwoFloat]]];
}




- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headerView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headerView.height;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 52;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.titles.count;
}

- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    QYCLA_MyEarningDetailVC *list = [[QYCLA_MyEarningDetailVC alloc]init];
    if (index == 0) {
        list.qyParm_isFrozen = true;
    }
    return list;
}








- (void)mainTableViewDidScroll:(UIScrollView *)scrollView {
}


- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
}

- (void)questionClick {
    QYCLA_WebBaseController *qyParm_web = [[QYCLA_WebBaseController alloc] init];
    qyParm_web.gk_navTitle = [NSString stringWithFormat:@"%@说明", kDotName];
    qyParm_web.url = [qyParm_MCODotPtotocol qyFunc_returnWebUrl];
    [self.navigationController pushViewController:qyParm_web animated:YES];
}

- (void)exchangeClick {
    QYCLA_ExchangeBaseController *exchange = [[QYCLA_ExchangeBaseController alloc] init];
    exchange.qyParm_exchangeType = YZEExchangeGift;
    [self.navigationController pushViewController:exchange animated:YES];
    kWeakObj(self);
    exchange.qyParm_updateHandler = ^{
        kStrongObj(self);
        [self updataHeader];
    };
}


- (void)setupCategoryView {
    
    _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 50, kWidth,self.qyParm_headerView.height)];
    self.qyParm_categoryView.titles = self.titles;
    self.qyParm_categoryView.backgroundColor = [UIColor whiteColor];
    self.qyParm_categoryView.delegate = self;
    
    self.qyParm_categoryView.titleSelectedColor = kThemeColor;
    self.qyParm_categoryView.titleSelectedFont = kGlobelRegularFont(16);
    self.qyParm_categoryView.titleFont = kGlobelRegularFont(16);
    self.qyParm_categoryView.titleColor = kTitleColor666;
    self.qyParm_categoryView.titleColorGradientEnabled = YES;
    

    JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
    qyParm_lineView.indicatorColor = kThemeColor;
    qyParm_lineView.indicatorHeight = 4;
    self.qyParm_categoryView.indicators = @[qyParm_lineView];

    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    [self.view addSubview:self.qyParm_pagingView];
    self.qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
}

- (UIView *)qyParm_headerView{
    if (!_qyParm_headerView) {
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(175))];
        QYCLA_GradientView *qyParm_bgView = [[QYCLA_GradientView alloc]initWithFrame:CGRectMake(kMargin16, kMargin15, kWidth - kMargin16 *2, kScaleWidth(95))];
        [view addSubview:qyParm_bgView];
        qyParm_bgView.qyParm_gradientType = YZEGradientTypeLeftToRight;
        qyParm_bgView.qyParm_gradientColorArrays = @[kColor(0x0CF1FF),kColor(0x3BCFFF)];
        qyParm_bgView.layer.masksToBounds = true;
        qyParm_bgView.layer.cornerRadius = kScaleWidth(9);
        
        UILabel *qyParm_titleLab = [UILabel new];
        [qyParm_titleLab setText:kstrForMat(@"累计", kDotName)];
        [qyParm_titleLab setFont:kGlobelRegularFont(14)];
        [qyParm_titleLab setTextColor:[UIColor whiteColor]];
        [view addSubview:qyParm_titleLab];
        qyParm_titleLab.whc_CenterX(-kScaleWidth(12)).whc_TopSpace(kMargin15 + kScaleWidth(15));
        
        UIButton *but = [UIButton new];
        [but setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_earning_question")] forState:UIControlStateNormal];

        [view addSubview:but];
        but.whc_CenterYToView(0, qyParm_titleLab).whc_LeftSpaceToView(8, qyParm_titleLab).whc_Size(kScaleWidth(12), kScaleWidth(12));
        [but setEnlargeEdgeWithTop:30 right:30 bottom:30 left:30];
        [but addTarget:self action:@selector(questionClick) forControlEvents:UIControlEventTouchUpInside];
        
        [view addSubview:self.qyParm_totalDotLab];
        self.qyParm_totalDotLab.whc_CenterX(0).whc_TopSpaceToView(3, qyParm_titleLab);
        [view addSubview:self.qyParm_userDotLab];
        self.qyParm_userDotLab.whc_LeftSpace(kMargin16).whc_Height(kScaleWidth(53)).whc_RightSpace(kMargin16).whc_TopSpaceToView(0, qyParm_bgView);
        
        UIView *qyParm_lineView = [UIView new];
        [qyParm_lineView setBackgroundColor:kBackgroundColor];
        [view addSubview:qyParm_lineView];
        qyParm_lineView.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(10));
        _qyParm_headerView = view;
    }
    return _qyParm_headerView;
}

- (UILabel *)qyParm_totalDotLab{
    if (!_qyParm_totalDotLab) {
        UILabel *qyParm_titleLab = [UILabel new];
        [qyParm_titleLab setFont:kGlobelRegularFont(30)];
        [qyParm_titleLab setTextColor:[UIColor whiteColor]];
        _qyParm_totalDotLab = qyParm_titleLab;
    }
    return _qyParm_totalDotLab;
}


- (UILabel *)qyParm_userDotLab{
    if (!_qyParm_userDotLab) {
        UILabel *qyParm_titleLab = [UILabel new];
        [qyParm_titleLab setFont:kGlobelRegularFont(14)];
        [qyParm_titleLab setTextColor:kTitleColor666];
        _qyParm_userDotLab = qyParm_titleLab;
    }
    return _qyParm_userDotLab;
}



@end

