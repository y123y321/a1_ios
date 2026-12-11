
#import "QYCLA_XZConfessionMainVC.h"
#import "QYCLA_XZConfessionListVC.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "QYCLA_XZConfessionHeaderView.h"
#import "QYCLA_XZMindListHeaderView.h"
#import "QYCLA_XZMindListVC.h"
#import "QYCLA_MindModel.h"
#import "QYCLA_WebBaseController.h"

#define CONFESSION_HEIGHT kScaleWidth(100)
#define JXheightForHeaderInSection  kScaleWidth(55)

@interface QYCLA_XZConfessionMainVC ()<UIScrollViewDelegate, JXPagerViewDelegate, JXCategoryViewDelegate>

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) QYCLA_XZConfessionHeaderView *qyParm_headerView;
@property (nonatomic, strong) NSMutableArray *qyParm_categoryArray;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSMutableArray <NSString *> *titles;

@property (copy, nonatomic) NSString *qyParm_urlString;

@end

@implementation QYCLA_XZConfessionMainVC

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("find-express_wall");
}
- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [self.qyParm_headerView timer];
}
- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.qyParm_headerView.timer invalidate];
    [self.qyParm_headerView.timer fire];
    self.qyParm_headerView.timer = nil;
}


- (void)viewDidLoad {
    
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;


    kLog(@"self.view.frame---%@", NSStringFromCGRect(self.view.frame));
    
    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    _qyParm_pagingView.frame = CGRectMake(0, 0, self.view.width, self.view.height - kNavigationBarHeight - (self.tabBarController.selectedIndex == 1?kTabbarHeight:0));
    [self.view addSubview:self.qyParm_pagingView];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = kBackgroundColor;
    
    kWeakObj(self);
    _qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        kLog(@"%@", self.qyParm_pagingView.currentList);
        [self qyFunc_headerRefresh];
        [self initData];
        
    }];
    
    
    [self.qyParm_categoryView reloadData];
    [self.qyParm_pagingView reloadData];
    
    [self initData];
    
    
}
- (void)qyFunc_headerRefresh {
    
    QYCLA_XZConfessionListVC *category = (QYCLA_XZConfessionListVC *)self.qyParm_pagingView.currentList;
    kWeakObj(self);
    [category qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
        kStrongObj(self);
        [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
    }];
}


- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headerView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headerView.height;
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
    MJWeakSelf;
    QYCLA_XZConfessionListVC *category = [[QYCLA_XZConfessionListVC alloc] init];
    category.qyParm_vcType = index;
    category.qyParm_callBackUrl = ^(NSString * _Nonnull qyParm_webUrl) {
        weakSelf.qyParm_urlString = qyParm_webUrl;
    };
    [self addChildViewController:category];
    
    return category;
    
}

- (void)mainTableViewDidScroll:(UIScrollView *)scrollView {
}


- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
    
}

- (NSMutableArray<NSString *> *)titles {
    
    if (!_titles) {
        _titles = [NSMutableArray arrayWithArray:@[@"最热",@"最新"]];
    }
    return _titles;
}

- (QYCLA_XZConfessionHeaderView *)qyParm_headerView {
    
    if (!_qyParm_headerView) {
        MJWeakSelf;
        _qyParm_headerView = [[QYCLA_XZConfessionHeaderView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, CONFESSION_HEIGHT)];
        
        _qyParm_headerView.qyParm_tapListAction = ^(NSInteger index) {
            
            UIViewController *vc;
            if (index == 0) {
                QYCLA_WebBaseController *webVc = [[QYCLA_WebBaseController alloc] init];
                webVc.url = weakSelf.qyParm_urlString;
                vc = webVc;
            } else {
                vc = [[QYCLA_XZMindListVC alloc] init];
            }
            [weakSelf.navigationController pushViewController:vc animated:YES];
            
        };
    }
    return _qyParm_headerView;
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
        _qyParm_categoryView.cellSpacing = kScaleWidth(20);
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(15);
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _qyParm_categoryView.cellWidthIncrement = kScaleWidth(3);
        _qyParm_categoryView.averageCellSpacingEnabled = NO;
        
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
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


- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/rank") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = responseObject[@"d"][@"list"];




        NSMutableArray *arr = [@[] mutableCopy];
        
        [arr addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_MindModel class] json:[list yy_modelToJSONString]]];
        
        self.qyParm_headerView.datas = arr;
        [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
    } showLoading:YES];
}


- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


@end
