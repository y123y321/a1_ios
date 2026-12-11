
#import "QYCLA_SkillDetailSubVC.h"
#import "WHC_AutoLayout.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "QYCLA_SkillSubVC.h"
#import "WSkillHomeModel.h"

@interface QYCLA_SkillDetailSubVC ()<JXPagerViewDelegate,JXCategoryViewDelegate>
@property(nonatomic, strong) UIView *qyParm_headView;


@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) JXCategoryTitleView *categoryView;

@property(nonatomic, strong) UIButton *qyParm_leftBtn;

@property(nonatomic, strong) QYCLA_SkillSubVC *qyParm_subVC;
@end

@implementation QYCLA_SkillDetailSubVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle =UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

    
    self.view.backgroundColor = [UIColor whiteColor];
    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    _qyParm_pagingView.backgroundColor = [UIColor clearColor];
    _qyParm_pagingView.mainTableView.backgroundColor = [UIColor clearColor];
    [self.view addSubview:self.qyParm_pagingView];
    [_qyParm_pagingView whc_AutoSize:0 top:0 right:0 bottom:0];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = [UIColor clearColor];
    kWeakObj(self);
    _qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        QYCLA_SkillSubVC *category = [self.qyParm_pagingView.validListDict objectForKey:@(self.categoryView.selectedIndex)];
        [category qyFunc_getData];
    }];

}
- (void)setQyParm_skillModel:(WSkillHomeCategoryModel *)qyParm_skillModel{
    _qyParm_skillModel = qyParm_skillModel;
    self.view.backgroundColor = [UIColor colorWithHexString:qyParm_skillModel.skill_detail_bg_color];
    self.qyParm_subVC.view.backgroundColor = [UIColor colorWithHexString:qyParm_skillModel.skill_detail_bg_color];;
    if (!self.qyParm_subVC.skill_id.isNotBlank) {
        self.qyParm_subVC.skill_id = self.skill_id;
    }

    [self qyParm_headView];
    
    self.qyParm_titleLab.text = qyParm_skillModel.skill_name;
    UILabel *lab = [self.categoryView viewWithTag:999];
    lab.text = qyParm_skillModel.skill_name;
    self.qyParm_contentLab.text = qyParm_skillModel.skill_text_detail;
    [self.qyParm_contentImg qyFunc_setImageWithUrl:qyParm_skillModel.skill_detail_img];
    
    UIButton *but = self.gk_navLeftBarButtonItem.customView;
    if ([qyParm_skillModel.skill_text_color isEqualToString:@"1"]) {
        [self.qyParm_titleLab setTextColor:kTitleColor222];
        [self.qyParm_contentLab setTextColor:kTitleColor222];
        [lab setTextColor:kTitleColor222];
        [but setImage:[UIImage backNavBlack] forState:UIControlStateNormal];

    }else{
        [self.qyParm_titleLab setTextColor:kWhiteColor];
        [self.qyParm_contentLab setTextColor:kWhiteColor];
        [lab setTextColor:kWhiteColor];
        [but setImage:[QYCLA_Image qyFunc_imageNamed:@"navigationbar_back_white"] forState:UIControlStateNormal];

    }
    
}



- (UIView *)qyParm_headView{
    if (!_qyParm_headView) {
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(168 + 28))];
        
        UIImageView *img = [UIImageView new];
        self.qyParm_contentImg = img;
        [view addSubview:img];

        UILabel *lab = [UILabel new];
        lab.textColor = kTitleColor999;
        lab.font = kGlobelMediumFont(22);
        lab.text = @"技能";
        [view addSubview:lab];
        
        self.qyParm_titleLab = lab;
        UILabel *lab2 = [UILabel new];
        lab2.textColor = kTitleColor999;
        lab2.font = kGlobelRegularFont(12);
        lab2.text = @"";



        lab2.numberOfLines = 0;
        [view addSubview:lab2];
        self.qyParm_contentLab = lab2;

        
        
        lab.whc_LeftSpace(kScaleWidth(19)).whc_TopSpace(kScaleWidth(32)+kNavigationBarHeight);
        img.whc_RightSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(12), lab).whc_Size(kScaleWidth(86), kScaleWidth(86));
        
        lab2.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(12), lab).whc_RightSpace(kScaleWidth(135));

        
        _qyParm_headView = view;
    }
    return _qyParm_headView;
}

- (void)mainTableViewDidScroll:(UIScrollView *)scrollView{
    CGFloat OffsetY = scrollView.contentOffset.y;
    if (OffsetY >= self.qyParm_headView.height) {
        if ([self.categoryView viewWithTag:999].alpha == 0) {
            [UIView animateWithDuration:0.3 animations:^{
                [self.categoryView viewWithTag:999].alpha = 1;
                self.qyParm_headView.alpha = 0;
            }];
        }
    }else{
        if ([self.categoryView viewWithTag:999].alpha == 1) {
            [UIView animateWithDuration:0.3 animations:^{
                [self.categoryView viewWithTag:999].alpha = 0;
                self.qyParm_headView.alpha = 1;

            }];
        }
    }
    

}



- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headView.height;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return kNavigationBarHeight;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return 1;
}



- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    return self.qyParm_subVC;;
}

- (QYCLA_SkillSubVC *)qyParm_subVC{
    if (!_qyParm_subVC) {
        MJWeakSelf;
        QYCLA_SkillSubVC *vc = [[QYCLA_SkillSubVC alloc] init];
        vc.skill_id = self.skill_id;
        vc.qyParm_refreshEndBlock = ^{
            [weakSelf.qyParm_pagingView.mainTableView.mj_header endRefreshing];
        };
        vc.qyParm_backSkillInfoBlock = ^(WSkillHomeCategoryModel * _Nonnull model) {
            weakSelf.qyParm_skillModel = model;
        };
        _qyParm_subVC = vc;
    }
    return _qyParm_subVC;
}

 

- (JXCategoryTitleView *)categoryView {
    
    if (!_categoryView) {
        _categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, 0)];
        _categoryView.titles = @[@""];



        _categoryView.backgroundColor = [UIColor clearColor];
        _categoryView.delegate = self;
        
        UILabel *lab2 = [UILabel new];
        lab2.textColor = kTitleColor222;
        lab2.font = kGlobelMediumFont(20);
        lab2.text = @"技能";
        lab2.tag = 999;
        lab2.alpha = 0;
        [_categoryView addSubview:lab2];
        
        lab2.whc_BottomSpace(0).whc_CenterX(0).whc_Height(kNoStatusNavigationBarHeight);

    }
    return _categoryView;
}







@end
