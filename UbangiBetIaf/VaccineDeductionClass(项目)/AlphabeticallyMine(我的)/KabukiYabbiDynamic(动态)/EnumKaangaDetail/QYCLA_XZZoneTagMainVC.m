
#import "QYCLA_XZZoneTagMainVC.h"
#import "JXCategoryView.h"
#import "JXPagerView.h"
#import "QYCLA_HNZoneCategoryController.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZZoneTagHeaderView.h"
#import "QYCLA_HNPublishZoneController.h"

@interface QYCLA_XZZoneTagMainVC ()<JXCategoryViewDelegate,JXPagerViewDelegate>

@property (nonatomic, strong) QYCLA_XZZoneTagHeaderView *qyParm_headerView;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;

@end

@implementation QYCLA_XZZoneTagMainVC

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("find_hot_topic");

}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    [self initUI];
    
    [self initData];
}

- (void)initUI {
    
    self.qyParm_headerView = [[QYCLA_XZZoneTagHeaderView alloc] init];
    
    self.qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    self.qyParm_pagingView.pinSectionHeaderVerticalOffset = kNavigationBarHeight + 20;
    self.qyParm_pagingView.listContainerView.backgroundColor = [UIColor whiteColor];
    self.qyParm_pagingView.backgroundColor = [UIColor whiteColor];
    [self.view addSubview:self.qyParm_pagingView];
    
    [self.qyParm_pagingView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    MJWeakSelf;
    self.qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        QYCLA_HNZoneCategoryController *category = (QYCLA_HNZoneCategoryController *)weakSelf.qyParm_pagingView.currentList;
        [category qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
             [weakSelf.qyParm_pagingView.mainTableView.mj_header endRefreshing];
         }];
    }];
    
    self.gk_backStyle = GKNavigationBarBackStyleWhite;


    
    UIButton *submitBtn = [[UIButton alloc] init];
    [submitBtn setBackgroundImage:[UIImage imageNamed:kHMD("icon_button")] forState:(UIControlStateNormal)];

    [submitBtn setTitle:@"参与话题" forState:(UIControlStateNormal)];
    submitBtn.titleLabel.font = kGlobelRegularFont(14);
    submitBtn.contentEdgeInsets = UIEdgeInsetsMake(0,0,13, 0);
    [self.view addSubview:submitBtn];
    [submitBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        
        QYCLA_HNPublishZoneController *publish = [[QYCLA_HNPublishZoneController alloc] init];
        publish.qyParm_tags = weakSelf.qyParm_headerView.model.short_posts_tag_text;
        [self.navigationController pushViewController:publish animated:YES];
        
    }];
    
    [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.offset(-(kSafeAreaBottomHeight + 30));
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_categoryView selectItemAtIndex:1];
    });
}

- (void)back {
    [self.navigationController popViewControllerAnimated:true];
}

- (void)initData {
    
    MJWeakSelf;
    [QYCLA_TagViewModel GetTagDetailWithID:self.qyParm_tag_id qySucHandler:^(XZTagModel * _Nonnull qyParm_tagModel) {
        weakSelf.qyParm_headerView.model = qyParm_tagModel;
    }];
}


- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headerView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return 220;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 55;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.titles.count;
}

- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    QYCLA_HNZoneCategoryController *category = [[QYCLA_HNZoneCategoryController alloc] init];
    category.position = index == 0 ? kHMD("selection") : @"time";

    category.qyParm_tag_id = self.qyParm_tag_id;
    category.view.backgroundColor = [UIColor whiteColor];
    [self addChildViewController:category];
    return category;
}

- (void)mainTableViewDidScroll:(UIScrollView *)scrollView {
    CGFloat offsetY = scrollView.contentOffset.y;
    if (offsetY > kNavigationBarHeight) {
        [self.qyParm_headerView hide];
    } else {
        [self.qyParm_headerView show];
    }
}


- (JXCategoryTitleView *)qyParm_categoryView {
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] init];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = [UIColor whiteColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0x2b273a);
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleLabelVerticalOffset = 0;
        _qyParm_categoryView.titleColor = kRGBColor(0xacacac, 1);
        _qyParm_categoryView.titleColorGradientEnabled = YES;
//        _qyParm_categoryView.averageCellSpacingEnabled = false;
        _qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
        
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(14);
        qyParm_lineView.indicatorHeight = kScaleWidth(3);
        qyParm_lineView.verticalMargin = kScaleWidth(10);
        self.qyParm_categoryView.indicators = @[qyParm_lineView];
        [self.view addSubview:_qyParm_categoryView];
    }
    return _qyParm_categoryView;
}

- (NSArray *)titles{
    return @[@"热门", @"最新"];
}



@end
