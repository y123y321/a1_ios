
#import "QYCLA_XZMyReceiveMainVC.h"
#import "QYCLA_XZConfessionListVC.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "QYCLA_XZConfessionHeaderView.h"
#import "QYCLA_XZMindListHeaderView.h"
#import "QYCLA_XZMindListVC.h"

#define CONFESSION_HEIGHT kScaleWidth(100)
#define JXheightForHeaderInSection  kScaleWidth(55)

@interface QYCLA_XZMyReceiveMainVC ()<UIScrollViewDelegate, JXPagerViewDelegate, JXCategoryViewDelegate>

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) NSMutableArray *qyParm_categoryArray;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSMutableArray <NSString *> *titles;



@end

@implementation QYCLA_XZMyReceiveMainVC

- (void)viewDidLoad {
    
    [super viewDidLoad];
    
    self.gk_navTitle = @"我的";
    
    self.view.backgroundColor = kBackgroundColor;
    
    kLog(@"self.view.frame---%@", NSStringFromCGRect(self.view.frame));
    
    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    _qyParm_pagingView.frame = CGRectMake(0, 0, self.view.width, self.view.height - kNavigationBarHeight);
    [self.view addSubview:self.qyParm_pagingView];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = kBackgroundColor;
    
    kWeakObj(self);
    _qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        
        kLog(@"%@", self.qyParm_pagingView.currentList);
        [self qyFunc_headerRefresh];
        
    }];
    
    
    [self.qyParm_categoryView reloadData];
    [self.qyParm_pagingView reloadData];
    
    
}
- (void)qyFunc_headerRefresh {
    
    QYCLA_XZConfessionListVC *category = (QYCLA_XZConfessionListVC *)self.qyParm_pagingView.currentList;
    kWeakObj(self);
    [category qyFunc_addHeaderRefreshWithRefreshEndHandler:^ {
        kStrongObj(self);
        [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
    }];
}



- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return [UIView new];
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return 0;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return JXheightForHeaderInSection;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.titles.count;
}



- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    
    QYCLA_XZConfessionListVC *category = [[QYCLA_XZConfessionListVC alloc] init];
    category.qyParm_vcType = index == 0 ? XZConfessionListVCTypeMySend : XZConfessionListVCTypeMyGet;
    [self addChildViewController:category];
    
    return category;
    
}

- (void)mainTableViewDidScroll:(UIScrollView *)scrollView {
}


- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
    
}

- (NSMutableArray<NSString *> *)titles {
    
    if (!_titles) {
        _titles = [NSMutableArray arrayWithArray:@[@"我的表白",@"收到的表白"]];
    }
    return _titles;
}

- (JXCategoryTitleView *)qyParm_categoryView {
    
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, JXheightForHeaderInSection)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = [UIColor whiteColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleLabelVerticalOffset = 0;
        _qyParm_categoryView.titleColor = kTitleColor999;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
        _qyParm_categoryView.cellSpacing = kScaleWidth(0);
        _qyParm_categoryView.cellWidth = self.view.width/2;
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _qyParm_categoryView.averageCellSpacingEnabled = NO;
        
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor2;
        qyParm_lineView.indicatorWidth = kScaleWidth(14);
        qyParm_lineView.indicatorHeight = kScaleWidth(3);
        qyParm_lineView.verticalMargin = kScaleWidth(10);
        self.qyParm_categoryView.indicators = @[qyParm_lineView];
        
    }
    return _qyParm_categoryView;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    
}



- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
