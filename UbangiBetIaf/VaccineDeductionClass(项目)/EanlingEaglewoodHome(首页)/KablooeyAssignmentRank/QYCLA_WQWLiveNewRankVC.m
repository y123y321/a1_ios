
#import "QYCLA_WQWLiveNewRankVC.h"
#import "WHC_AutoLayout.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "QYCLA_WQWRankNewSubVC.h"
#import "QYCLA_CustomButton.h"


@interface QYCLA_WQWLiveNewRankVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSArray *titles;


@property (nonatomic, strong) UILabel *leftLab;

@end

@implementation QYCLA_WQWLiveNewRankVC
- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("hothat_hotchat_list");
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.titles = @[@"热聊周榜",@"热聊月榜"];

    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_navTitleView = self.qyParm_categoryView;
    
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    self.qyParm_listContainerView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpace(0);
    
//   self.gk_navRightBarButtonItem= [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(touchRule) titleColor:kWhiteColor titleFont:kGlobelRegularFont(12) title:@"奖励说明"];
}



- (void)qyFunc_pushLast {
    QYCLA_WQWLiveNewRankVC *vc = [QYCLA_WQWLiveNewRankVC new];
    vc.isLast = true;
    [self.navigationController pushViewController:vc animated:true];
}

- (void)touchRule {
    QYCLA_WQWRankNewSubVC *vc = [self.qyParm_listContainerView.validListDict objectForKey:@(0)];
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC: vc.ruleUrl];

}


- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 44)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = [UIColor whiteColor];
        _qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleColor = kRGBColor(0xffffff, 0.7);
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _qyParm_categoryView.cellWidthIncrement = 10;

        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = [UIColor whiteColor];
        qyParm_lineView.indicatorWidth = kScaleWidth(14);
        qyParm_lineView.indicatorHeight = 3;
        _qyParm_categoryView.indicators = @[qyParm_lineView];

    }
    return _qyParm_categoryView;
}




- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
}

- (void)clickRight {
    

}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    QYCLA_WQWRankNewSubVC *vc2 = [QYCLA_WQWRankNewSubVC new];
    vc2.qyParm_index = index;
    vc2.isLast = self.isLast;
    return vc2;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}




@end
