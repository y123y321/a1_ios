
#import "QYCLA_MainOrderVC.h"
#import <JXPagerView.h>
#import <JXCategoryView.h>
#import "QYCLA_XZOrderListBaseVC.h"

#define JXheightForHeaderInSection  kScaleWidth(44)

@interface QYCLA_MainOrderVC ()<JXCategoryViewDelegate,JXPagerViewDelegate>

@property (strong, nonatomic) NSArray *titles;
@property (strong, nonatomic) NSArray *orderStatus;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@end

@implementation QYCLA_MainOrderVC

- (void)viewDidLoad {
    [super viewDidLoad];
}

- (void)setupUI {
    [super setupUI];
    self.gk_navTitle = @"订单记录";
    
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.equalTo(self.view);
        make.height.offset(JXheightForHeaderInSection);
    }];
    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_categoryView.mas_bottom);
        make.left.right.bottom.equalTo(self.view);
    }];
    
}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    QYCLA_XZOrderListBaseVC *vc = [[QYCLA_XZOrderListBaseVC alloc] init];
    vc.pushVC = self;
    vc.order_status = self.orderStatus[index];
    vc.qyParm_urlString = self.qyParm_urlString;
    return vc;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}


- (void)clickSeting {
    [self.navigationController popViewControllerAnimated:true];
}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}



- (JXCategoryTitleView *)qyParm_categoryView {
    
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, JXheightForHeaderInSection)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = kLineColor;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleLabelVerticalOffset = 0;
        _qyParm_categoryView.titleColor = kTitleColor999;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = true;
        _qyParm_categoryView.titleLabelZoomScale = 1.1;
        _qyParm_categoryView.contentEdgeInsetLeft = kMargin16;
        _qyParm_categoryView.contentEdgeInsetRight = kMargin16;
        _qyParm_categoryView.cellSpacing = kScaleWidth(40);
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        
        JXCategoryIndicatorLineView *ffPF_lineView = [[JXCategoryIndicatorLineView alloc] init];
        ffPF_lineView.indicatorColor = kThemeColor;
        ffPF_lineView.indicatorWidth = kScaleWidth(20);
        ffPF_lineView.indicatorHeight = kScaleWidth(2);
        ffPF_lineView.verticalMargin = kScaleWidth(5);
        self.qyParm_categoryView.indicators = @[ffPF_lineView];
     
    }
    return _qyParm_categoryView;
}


- (NSArray *)titles {
    return !self.qyParm_urlString.isNotBlank ? @[@"全部",@"待付款",@"待接单",@"待陪伴",@"陪伴中",@"待确认",@"已结束"] : @[@"全部",@"待接单",@"已接单",@"陪伴中",@"已结束"];
}

- (NSArray *)orderStatus {
    return !self.qyParm_urlString.isNotBlank ? @[@"-1",@"0",@"1",@"2",@"3",@"4",@"5"] : @[@"-1",@"1",@"2",@"3",@"5"];



}

@end
