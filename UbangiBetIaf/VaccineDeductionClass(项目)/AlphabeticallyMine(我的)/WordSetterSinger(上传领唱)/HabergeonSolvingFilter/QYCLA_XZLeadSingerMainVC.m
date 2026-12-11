
#import "QYCLA_XZLeadSingerMainVC.h"
#import "JXCategoryView.h"
#import "JXPagerView.h"
#import "QYCLA_XZBaseLeadSingetListVC.h"
#import "QYCLA_XZLeaderSearchVC.h"

@interface QYCLA_XZLeadSingerMainVC ()<JXCategoryViewDelegate,JXPagerViewDelegate>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;

@end

@implementation QYCLA_XZLeadSingerMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_navTitle = @"选择领唱";
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    [self creatUI];
}

- (void)creatUI {
    
    self.view.backgroundColor = [UIColor whiteColor];
    UIImageView *qyParm_bgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_bg_recording")]];

    [self.view addSubview:qyParm_bgView];
    
    [qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    self.qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    self.qyParm_pagingView.backgroundColor = [UIColor clearColor];
    self.qyParm_pagingView.mainTableView.backgroundColor = [UIColor clearColor];
    self.qyParm_pagingView.cellBgColor = [UIColor clearColor];
    self.qyParm_pagingView.listContainerView.backgroundColor = [UIColor clearColor];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = [UIColor clearColor];
    
    [self.view addSubview:self.qyParm_pagingView];
     [self.qyParm_pagingView mas_makeConstraints:^(MASConstraintMaker *make) {
         make.top.offset(kNavigationBarHeight);
         make.left.bottom.right.equalTo(self.view);
     }];
    
    MJWeakSelf;
    self.qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        QYCLA_XZBaseLeadSingetListVC *category = [weakSelf.qyParm_pagingView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
        [category qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
            [weakSelf.qyParm_pagingView.mainTableView.mj_header endRefreshing];
        }];
    }];
    
    self.gk_backStyle = GKNavigationBarBackStyleWhite;


}

- (void)back {
    [self.navigationController popViewControllerAnimated:true];
}


- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return [UIView new];
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return 0;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return kScaleWidth(55);
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.titles.count;
}

- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    QYCLA_XZBaseLeadSingetListVC *category = [[QYCLA_XZBaseLeadSingetListVC alloc] init];
    category.type = index;
    [self addChildViewController:category];
    return category;
}




- (JXCategoryTitleView *)qyParm_categoryView {
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] init];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = [UIColor clearColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0xffffff);
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleLabelVerticalOffset = 0;
        _qyParm_categoryView.titleColor = kRGBColor(0xffffff, 0.7);
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        _qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
        
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = [UIColor whiteColor];
        qyParm_lineView.indicatorWidth = kScaleWidth(14);
        qyParm_lineView.indicatorHeight = kScaleWidth(3);
        qyParm_lineView.verticalMargin = kScaleWidth(10);
        self.qyParm_categoryView.indicators = @[qyParm_lineView];
        [self.view addSubview:_qyParm_categoryView];
        
        MJWeakSelf
        UIButton *qyParm_rightBtn = [[UIButton alloc] init];
        [qyParm_rightBtn setImage:[UIImage imageNamed:kHMD("leader_search")] forState:(UIControlStateNormal)];

        [qyParm_rightBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            QYCLA_XZLeaderSearchVC *vc = [[QYCLA_XZLeaderSearchVC alloc] init];
            [weakSelf.navigationController pushViewController:vc animated:true];
        }];
        [_qyParm_categoryView addSubview:qyParm_rightBtn];
        
        [qyParm_rightBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(_qyParm_categoryView);
            make.right.equalTo(_qyParm_categoryView);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(50), kScaleWidth(50)));
        }];
    }
    return _qyParm_categoryView;
}

- (NSArray *)titles{
    return @[@"待领唱歌曲", @"我的挑战"];
}





@end
