
#import "QYCLA_TitleOfNobilityMainVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "JXCategoryListContainerView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_TitleOfNobilityDetailVC.h"
#import "QYCLA_TitleOfNobilityBaseModel.h"

@interface QYCLA_TitleOfNobilityMainVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate,JXCategoryListContentViewDelegate>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray *titles;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@property (nonatomic, strong) YZETitleOfNobilityMainModel *dataModel;

@end

@implementation QYCLA_TitleOfNobilityMainVC

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.titles = @[];
    [self setupView];
    [self getProfileData];

}

- (void)getProfileData {
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/nobility") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        kStrongObj(self);
        NSDictionary *data = [responseObject valueForKey:@"d"];
        self.dataModel = [YZETitleOfNobilityMainModel yy_modelWithJSON:[data yy_modelToJSONString]];
    
        NSMutableArray *tArr = [NSMutableArray array];
        for (YZETitleOfNobilityDetailModel *model in self.dataModel.list) {
            [tArr addObject:model.nobility_name];
        }
        self.titles = tArr;
        self.qyParm_categoryView.titles = self.titles;
        [self.qyParm_categoryView reloadData];
        [self.dataModel.list enumerateObjectsUsingBlock:^(YZETitleOfNobilityDetailModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if ([self.dataModel.current_nobility_level isEqualToString:obj.nobility_level]) {
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.05 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    self.qyParm_categoryView.defaultSelectedIndex = idx;
                });
                return;
            }
        }];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)setupView {
    [self.view addSubview:self.qyParm_listContainerView];
    [self.view addSubview: self.qyParm_categoryView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    
    self.qyParm_categoryView.whc_TopSpace(kNavigationBarHeight).whc_RightSpace(0).whc_LeftSpace(0).whc_Height(55);
    self.qyParm_listContainerView.whc_TopSpace(kNavigationBarHeight+55).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    
    UIView *footView = [UIView new];
    [self.view addSubview:footView];
    footView.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(75));
    
}


- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}
- (void)bangzhu {
    if (!self.dataModel.rule_href.isNotBlank) {
        return;
    }
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:self.dataModel.rule_href];

}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    QYCLA_TitleOfNobilityDetailVC *vc = [QYCLA_TitleOfNobilityDetailVC new];
    [vc setDataModel:self.dataModel.list[index]];
    [vc setQyParm_userNobilityModel:self.dataModel];
    return vc;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}





- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}

- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 55)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0xFDDFBD);
        _qyParm_categoryView.titleSelectedFont = kGlobelRegularFont(16);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(16);
        _qyParm_categoryView.titleColor = kColor(0x938777);
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        
        _qyParm_categoryView.cellSpacing = kScaleWidth(20);

        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kColor(0xFDDFBD);
        qyParm_lineView.indicatorWidth = kScaleWidth(16);
        qyParm_lineView.indicatorHeight = kScaleWidth(3);
        qyParm_lineView.verticalMargin = 5;
        _qyParm_categoryView.indicators = @[qyParm_lineView];
    }
    return _qyParm_categoryView;
}










@end
