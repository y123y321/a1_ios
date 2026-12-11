
#import "QYCLA_GradeMainVC.h"
#import "WHome3ViewModel.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "JXCategoryListContainerView.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_GradeBaseListVC.h"

@interface QYCLA_GradeMainVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray *titles;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;


@end

@implementation QYCLA_GradeMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initDataSource];
}


- (void)setupUI {
    [super setupUI];
    
    [self.view addSubview:self.qyParm_listContainerView];

    self.gk_navLeftBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:self.qyParm_categoryView];
    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    
    
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.mas_equalTo(kNavigationBarHeight);
    }];

}

- (void)initDataSource {
    
    [WHome3ViewModel getPriceDataSuccessHandler:^(id  _Nonnull result) {
        NSArray *arr = result[@"d"][@"list"];



        XZTechnicianUserLevelModel *userLevel = [XZTechnicianUserLevelModel yy_modelWithDictionary:result[@"d"][kHMD("user_level")]];



        arr = [NSArray yy_modelArrayWithClass:[XZTechnicianUserLevelModel class] json:arr.yy_modelToJSONString];
        [self.dataSource addObjectsFromArray:arr];
        
        NSMutableArray *titles = @[].mutableCopy;
        [self.dataSource enumerateObjectsUsingBlock:^(XZTechnicianUserLevelModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            [titles addObject:obj.technician_level_name];
            obj.technician_user_exp = userLevel.technician_user_exp;
            obj.technician_user_level = userLevel.technician_user_level;
        }];
        self.titles = titles.copy;
        self.qyParm_categoryView.titles = self.titles;
        [self.qyParm_categoryView reloadData];
    }];
    
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    QYCLA_GradeBaseListVC *vc = [QYCLA_GradeBaseListVC new];
    vc.headerModel = self.dataSource[index];
    vc.datas = self.dataSource;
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
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(20);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleColor = kTitleColor999;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = true;
        _qyParm_categoryView.titleLabelZoomScale = 1.4;
        _qyParm_categoryView.cellSpacing = kMargin16;

        
        UIButton *backBtn = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(34), kScaleWidth(44))];
        MJWeakSelf;
        [backBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            [weakSelf.navigationController popViewControllerAnimated:true];
        }];
        [backBtn setImage:[UIImage backNavBlack] forState:(UIControlStateNormal)];

        [_qyParm_categoryView addSubview:backBtn];
        
    }
    return _qyParm_categoryView;
}


@end
