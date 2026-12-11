
#import "QYCLA_BaseLevelMainVC.h"
#import "QYCLA_LevelListVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "JXCategoryListContainerView.h"


@interface QYCLA_BaseLevelMainVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray *titles;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@end

@implementation QYCLA_BaseLevelMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
}


- (void)setupUI {
    [super setupUI];
    
    [self.view addSubview:self.qyParm_listContainerView];

    self.gk_navTitleView = self.qyParm_categoryView;
    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
    }];
    
}

-(NSArray *)titles {
    return @[@"魅力等级",@"财富等级"];
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    QYCLA_LevelListVC *vc = [QYCLA_LevelListVC new];
    vc.type = index;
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
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth*0.5, 55)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(20);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleColor = kTitleColor999;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = true;
        _qyParm_categoryView.titleLabelZoomScale = 1.4;
        _qyParm_categoryView.cellSpacing = kScaleWidth(26);

        

        
    }
    return _qyParm_categoryView;
}




@end

