
#import "QYCLA_YZESkillSharingIndexController.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "QYCLA_SearchBaseController.h"
#import "QYCLA_YZESkillSharingGroupCell.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_YZESkillSharingCategoryListVC.h"
#import "QYCLA_YZESkillSharingAllCategoryController.h"
#import "UIViewController+Extension.h"

#import "QYCLA_GHDropMenu.h"
#import "GHDropMenuModel.h"
#import "WHC_AutoLayout.h"



@interface QYCLA_YZESkillSharingIndexController () <JXPagerViewDelegate, JXCategoryViewDelegate,GHDropMenuDelegate>
@property (nonatomic, assign) CGFloat qyParm_itemHeight;

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSArray <NSString *> *titles;
@property (nonatomic, strong) NSArray *qyParm_titlesDataSourceArray;
@property (nonatomic, strong) QYCLA_SkillSharingHomeModel *dataModel;



@property (nonatomic, strong) UIView *headerView;


@property (nonatomic, strong) YZESkillSharingHomeCategoryModel *qyParm_allModel;




@property (nonatomic, strong) QYCLA_GHDropMenu *qyParm_dropMenu;
@property (nonatomic, strong) GHDropMenuModel *configuration;

@property (nonatomic, copy) NSString *gender_category;
@property (nonatomic, copy) NSString *sort_category;
@property (nonatomic, copy) NSString *min_price;
@property (nonatomic, copy) NSString *max_price;
@property (nonatomic, strong) NSArray *qyParm_priceArr;

@end

@implementation QYCLA_YZESkillSharingIndexController

- (void)viewDidLoad {
    [super viewDidLoad];
    _titles = @[@"热门推荐"];
    self.gk_navTitle = @"陪玩";
    self.gk_navLeftBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(goBack) resourceImage:[UIImage backNavBlackStr]];

    [self setupCategoryView];
    [self qyFunc_getData];
    [self getPriceData];
    kWeakObj(self);
    self.qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        [self qyFunc_getData];
        QYCLA_YZESkillSharingCategoryListVC *category = (QYCLA_YZESkillSharingCategoryListVC *)self.qyParm_pagingView.currentList;
        kWeakObj(self);
        [category qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
            kStrongObj(self);
            [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
        }];
    }];
    
 
}

- (void)reloadData {
    NSArray *arr = self.qyParm_pagingView.validListDict.allKeys;
    for (NSNumber *key in arr) {
        QYCLA_YZESkillSharingCategoryListVC *list = [self.qyParm_pagingView.validListDict objectForKey:key];
        list.gender_category = self.gender_category;
        list.sort_category = self.sort_category;
        list.min_price = self.min_price;
        list.max_price = self.max_price;
        [list reloadData];
    }
}





- (void)qyFunc_getData {
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillHomeCategoryList pamameters:@{kHMD("show_technician_avatar"):@"Y"} qySucHandler:^(id  _Nonnull responseObject) {



        kStrongObj(self);
        NSDictionary *data = [responseObject valueForKey:@"d"];




        self.dataModel = [QYCLA_SkillSharingHomeModel yy_modelWithJSON:[data yy_modelToJSONString]];
        NSMutableArray *mArr = [NSMutableArray arrayWithArray:self.dataModel.list];
        
        [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
        if (self.titles.count - 1 == mArr.count) {
            return;
        }
        NSMutableArray *tArr = [NSMutableArray array];
        for (YZESkillSharingHomeCategoryModel *model in mArr) {
            [tArr addObject:model.skill_name];
        }
        [tArr insertObject:@"推荐" atIndex:0];
        self.titles = tArr;
        self.qyParm_categoryView.titles = self.titles;
        NSMutableArray *marr2 = mArr.mutableCopy;
        [marr2 insertObject:self.qyParm_allModel atIndex:0];
        self.qyParm_titlesDataSourceArray = marr2;
        
        NSInteger ind = 0;
        for (int i = 0; i<mArr.count; i++) {
            YZESkillSharingHomeCategoryModel *model = mArr[i];
            if ([model.skill_id isEqualToString:self.targetId]) {
                ind = i+1;
                break;
            }
        }
        [self.qyParm_categoryView reloadData];
        [self.qyParm_pagingView reloadData];
        [self refreshHeadImg];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.08 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.qyParm_categoryView selectItemAtIndex:ind];
            [self categoryView:self.qyParm_pagingView didClickSelectedItemAtIndex:ind];
        });
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.qyParm_pagingView.mainTableView.mj_header endRefreshing];
    }];
}

- (void)refreshHeadImg {
    if (self.dataModel.technician_show_avatar.isNotBlank) {
        NSArray *strArr = [self.dataModel.technician_show_avatar componentsSeparatedByString:@","];



        if (strArr.count > 0) {
            UIImageView *img1 = [self.headerView viewWithTag:888] ;
            img1.hidden = false;
            [img1 qyFunc_setImageWithUrl:strArr[0]];
            if (strArr.count > 1) {
                UIImageView *img1 = [self.headerView viewWithTag:999] ;
                img1.hidden = false;
                [img1 qyFunc_setImageWithUrl:strArr[1]];
            }
        }
    }

}


- (void)getPriceData {
    kWeakObj(self);
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillCategoryUserfilterCondition pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        kStrongObj(self);
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryFilterCondition class] json:[[data valueForKey:kHMD("price")] yy_modelToJSONString]];

        self.qyParm_priceArr = list;
        [self.qyParm_categoryView addSubview:self.qyParm_dropMenu];
        UILabel *lab = [[UILabel alloc]initWithFrame:CGRectMake(kWidth - 63, 24, 1, 10)];
        lab.backgroundColor = kBackgroundColor;
        [self.qyParm_categoryView addSubview:lab];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}





- (void)clickFast {
    if (self.dataModel!=nil && self.dataModel.fast_order_room_id.isNotBlank) {
        [QYCLA_BuriedPointTool insertPointType:PointGameQuickOrder];
        [self qyFunc_gotoTargetWithTargetType:YZEAppTargetRoom targetUrl:self.dataModel.fast_order_room_id targetID:@"" shareFlg:@"" webCategory:nil];




    }
}
- (void)clickRecommend {
    if (self.dataModel!=nil && self.dataModel.recommend_room_id.isNotBlank) {
        [self qyFunc_gotoTargetWithTargetType:YZEAppTargetRoom targetUrl:self.dataModel.recommend_room_id targetID:@"" shareFlg:@"" webCategory:nil];




    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

}

- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.headerView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return kScaleWidth(84);
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 62;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.titles.count;
}
- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    QYCLA_YZESkillSharingCategoryListVC *list = [[QYCLA_YZESkillSharingCategoryListVC alloc]init];
    list.qyParm_byHome = true;
    if (index == 0) {
        list.qyParm_skill_id = @"0";



    }else{
        YZESkillSharingHomeCategoryModel *model = self.qyParm_titlesDataSourceArray[index];
        list.qyParm_skill_id = model.skill_id;
    }
    
    list.gender_category = self.gender_category;
    list.sort_category = self.sort_category;
    list.min_price = self.min_price;
    list.max_price = self.max_price;
    return list;
}

- (void)clickScrollAll {
    QYCLA_YZESkillSharingAllCategoryController *vc = [QYCLA_YZESkillSharingAllCategoryController new];
    [self.navigationController pushViewController:vc animated:true];
}




- (void)mainTableViewDidScroll:(UIScrollView *)scrollView {
    
    [self.qyParm_dropMenu setTableY:kScaleWidth(84) + kNavigationBarHeight+62 - scrollView.contentOffset.y];
}



- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
    self.navigationController.interactivePopGestureRecognizer.enabled = (index == 0);
}
- (void)categoryView:(JXCategoryBaseView *)categoryView didClickSelectedItemAtIndex:(NSInteger)index {
}


- (void)setupCategoryView {
    
    _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, self.qyParm_itemHeight, kWidth,47)];
    self.qyParm_categoryView.titles = self.titles;
    self.qyParm_categoryView.backgroundColor = [UIColor whiteColor];
    self.qyParm_categoryView.delegate = self;
    
    self.qyParm_categoryView.titleSelectedColor = kThemeColor;
    self.qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
    self.qyParm_categoryView.titleFont = kGlobelRegularFont(14);
    self.qyParm_categoryView.titleLabelVerticalOffset = 0;
    self.qyParm_categoryView.titleColor = kTitleColor999;
    self.qyParm_categoryView.titleColorGradientEnabled = YES;
    self.qyParm_categoryView.cellSpacing = kScaleWidth(20);
    self.qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(15);
    self.qyParm_categoryView.contentEdgeInsetRight = 67;
    self.qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
    self.qyParm_categoryView.cellWidthIncrement = kScaleWidth(3);
    self.qyParm_categoryView.averageCellSpacingEnabled = NO;


    JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
    qyParm_lineView.indicatorColor = kThemeColor;
    qyParm_lineView.indicatorWidth = kScaleWidth(12);
    qyParm_lineView.indicatorHeight = kScaleWidth(4);
    qyParm_lineView.verticalMargin = 7;
    self.qyParm_categoryView.indicators = @[qyParm_lineView];

    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    [self.view addSubview:self.qyParm_pagingView];
    self.qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
    self.navigationController.interactivePopGestureRecognizer.enabled = (self.qyParm_categoryView.selectedIndex == 0);
    
    [self.qyParm_pagingView whc_AutoSize:0 top:0 right:0 bottom:0];
}


- (UIView *)headerView{
    if (!_headerView) {
        UIView *qyParm_footView = [[UIView alloc]initWithFrame:CGRectMake(0, -kScaleWidth(84), kWidth, kScaleWidth(84))];
        [qyParm_footView setBackgroundColor:kBackgroundColor];
        UIView *qyParm_bgView = [[UIView alloc] initWithFrame:CGRectMake(kScaleWidth(10), kScaleWidth(8), kWidth - kScaleWidth(20), kScaleWidth(84 -16))];
        [qyParm_bgView setBackgroundColor:[UIColor whiteColor]];
        qyParm_bgView.layer.cornerRadius = 10;
        [qyParm_footView addSubview:qyParm_bgView];
        CGFloat centerY = kScaleWidth(84 -16)/2;
        UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("skillsharing_home_fast")]];

        [qyParm_img setFrame:CGRectMake(kScaleWidth(15.5), centerY - kScaleWidth(11), kScaleWidth(16.5), kScaleWidth(22))];
        UILabel *qyParm_nameLab = [[UILabel alloc]initWithFrame:CGRectMake(kScaleWidth(42.5), centerY - kScaleWidth(8.75), kScaleWidth(80), kScaleWidth(17.5))];
        [qyParm_nameLab setText:@"闪电下单"];
        [qyParm_nameLab setFont:kGlobelMediumFont(18)];
        
        UIImageView *img2 = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("skillsharing_home_fast_right")]];

        CGFloat img2X = qyParm_bgView.width - kScaleWidth(15.5) - kScaleWidth(7.5);
        [img2 setFrame:CGRectMake(img2X, centerY - kScaleWidth(6.75), kScaleWidth(7.5), kScaleWidth(13.5))];
        [qyParm_bgView addSubview:qyParm_img];
        [qyParm_bgView addSubview:img2];
        [qyParm_bgView addSubview:qyParm_nameLab];

        UIImageView *imgu1 = [UIImageView new];
        imgu1.tag = 888;
        [qyParm_bgView addSubview:imgu1];
        UIImageView *imgu2 = [UIImageView new];
        imgu2.tag = 999;
        [qyParm_bgView addSubview:imgu2];
        imgu1.whc_RightSpaceToView(20, img2).whc_CenterY(0).whc_Size(40, 40);
        imgu2.whc_RightSpaceToView(8, imgu1).whc_CenterY(0).whc_SizeEqualView(imgu1);
        kCornerViewBorderRadius(imgu1, 20, 0, [UIColor clearColor]);
        kCornerViewBorderRadius(imgu2, 20, 0, [UIColor clearColor]);
        imgu1.hidden = true;
        imgu2.hidden = true;
        qyParm_footView.userInteractionEnabled = true;
        [qyParm_footView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clickFast)]];
        _headerView = qyParm_footView;
    }
    return _headerView;
}




- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu dropMenuTitleModel:(GHDropMenuModel *)dropMenuTitleModel{
}
- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel index:(NSInteger)index{
    kLog(@"%@-----%ld",qyParm_dropMenuModel.title,(long)index);
}
- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu tagArray:(NSArray *)tagArray{
    [self getStrWith:tagArray];
}


- (QYCLA_GHDropMenu *)qyParm_dropMenu{
    if (!_qyParm_dropMenu) {
        


        GHDropMenuModel *configuration = [[GHDropMenuModel alloc]init];
        


        configuration.recordSeleted = YES;
        


        configuration.titles = [self creaDropMenuData];
        self.configuration = configuration;
        


        weakself(self);
        QYCLA_GHDropMenu *qyParm_dropMenu = [QYCLA_GHDropMenu creatDropMenuWithConfiguration:configuration frame:CGRectMake(kWidth - 65, 0,65, 62) qyParm_dropMenuTitleBlock:^(GHDropMenuModel * _Nonnull qyParm_dropMenuModel) {
        } qyParm_dropMenuTagArrayBlock:^(NSArray * _Nonnull tagArray) {
        }:nil];
        qyParm_dropMenu.cellHeight = kScaleWidth(55);
        qyParm_dropMenu.qyParm_titleSeletedImageName = kHMD("menu_title_seleted");


        qyParm_dropMenu.qyParm_titleNormalImageName = kHMD("menu_title_normal");


        qyParm_dropMenu.titleFont = kGlobelRegularFont(14);
        qyParm_dropMenu.qyParm_titleSeletedColor = kTitleColor222;
        qyParm_dropMenu.qyParm_titleNormalColor = kTitleColor222;
        qyParm_dropMenu.qyParm_optionFont = qyParm_dropMenu.titleFont;
        qyParm_dropMenu.qyParm_optionSeletedColor = kThemeColor;
        qyParm_dropMenu.qyParm_optionNormalColor = qyParm_dropMenu.qyParm_titleNormalColor;
        qyParm_dropMenu.delegate = self;
        qyParm_dropMenu.qyParm_durationTime = 0.2;
        [qyParm_dropMenu setTableY:kScaleWidth(84) + kNavigationBarHeight+62];
        _qyParm_dropMenu = qyParm_dropMenu;
    }
    return _qyParm_dropMenu;;
}

- (void)getStrWith: (NSArray *)tagArray {
    self.max_price = @"";




    self.min_price = @"";




    self.sort_category = @"";



    self.gender_category = @"";



    
    if (tagArray.count) {
        for (GHDropMenuModel *dropMenuTagModel in tagArray) {
            if (dropMenuTagModel.tagSeleted) {
                if (dropMenuTagModel.tagIdentifier == 88) {
                    self.gender_category = dropMenuTagModel.parameter;
                }else if (dropMenuTagModel.tagIdentifier == 888){
                    self.sort_category = dropMenuTagModel.parameter;
                }else{
                    if (dropMenuTagModel.maxPrice.length) {
                        self.max_price = dropMenuTagModel.maxPrice;
                    }
                    if (dropMenuTagModel.minPrice.length) {
                        self.min_price = dropMenuTagModel.minPrice;
                    }
                }
            }
        }
    }
    [self reloadData];
}

- (NSArray *)qyParm_priceArr{
    if (!_qyParm_priceArr) {
        _qyParm_priceArr = [NSArray array];
    }
    return _qyParm_priceArr;
}


- (NSArray *)creaDropMenuData {
    
    
    
    
    NSArray *row0 = @[@"不限",@"只看男生",@"只看女生"];
    NSArray *line2p = @[@"",kMale,kFemale];



    NSMutableArray *dataArray3 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < row0.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        if (index == 0) {
            qyParm_dropMenuModel.tagSeleted = true;
        }
        qyParm_dropMenuModel.parameter = line2p[index];
        qyParm_dropMenuModel.tagIdentifier = 88;
        qyParm_dropMenuModel.tagName = [row0 by_ObjectAtIndex:index];
        [dataArray3 addObject:qyParm_dropMenuModel];
    }
    
    NSArray *row1 = @[@"不限",@"高至低",@"低至高"];
    NSArray *line2p2 = @[@"",kHMD("high_price"),kHMD("low_price")];



    NSMutableArray *dataArray4 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < row1.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        if (index == 0) {
            qyParm_dropMenuModel.tagSeleted = true;
        }
        qyParm_dropMenuModel.parameter = line2p2[index];
        qyParm_dropMenuModel.tagIdentifier = 888;
        qyParm_dropMenuModel.tagName = [row1 by_ObjectAtIndex:index];
        [dataArray4 addObject:qyParm_dropMenuModel];
    }
    NSArray *row2 = @[];
    NSMutableArray *dataArray5 = [NSMutableArray array];

    if (self.qyParm_priceArr.count > 0) {
        NSMutableArray *qyParm_titleArr = [NSMutableArray array];
        for (YZESkillSharingCategoryFilterCondition *model in self.qyParm_priceArr) {
            NSString *title = [NSString stringWithFormat:@"%@-%@",@(model.min).stringValue ,model.max==0?@"以上":@(model.max).stringValue];
            [qyParm_titleArr addObject:title];
            
            GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
            qyParm_dropMenuModel.tagName = title;
            qyParm_dropMenuModel.maxPrice = @(model.max).stringValue;
            qyParm_dropMenuModel.minPrice = @(model.min).stringValue;
            [dataArray5 addObject:qyParm_dropMenuModel];
        }
        row2 = [NSArray arrayWithArray:qyParm_titleArr];
    }


   
    NSArray *sectionHeader1Titles = @[@"性别",@"价格",@"金币价格"];
    NSMutableArray *section1s = [NSMutableArray array];
    
    for (NSInteger index = 0; index < sectionHeader1Titles.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.sectionHeaderTitle = sectionHeader1Titles[index];
        qyParm_dropMenuModel.isMultiple = NO;
        qyParm_dropMenuModel.filterCellType = GHDropMenuFilterCellTypeTag;
        if (index == 0) {
            qyParm_dropMenuModel.dataArray = dataArray3;
        }else if (index == 1) {
            qyParm_dropMenuModel.dataArray = dataArray4;
        } else if (index == 2) {
            qyParm_dropMenuModel.dataArray = dataArray5;
            qyParm_dropMenuModel.sectionSeleted = true;
        }
        [section1s addObject:qyParm_dropMenuModel];
    }
    
    NSMutableArray *titlesArray = [NSMutableArray array];
    NSArray *types = @[
                       @(GHDropMenuTypeTitle),
                       @(GHDropMenuTypeTitle),
                       @(GHDropMenuTypeOptionCollection)
                       ];
    


    NSArray *titles = @[@"筛选"];
    
    for (NSInteger index = 0 ; index < titles.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = titles[index];
        NSNumber *typeNum = types[index];
        qyParm_dropMenuModel.dropMenuType = GHDropMenuTypeOptionCollection;
            qyParm_dropMenuModel.sections = section1s;
            qyParm_dropMenuModel.sectionCount = 3;
            qyParm_dropMenuModel.menuWidth = [UIScreen mainScreen].bounds.size.width - 20;
            qyParm_dropMenuModel.sectionSeleted = true;
        qyParm_dropMenuModel.identifier = index;
        [titlesArray addObject:qyParm_dropMenuModel];
    }
    return titlesArray;
}



- (YZESkillSharingHomeCategoryModel *)qyParm_allModel{
    if (!_qyParm_allModel) {
        YZESkillSharingHomeCategoryModel *model = [YZESkillSharingHomeCategoryModel new];
        model.skill_id = @"0";




        model.skill_name = @"推荐";
        model.skill_icon = kHMD("skillsharing_home_all_category");

        _qyParm_allModel = model;
    }
    return _qyParm_allModel;
}


- (CGFloat)qyParm_itemHeight{
    if (!_qyParm_itemHeight) {
        _qyParm_itemHeight = 100;
    }
    return _qyParm_itemHeight;
}


- (void)goBack {
    [self.qyParm_dropMenu closeMenu];
    [self.navigationController popViewControllerAnimated:true];
}
- (void)didMoveToParentViewController:(UIViewController*)parent{
    [super didMoveToParentViewController:parent];
    if(!parent){
        [self.qyParm_dropMenu closeMenu];
    }
}

@end
