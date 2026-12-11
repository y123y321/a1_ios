
#import "QYCLA_SearchBaseController.h"
#import "QYCLA_SearchNavigationBar.h"

#import "QYCLA_SearchRoomController.h"
#import "QYCLA_SearchUserController.h"

#import "QYCLA_SearchTool.h"
#import "QYCLA_VoiceRoomTool.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"



@interface QYCLA_SearchBaseController ()<UIScrollViewDelegate, JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>


@property (nonatomic, weak) QYCLA_SearchNavigationBar *searchBar;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSMutableArray *vcArray;
@end

@implementation QYCLA_SearchBaseController

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("first_page_search");

}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.view.backgroundColor = kBackgroundColor;
    self.vcArray = [NSMutableArray array];
    [self wt_setUpView];
    
}

- (void)wt_setUpView {
    
    QYCLA_SearchNavigationBar *searchBar = [[QYCLA_SearchNavigationBar alloc] init];
    searchBar.frame = CGRectMake(0, 0, kWidth - kScaleWidth(120), kScaleWidth(44));
    [self.view addSubview:searchBar];
    self.searchBar = searchBar;
    [self.searchBar qyFunc_updatePlaceHolder:@"请输入要搜索的内容"];
    [searchBar.qyParm_searchButton removeAllTargets];
    [searchBar.qyParm_searchButton addTarget:self action:@selector(touchSearch) forControlEvents:UIControlEventTouchUpInside];
    [searchBar.qyParm_searchButton setTitle:@"搜索" forState:UIControlStateNormal];
    [searchBar.qyParm_searchButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    
    
    [self.gk_navigationBar addSubview:self.searchBar];
    [self.searchBar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.right.offset(0);
        make.left.offset(kScaleWidth(40));
        make.height.offset(44);
    }];
    
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(44));
    }];
    
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_categoryView.mas_bottom);
        make.left.right.bottom.offset(0);
    }];
    
    QYCLA_SearchUserController *userVC = [QYCLA_SearchUserController new];
    [userVC refreshSearchBar:self.searchBar];
    QYCLA_SearchRoomController *roomVC = [QYCLA_SearchRoomController new];

    [self.vcArray addObject:userVC];
    [self.vcArray addObject:roomVC];

}


- (void)touchSearch {
    [self.searchBar.qyParm_searchTF resignFirstResponder];
    
    if (self.qyParm_categoryView.selectedIndex == 0) {
        
        QYCLA_SearchUserController * vc = (QYCLA_SearchUserController *)[self.vcArray ls_objectAtIndex:self.qyParm_categoryView.selectedIndex];
        [vc refreshSearchBar:self.searchBar];
        [vc qyFunc_searchWithSearchString:self.searchBar.qyParm_searchTF.text];
    }else{
        QYCLA_SearchRoomController * vc = (QYCLA_SearchRoomController *)[self.vcArray ls_objectAtIndex:self.qyParm_categoryView.selectedIndex];
        [vc refreshSearchBar:self.searchBar];
        [vc qyFunc_searchWithSearchString:self.searchBar.qyParm_searchTF.text];
    }
    
}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    if (index == 0) {
        QYCLA_SearchUserController *vc = [self.vcArray ls_objectAtIndex:index];
        return vc;
    }
    QYCLA_SearchRoomController *vc = [self.vcArray ls_objectAtIndex:index];
    return vc;
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    self.searchBar.qyParm_searchTF.text = @"";
    if (self.qyParm_categoryView.selectedIndex == 0) {
        QYCLA_SearchUserController * vc = (QYCLA_SearchUserController *)[self.vcArray ls_objectAtIndex:index];
        [vc refreshSearchBar:self.searchBar];
    }else{
        QYCLA_SearchRoomController * vc = (QYCLA_SearchRoomController *)[self.vcArray ls_objectAtIndex:index];
        [vc refreshSearchBar:self.searchBar];
    }
}
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return 2;
}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}

- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth - 120, 44)];
        _qyParm_categoryView.titles = @[@"找用户",@"找房间"];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleColor = kTitleColor999;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;

        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(16);
        qyParm_lineView.indicatorHeight = 3;
        _qyParm_categoryView.indicators = @[qyParm_lineView];

    }
    return _qyParm_categoryView;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
}

@end
