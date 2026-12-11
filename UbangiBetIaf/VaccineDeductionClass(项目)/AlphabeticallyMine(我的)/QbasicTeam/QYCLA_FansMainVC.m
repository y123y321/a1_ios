
#import "QYCLA_FansMainVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_FansMyinVC.h"
#import "QYCLA_FansMineVC.h"

@interface QYCLA_FansMainVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSArray *titles;

@end

@implementation QYCLA_FansMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_navTitle = @"粉丝团";
    self.titles = @[@"我加入的",@"我创建的"];
    [self setupUI];
    self.view.backgroundColor = kBackgroundColor;
}

- (void)setupUI {
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    self.qyParm_categoryView.whc_LeftSpace(kMargin16).whc_TopSpace(0).whc_RightSpace(0).whc_Height(43);
    [self.qyParm_listContainerView whc_AutoSize:0 top:49 right:0 bottom:0];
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
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(12);
        _qyParm_categoryView.titleColor = kTitleColor666;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        _qyParm_categoryView.cellWidthIncrement = 15;
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(20);
        qyParm_lineView.indicatorHeight = 3;
        _qyParm_categoryView.indicators = @[qyParm_lineView];

    }
    return _qyParm_categoryView;
}






- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    if (index == 0) {
        QYCLA_FansMyinVC *vc2 = [QYCLA_FansMyinVC new];
        return vc2;
    }else{
        QYCLA_FansMineVC *vc = [QYCLA_FansMineVC new];
        return vc;
    }
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}


@end
