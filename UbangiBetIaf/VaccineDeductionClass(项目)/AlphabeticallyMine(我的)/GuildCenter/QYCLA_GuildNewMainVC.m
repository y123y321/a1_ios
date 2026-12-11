//
//  QYCLA_GuildNewMainVC.m
//  QYPUCT
//
//  Created by xgy on 30/11/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_GuildNewMainVC.h"
#import "QYCLA_GuildMainVC.h"
#import "QYCLA_GuildDetailVC.h"

#import <JXCategoryView.h>


@interface QYCLA_GuildNewMainVC ()<JXCategoryViewDelegate>

@property (strong, nonatomic) NSArray *titles;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@end

@implementation QYCLA_GuildNewMainVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = UIColor.whiteColor;
    self.gk_navTitle = @"公会排行榜";
    [self.view addSubview:self.qyParm_listContainerView];
    [self.view addSubview:self.qyParm_categoryView];
    
 
    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
    
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(45) + kNavigationBarHeight );
        make.left.right.equalTo(self.view);
        make.height.offset(50);
    }];
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id.isNotBlank && ![[QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id isEqualToString:@"0"]){

        
        UIBarButtonItem *edit = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_pushMy)   titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"我的公会"];
        self.gk_navRightBarButtonItems = @[edit];
    }
    
    UIButton *search = [UIButton new];
    [search setBackgroundImage:kIMAGEMake(@"guild_search") forState:UIControlStateNormal];
    [search addTarget:self action:@selector(pushSearch) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:search];
    [search mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kMargin16);
        make.top.offset(kScaleWidth(10) + kNavigationBarHeight);
    }];

}

- (void)pushSearch {
    QYCLA_GuildMainVC *vc = [[QYCLA_GuildMainVC alloc] init];
    vc.isSearch = true;
    [self.navigationController pushViewController:vc animated:true];
}
- (void)qyFunc_pushMy {
    QYCLA_GuildDetailVC *vc = [QYCLA_GuildDetailVC new];
    [self.navigationController pushViewController:vc animated:true];
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    QYCLA_GuildMainVC *vc = [[QYCLA_GuildMainVC alloc] init];
    vc.index = index;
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
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, 50)];
        _qyParm_categoryView.titles = self.titles;
//        _qyParm_categoryView.backgroundColor = kLineColor;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0xFFA109);
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(18);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(18);
        _qyParm_categoryView.titleColor = UIColor.whiteColor;
        _qyParm_categoryView.titleLabelVerticalOffset = 0;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = true;
        _qyParm_categoryView.titleLabelZoomScale = 1.1;
//        _qyParm_categoryView.contentEdgeInsetLeft = kMargin16;
//        _qyParm_categoryView.contentEdgeInsetRight = kMargin16;
//        _qyParm_categoryView.cellSpacing = kScaleWidth(40);
//        _qyParm_categoryView.averageCellSpacingEnabled = false;
        
//        JXCategoryIndicatorLineView *ffPF_lineView = [[JXCategoryIndicatorLineView alloc] init];
//        ffPF_lineView.indicatorColor = kThemeColor;
//        ffPF_lineView.indicatorWidth = kScaleWidth(20);
//        ffPF_lineView.indicatorHeight = kScaleWidth(2);
//        ffPF_lineView.verticalMargin = kScaleWidth(5);
//        self.qyParm_categoryView.indicators = @[ffPF_lineView];
     
    }
    return _qyParm_categoryView;
}


- (NSArray *)titles {
    return @[@"本月榜",@"本周榜"];
}



/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
