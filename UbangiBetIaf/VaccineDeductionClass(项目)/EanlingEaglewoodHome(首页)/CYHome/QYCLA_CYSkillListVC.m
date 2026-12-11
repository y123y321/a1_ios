//
//  QYCLA_CYSkillListVC.m
//  QYPUCT
//
//  Created by xgy on 21/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_CYSkillListVC.h"
#import "WHC_AutoLayout.h"
#import "JXCategoryTitleView.h"
#import "WSkillHomeModel.h"
#import "WHome3ViewModel.h"
#import "QYCLA_CYSkillListSubVC.h"
#import "JXCategoryTitleBackgroundView.h"

@interface QYCLA_CYSkillListVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleBackgroundView *qyParm_categoryView;
@property (nonatomic, strong) NSMutableArray *listArray;
@end

@implementation QYCLA_CYSkillListVC


- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.listArray = [NSMutableArray array];

    
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    
    YYCache *cache = [YYCache cacheWithName:kAppCache];
    if ([cache containsObjectForKey:kHomeKaiHeiTabCache]) {
        self.listArray = (NSMutableArray *)[cache objectForKey:kHomeKaiHeiTabCache];
        [self changeColorForArray];
    }
    
    self.qyParm_categoryView.whc_LeftSpace(0).whc_TopSpace(kScaleWidth(12)).whc_RightSpace(0).whc_Height(kScaleWidth(36));
    self.qyParm_listContainerView.whc_TopSpaceToView(0, self.qyParm_categoryView).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    [self qyFunc_getCategory];

}


- (void)qyFunc_getCategory {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:qyParm_MCOTechnicianSkillAll pamameters:@{@"category":@"default"} qySucHandler:^(id  _Nonnull responseObject) {

        [weakSelf.listArray removeAllObjects];

        WSkillHomeCategoryModel * model =  [[WSkillHomeCategoryModel alloc] init];
        model.skill_name = @"热门";
        model.skill_id = @"0";
        [weakSelf.listArray addObject:model];
        
        NSDictionary *d = [responseObject valueForKey:@"d"];
        NSArray *arr = [NSArray yy_modelArrayWithClass:[WSkillHomeCategoryModel class] json:[[d valueForKey:@"list"] yy_modelToJSONString]];
        [weakSelf.listArray addObjectsFromArray:arr];
        
        [weakSelf changeColorForArray];
        
        
        YYCache *cache = [YYCache cacheWithName:kAppCache];
        if ([cache containsObjectForKey:kHomeKaiHeiTabCache]) {
            [cache removeObjectForKey:kHomeKaiHeiTabCache];
        }
        [cache setObject:weakSelf.listArray forKey:kHomeKaiHeiTabCache];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}
-(void)changeColorForArray{
    
    NSMutableArray *titlesArr = [NSMutableArray array];
    for (int i = 0; i< self.listArray.count; i++) {
        WSkillHomeCategoryModel *model = self.listArray[i];
        [titlesArr addObject:model.skill_name];
    }
    self.qyParm_categoryView.titles = titlesArr;
    [self.qyParm_categoryView reloadData];

}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleBackgroundView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleBackgroundView alloc] initWithFrame:CGRectZero];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kWhiteColor;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(13);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(13);
        _qyParm_categoryView.titleColor = kWhiteColor;
        _qyParm_categoryView.cellWidthIncrement = 0;
        _qyParm_categoryView.cellSpacing = kScaleWidth(6);
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(12);
        _qyParm_categoryView.cellWidth = kScaleWidth(73);

        
        _qyParm_categoryView.backgroundWidth = kScaleWidth(73);
        _qyParm_categoryView.backgroundHeight = kScaleWidth(30);

        _qyParm_categoryView.normalBackgroundImage = [UIImage imageNamed:@"home_cell_bg"];;
        _qyParm_categoryView.selectedBackgroundImage = [UIImage imageNamed:@"home_cell_selete_bg"];
    }
    return _qyParm_categoryView;
}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    QYCLA_CYSkillListSubVC *vc = [QYCLA_CYSkillListSubVC new];
    WSkillHomeCategoryModel * model = [self.listArray ls_objectAtIndex:index];
    vc.skill_id = model.skill_id;
    
    return vc;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.listArray.count;
}




@end

