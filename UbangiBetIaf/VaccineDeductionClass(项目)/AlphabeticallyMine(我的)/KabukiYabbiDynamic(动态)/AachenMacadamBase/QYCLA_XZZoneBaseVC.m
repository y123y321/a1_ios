
#import "QYCLA_XZZoneBaseVC.h"
#import <JXPagerView.h>
#import <JXCategoryView.h>
#import "QYCLA_HNZoneCategoryController.h"
#import "QYCLA_XZZoneCategoryTopicVC.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_HNPublishZoneController.h"

#define CONFESSION_HEIGHT kScaleWidth(100)
#define JXheightForHeaderInSection  kScaleWidth(55)

@interface QYCLA_XZZoneBaseVC ()<JXPagerViewDelegate, JXCategoryViewDelegate>

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray <NSString *> *titles;

@property (nonatomic, strong) NSMutableArray <UIViewController *> *qyParm_xzchildViewControllers;

@property (nonatomic, weak) UIButton *qyParm_dynamicAddButton;
@end

@implementation QYCLA_XZZoneBaseVC

- (JXPagerView *)qyParm_pagingView{
    if (!_qyParm_pagingView) {
        _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
        _qyParm_pagingView.backgroundColor = [UIColor whiteColor];

    }
    return _qyParm_pagingView;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    [self hn_setupChildViewControllers];
    
    self.gk_navTitle = @"动态广场";
   
    self.qyParm_pagingView.frame = CGRectMake(0, kNavigationBarHeight, self.view.width, self.view.height - kNavigationBarHeight);
    [self.view addSubview:self.qyParm_pagingView];
    
    MJWeakSelf;
    _qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        QYCLA_HNZoneCategoryController *category = (QYCLA_HNZoneCategoryController *)weakSelf.qyParm_pagingView.currentList;
        [category qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
            [weakSelf.qyParm_pagingView.mainTableView.mj_header endRefreshing];
        }];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("PUSH-1") toHandler:^(NSDictionary *routerParameters) { 

        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
        vc.qyParm_tag_id = [userInfo objectForKey:kHMD("tag_id")];

        [weakSelf.navigationController pushViewController:vc animated:true];
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("PUSH-2") toHandler:^(NSDictionary *routerParameters) {

        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
        vc.qyParm_tag_id = [userInfo objectForKey:kHMD("tag_id")];

        [weakSelf.navigationController pushViewController:vc animated:true];
    }];
    
    
    [self hn_setUpNavigationBar];
}

- (void)hn_setupChildViewControllers {
    
    NSArray *positions = @[@"time",kHMD("selection"),kHMD("follow")];


    for (NSInteger i = 0; i < 3; i++) {
        QYCLA_HNZoneCategoryController *vc = [[QYCLA_HNZoneCategoryController alloc] init];
        if (i == 0) {
            vc = [[QYCLA_XZZoneCategoryTopicVC alloc] init];
            
        }
        vc.position = positions[i];
        [self.qyParm_xzchildViewControllers addObject:vc];
    }
}

- (void)hn_setUpNavigationBar {

    UIButton *qyParm_dynamicAddButton = [[UIButton alloc] init];
    [qyParm_dynamicAddButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("icon_dynamic")] forState:UIControlStateNormal];

    [qyParm_dynamicAddButton addTarget:self action:@selector(hn_publish) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_dynamicAddButton];
    self.qyParm_dynamicAddButton = qyParm_dynamicAddButton;
    
    [self.qyParm_dynamicAddButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kMargin15);
        make.centerY.equalTo(self.view).multipliedBy(1.6);
    }];
}



- (void)hn_publish {
      
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneReleaseNews]) {
        return;
    }
    [self qyFunc_didTouchToPublishNormal];
}


- (void)qyFunc_didTouchToPublishNormal {
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/checkRule") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

          
        QYCLA_HNPublishZoneController *publish = [[QYCLA_HNPublishZoneController alloc] init];
        [self.navigationController pushViewController:publish animated:YES];
        kWeakObj(self);
        publish.qyParm_publishSuccessHandler = ^{
            kStrongObj(self);
            
            [self qyFunc_publishSuccess];
            
        };
    
       } otherCodeHandler:^(id  _Nonnull responseObject) {
           
       
       } qyFiaHandler:^(NSError * _Nonnull error) {
           
       } qyParm_endRefresh:^{
           
       } showLoading:YES];
    
    
}

- (void)qyFunc_publishSuccess {
    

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
    return self.qyParm_xzchildViewControllers[index];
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
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        _qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
        self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = [UIColor whiteColor];
        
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
- (void)setQyParm_defaultIndex:(NSInteger)qyParm_defaultIndex{
    _qyParm_defaultIndex = qyParm_defaultIndex;
    self.qyParm_categoryView.defaultSelectedIndex = qyParm_defaultIndex;
    self.qyParm_pagingView.defaultSelectedIndex = qyParm_defaultIndex;
}
- (NSArray<NSString *> *)titles {
    return @[@"最新",@"热门",@"关注"];
}

- (NSMutableArray<UIViewController *> *)qyParm_xzchildViewControllers {
    if (!_qyParm_xzchildViewControllers) {
        _qyParm_xzchildViewControllers = @[].mutableCopy;
    }
    return _qyParm_xzchildViewControllers;
}

- (void)dealloc {
    
}
@end
