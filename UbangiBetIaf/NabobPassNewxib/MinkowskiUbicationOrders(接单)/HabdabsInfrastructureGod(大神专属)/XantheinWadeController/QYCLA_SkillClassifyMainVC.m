
#import "QYCLA_SkillClassifyMainVC.h"
#import <JXPagerView.h>
#import <JXCategoryView.h>

#import "QYCLA_BaseWebVC.h"
#import "QYCLA_XZSkillManagementVC.h"
#import "QYCLA_XZEditTextVC.h"
#import "WSkillHomeModel.h"


#define JXheightForHeaderInSection  kScaleWidth(44)

@interface QYCLA_SkillClassifyMainVC ()<JXCategoryViewDelegate,JXPagerViewDelegate>
@property (strong, nonatomic) NSMutableArray *vcArray;
@property (strong, nonatomic) NSMutableArray *titles;
@property (strong, nonatomic) NSArray *orderStatus;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@end

@implementation QYCLA_SkillClassifyMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    
}

- (void)setupUI {
    
    [super setupUI];
    
//    self.gk_navTitle = self.model.skill_name;
    
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.offset(JXheightForHeaderInSection);
    }];
    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_categoryView.mas_bottom);
        make.left.right.bottom.equalTo(self.view);
    }];
    
}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    return self.vcArray[index];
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

- (NSMutableArray *)titles{
    if (!_titles) {
        _titles = @[@"项目学习",@"项目价格",@"项目资料"].mutableCopy;
    }
    return _titles;
}
- (NSMutableArray *)vcArray{
    if (!_vcArray) {
        QYCLA_BaseWebVC *vc1 = [[QYCLA_BaseWebVC alloc] init];
        vc1.model = self.model;
    
        QYCLA_XZSkillManagementVC *vc2 = [[QYCLA_XZSkillManagementVC alloc] init];
        vc2.firstTechnician_id = self.model.technician_id;

        QYCLA_XZEditTextVC *vc3 = [[QYCLA_XZEditTextVC alloc] init];
            vc3.qyParm_skill_Id = self.model.technician_id;

        _vcArray = @[vc1,vc2,vc3].mutableCopy;
    }
    return _vcArray;
}

- (void)setModel:(WSkillHomeCategoryModel *)model{
    _model = model;
    if ([model.is_heartbeat_skill isEqualToString:@"Y"]) {
        [self.titles removeObjectAtIndex:1];
        [self.vcArray removeObjectAtIndex:1];
    }
}


@end
