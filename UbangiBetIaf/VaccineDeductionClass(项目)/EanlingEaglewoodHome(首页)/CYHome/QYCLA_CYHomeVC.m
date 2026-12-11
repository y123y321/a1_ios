//
//  QYCLA_CYHomeVC.m
//  QYPUCT
//
//  Created by xgy on 21/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_CYHomeVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_CYSkillListVC.h"
#import "QYCLA_WQWPartyRoomMainVC.h"
#import "QYCLA_SearchBaseController.h"
#import "QYCLA_WQWLiveRankVC.h"
#import "QYCLA_WQWLiveNewRankVC.h"
#import "WSkillBossListVC.h"
#import "QYCLA_WQWLiveMainVC2.h"
#import "qyta-Swift.h"
#import "QYCLA_VoiceRoomRedBagAnimationView.h"
#import "QYCLA_HomeCategoryTypeModel.h"
#import "QYCLA_WQWPartyListVC.h"


@interface QYCLA_CYHomeVC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) NSMutableArray *qyParm_categoryArr;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) UIView *navigationView;
@property (nonatomic, strong) QYCLA_VoiceRoomRedBagAnimationView *qyParm_redBagView;
@end

@implementation QYCLA_CYHomeVC

-(UIView *)navigationView{
    if (!_navigationView){
        _navigationView = [[UIView alloc] init];
        _navigationView.backgroundColor = [UIColor clearColor];
        [self.view addSubview:_navigationView];
        [_navigationView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.equalTo(self.view);
            make.height.mas_equalTo(kNavigationBarHeight);
        }];
    }
    return _navigationView;
}

-(void)setUpView{
    UIImageView *bgUmg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"home_bg"]];

    [self.view addSubview:bgUmg];
    [bgUmg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.offset(kScaleWidth(300));
    }];
    
    UIButton *searchBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    searchBtn.adjustsImageWhenHighlighted = NO;
    [searchBtn setImage:[UIImage imageNamed:@"home_search"] forState:UIControlStateNormal];
    [searchBtn addTarget:self action:@selector(qyFunc_search) forControlEvents:UIControlEventTouchUpInside];
    [self.navigationView addSubview:searchBtn];
    [searchBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.navigationView).offset(-kScaleWidth(12));
        make.bottom.equalTo(self.navigationView);
        make.height.mas_equalTo(kScaleWidth(44));
        make.width.mas_equalTo(kScaleWidth(40));
    }];
    
    
    UIButton *rankbtn = [UIButton buttonWithType:UIButtonTypeCustom];
    rankbtn.adjustsImageWhenHighlighted = NO;
    [rankbtn setImage:[UIImage imageNamed:@"home_rank"] forState:UIControlStateNormal];
    [rankbtn addTarget: self action:@selector(qyFunc_ph) forControlEvents:UIControlEventTouchUpInside];
    [self.navigationView addSubview:rankbtn];
    [rankbtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(searchBtn.mas_left).offset(-kScaleWidth(8));
        make.centerY.equalTo(searchBtn);
        make.height.mas_equalTo(kScaleWidth(44));
        make.width.mas_equalTo(kScaleWidth(40));
    }];
    
    [self.navigationView addSubview:self.qyParm_categoryView];
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(12);
        make.height.mas_equalTo(44);
        make.bottom.equalTo(self.navigationView);
        make.right.equalTo(rankbtn.mas_left).offset(-kScaleWidth(4));
    }];
    
    [self.view addSubview:self.qyParm_listContainerView];
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.navigationView.mas_bottom);
        make.left.right.bottom.equalTo(self.view);
    }];
    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
 
}
- (QYCLA_VoiceRoomRedBagAnimationView *)qyParm_redBagView {
    if (!_qyParm_redBagView) {
        _qyParm_redBagView = [[QYCLA_VoiceRoomRedBagAnimationView alloc] init];
        CGFloat enterViewX = 0;
        CGFloat enterViewY = self.navigationView.whc_maxY;
        CGFloat enterViewW = self.view.width;
        CGFloat enterViewH = 0;
        self.qyParm_redBagView.frame = CGRectMake(enterViewX, enterViewY, enterViewW,enterViewH);
        [self.view addSubview:_qyParm_redBagView];
    }
    return _qyParm_redBagView;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_navigationBar.hidden = true;
    self.displayScene = RedPacketFloatDisplaySceneHome;
    self.view.backgroundColor = kBackgroundColor;

    [self setUpView];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_showFullRedBag:) name:kHMD("YZERoomFullRedBagNotification") object:nil];
    
    
    self.qyParm_categoryArr = [NSMutableArray array];
    YYCache *cache = [YYCache cacheWithName:kAppCache];
    if ([cache containsObjectForKey:kHomeTabCache]) {
        self.qyParm_categoryArr = (NSMutableArray *)[cache objectForKey:kHomeTabCache];
        NSMutableArray * titleArr = [NSMutableArray array];
        for (QYCLA_HomeCategoryTypeModel * model in self.qyParm_categoryArr) {
            [titleArr addObject:model.party_name];
        }
        self.qyParm_categoryView.titles = titleArr;
    }
    
    //获取分类
    [self qyFunc_getCategory];
    
}

//获取分类
- (void)qyFunc_getCategory {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/partyCategoryList") pamameters:@{kHMD("has_circle"):@"Y"} qySucHandler:^(id  _Nonnull responseObject) {
        
        [weakSelf.qyParm_categoryArr removeAllObjects];
        
        QYCLA_HomeCategoryTypeModel * recomendModel = [[QYCLA_HomeCategoryTypeModel alloc] init];
        recomendModel.party_name = @"推荐";
        recomendModel.party_tag_bg = @"";
        recomendModel.party_category_id = @"0";
        [weakSelf.qyParm_categoryArr addObject:recomendModel];
        
        
        QYCLA_HomeCategoryTypeModel * blackModel = [[QYCLA_HomeCategoryTypeModel alloc] init];
        blackModel.party_name = @"开黑";
        blackModel.party_tag_bg = @"";
        blackModel.party_category_id = @"0";
        [weakSelf.qyParm_categoryArr addObject:blackModel];
        
        
        QYCLA_HomeCategoryTypeModel * pepleModel = [[QYCLA_HomeCategoryTypeModel alloc] init];
        pepleModel.party_name = @"扩列";
        pepleModel.party_tag_bg = @"";
        pepleModel.party_category_id = @"0";
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_flg isEqualToString:@"Y"]) {
            [weakSelf.qyParm_categoryArr addObject:pepleModel];
        }
        
        
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_HomeCategoryTypeModel class] json:[[[responseObject valueForKey:@"d"]valueForKey:@"list"] yy_modelToJSONString]];
        [weakSelf.qyParm_categoryArr addObjectsFromArray:arr];
        
        NSMutableArray *titleArray = [NSMutableArray array];
        for (QYCLA_HomeCategoryTypeModel * model in weakSelf.qyParm_categoryArr) {
            [titleArray addObject:model.party_name];
        }
        
        weakSelf.qyParm_categoryView.titles = titleArray;
        [weakSelf.qyParm_categoryView reloadData];
        
        YYCache *cache = [YYCache cacheWithName:kAppCache];
        if ([cache containsObjectForKey:kHomeTabCache]) {
            [cache removeObjectForKey:kHomeTabCache];
        }
        [cache setObject:weakSelf.qyParm_categoryArr forKey:kHomeTabCache];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        
    } showLoading:false];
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
        _qyParm_categoryView.backgroundColor = [UIColor clearColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kWhiteColor;
        _qyParm_categoryView.titleFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleSelectedFont = kGlobelSemiboldFont(20);
        _qyParm_categoryView.titleColor = kRGBColor(0xffffff, 0.7);
        
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;
        _qyParm_categoryView.titleLabelStrokeWidthEnabled = NO;
        _qyParm_categoryView.selectedAnimationEnabled = YES;
        _qyParm_categoryView.cellWidthZoomEnabled = YES;
        _qyParm_categoryView.cellWidthZoomScale = 1.2;
        _qyParm_categoryView.averageCellSpacingEnabled = NO;
        
        _qyParm_categoryView.cellSpacing = kScaleWidth(28);
        _qyParm_categoryView.contentEdgeInsetLeft = 0;
        
        JXCategoryIndicatorImageView *indicatorImageView = [[JXCategoryIndicatorImageView alloc] init];
        indicatorImageView.indicatorImageView.image = kIMAGEMake(kHMD("hone_top_line_icon"));
        indicatorImageView.indicatorImageViewSize = CGSizeMake(kScaleWidth(34), kScaleWidth(10));
        indicatorImageView.verticalMargin = 0;
        _qyParm_categoryView.indicators = @[indicatorImageView];
        
    }
    return _qyParm_categoryView;
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didClickSelectedItemAtIndex:(NSInteger)index {
    // 刷新红包配送列表
    [RedPacketFloatManager requestRedEnvelopeDelivery];
}
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    kWeakSelf
    QYCLA_HomeCategoryTypeModel * model = [self.qyParm_categoryArr ls_objectAtIndex:index];
    NSString *title = model.party_name;
    
    if ([title isEqualToString:@"推荐"]){
        QYCLA_WQWPartyRoomMainVC *vc = [QYCLA_WQWPartyRoomMainVC new];
        //解决侧滑顶部时候联动的bug
        vc.listContainerView = self.qyParm_listContainerView;
        vc.qyParm_categoryArr = self.qyParm_categoryArr;
        vc.pushToVc = ^{
            [weakSelf.qyParm_categoryView selectItemAtIndex:1];
        };
        return vc;
    } else if ([title isEqualToString:@"开黑"]){
        QYCLA_CYSkillListVC *vc = [QYCLA_CYSkillListVC new];
        return vc;
    } else if ([title isEqualToString:@"扩列"]){
        WSkillBossListVC *vc = [WSkillBossListVC new];
        return vc;
    }else {
        
        QYCLA_WQWPartyListVC *vc = [QYCLA_WQWPartyListVC new];
        model.location = @"party_category";
        vc.cateModel = model;
        vc.categoryArr = self.qyParm_categoryArr;
        return vc;
    }

}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.qyParm_categoryArr.count;
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
    [RedPacketFloatManager requestRedEnvelopeDelivery];
}

- (void)qyFunc_showFullRedBag:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];
    NSString *user_nickname = qyParm_fuser[@"user_nickname"];
    NSString *qyParm_room_name = [data valueForKey:kHMD("room_name")];
    NSString *room_id = [data valueForKey:@"room_id"];
    
    self.qyParm_redBagView.top = self.navigationView.whc_maxY;
    [self.qyParm_redBagView qyFunc_addNewRedBagWithData:@{kHMD("room_name") : qyParm_room_name,
                                                          @"room_id" : room_id,
                                                          kHMD("userName") : user_nickname}];
}

- (void)qyFunc_search {
    QYCLA_SearchBaseController *search = [[QYCLA_SearchBaseController alloc] init];
    [self.navigationController pushViewController:search animated:YES];
}

- (void)qyFunc_ph {
    QYCLA_WQWLiveRankVC *rank = [[QYCLA_WQWLiveRankVC alloc] init];
    [self.navigationController pushViewController:rank animated:YES];
}



- (void)viewToTop {
//    QYCLA_WQWPartyListVC *category = [self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
//    [category.tableView scrollToTop];
}



@end
