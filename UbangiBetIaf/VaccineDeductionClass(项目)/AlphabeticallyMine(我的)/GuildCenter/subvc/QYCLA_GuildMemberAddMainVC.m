
#import "QYCLA_GuildMemberAddMainVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GuildMemberAddSubVC.h"

@interface QYCLA_GuildMemberAddMainVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSArray *titles;


@end

@implementation QYCLA_GuildMemberAddMainVC

- (void)viewDidLoad {
    [super viewDidLoad];


    self.titles = @[@"申请加入",@"退出记录"];
    self.gk_navTitleView = self.qyParm_categoryView;
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    self.qyParm_listContainerView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpace(kNavigationBarHeight);
}


- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth - 130, 44)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleColor = kTitleColor666;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;

        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(14);
        qyParm_lineView.indicatorHeight = 3;
        _qyParm_categoryView.indicators = @[qyParm_lineView];

    }
    return _qyParm_categoryView;
}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    QYCLA_GuildMemberAddSubVC *vc2 = [QYCLA_GuildMemberAddSubVC new];
    vc2.isLeft = index == 0;
    return vc2;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}


@end
