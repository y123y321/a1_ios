//
//  TFBtwMyRelationViewController.m
//  QYPUCT
//
//  Created by panda on 5/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFBtwMyRelationViewController.h"
#import "TFBtwMySubRelationViewController.h"
#import "JXCategoryView.h"
#import "IntimacyCategoryModel.h"

@interface TFBtwMyRelationViewController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>
@property (nonatomic, strong) NSMutableArray *titles;
@property (nonatomic, strong) NSArray *cateModels;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@end

@implementation TFBtwMyRelationViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.titles = [NSMutableArray array];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.view.backgroundColor = kColor(0x26221F);

    if ([self.user.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.gk_navTitle = @"我的关系";
        self.gk_navRightBarButtonItem= [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(managerClick) titleColor:kWhiteColor titleFont:kGlobelMediumFont(13) title:@"管理"];
    }else{
        self.gk_navTitle = @"Ta的关系";
    }
    
    [self.view addSubview:self.qyParm_categoryView];
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(40));
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
    }];
    
    [self.view addSubview:self.qyParm_listContainerView];
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.top.equalTo(self.qyParm_categoryView.mas_bottom);
        make.bottom.offset(0);
    }];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self requestData];
}
-(void)managerClick{
    
    TFBtwMySubRelationViewController *vc = (TFBtwMySubRelationViewController *)[self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
    [vc reFreshManager];
}
-(void)requestData{
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/user/getIntimacyCategoryList" pamameters:nil qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *arr = [NSArray yy_modelArrayWithClass:[IntimacyCategoryModel class] json:[responseObject[@"d"] yy_modelToJSONString]];
        weakSelf.cateModels = [[NSArray alloc] initWithArray:arr];
        [weakSelf.titles removeAllObjects];
        
        NSInteger index = 0;
        for (IntimacyCategoryModel * model in arr) {
            [weakSelf.titles addObject:model.intimacy_category_name];
            if ([self.intimacy_category_id isEqualToString:model.intimacy_category_id]) {
                index = [arr indexOfObject:model];
            }
        }
        weakSelf.qyParm_categoryView.titles = weakSelf.titles;
        weakSelf.qyParm_categoryView.defaultSelectedIndex = index;
        [weakSelf.qyParm_categoryView reloadData];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
     
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(5, 0, self.view.width -150, kNoStatusNavigationBarHeight)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = [UIColor clearColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0xECC88F);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(15);
        _qyParm_categoryView.titleSelectedFont = kGlobelSemiboldFont(17);
        _qyParm_categoryView.titleColor = kColor(0x504B35);
        
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;
        _qyParm_categoryView.titleLabelStrokeWidthEnabled = NO;
        _qyParm_categoryView.selectedAnimationEnabled = YES;
        _qyParm_categoryView.cellWidthZoomEnabled = YES;
        _qyParm_categoryView.cellWidthZoomScale = 1.2;
        _qyParm_categoryView.averageCellSpacingEnabled = NO;
        
        _qyParm_categoryView.cellSpacing = kScaleWidth(28);
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(20);
        
        JXCategoryIndicatorLineView *lineView = [[JXCategoryIndicatorLineView alloc] init];
        lineView.indicatorColor =  kColor(0xECC890);
        lineView.indicatorWidth = JXCategoryViewAutomaticDimension;
        lineView.lineStyle = JXCategoryIndicatorLineStyle_Lengthen;
        lineView.verticalMargin = kScaleWidth(4);
        lineView.indicatorWidth = kScaleWidth(17);
        _qyParm_categoryView.indicators = @[lineView];
    }
    return _qyParm_categoryView;
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    TFBtwMySubRelationViewController *vc = [[TFBtwMySubRelationViewController alloc] init];
    IntimacyCategoryModel * model= [self.cateModels ls_objectAtIndex:index];
    vc.cateModel = model;
    vc.user = self.user;
    return vc;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}


@end
