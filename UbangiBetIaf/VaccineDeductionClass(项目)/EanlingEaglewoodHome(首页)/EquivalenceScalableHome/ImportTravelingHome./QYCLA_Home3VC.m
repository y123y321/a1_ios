
#import "QYCLA_Home3VC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_CompanyCategoryCell.h"

#import "WSkillHomeModel.h"


#import "QYCLA_QuickMatchVC.h"
#import "QYCLA_VoiceCardController.h"
#import "QYCLA_HomeBasePlayingViewController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_YZEGlobalTool.h"
#import "LEEAlert.h"
#import "QYCLA_Home3SubVC.h"
#import "QYCLA_SkillDetailSubVC.h"
#import "QYCLA_AllSkillVC.h"

#import "WPushTransition.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"

#import "SDCycleScrollView.h"
#import "UIViewController+Extension.h"
#import "QYCLA_SkillOnePeVC.h"

#import "QYCLA_SkillSubVC.h"



@interface QYCLA_Home3VC ()<JXPagerViewDelegate,JXCategoryViewDelegate,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout,UINavigationControllerDelegate,SDCycleScrollViewDelegate>

@property (nonatomic, strong) UIScrollView *scrollView;


@property (nonatomic, strong) NSArray *qyParm_categoryDataSourceArray;
@property (strong, nonatomic) UICollectionView *collectionView;


@property(nonatomic, strong) UIView *qyParm_headView;


@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) JXCategoryTitleView *categoryView;

@property(nonatomic, strong) QYCLA_CompanyCategoryCell *qyParm_didCell;


@property (strong, nonatomic) SDCycleScrollView *qyParm_adView;
@property (nonatomic, strong) NSArray *qyParm_bannerArray;

@end

@implementation QYCLA_Home3VC

- (void)viewDidLoad {
    [super viewDidLoad];

    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    _qyParm_pagingView.backgroundColor = [UIColor clearColor];
    _qyParm_pagingView.mainTableView.backgroundColor = [UIColor clearColor];
    [self.view addSubview:self.qyParm_pagingView];
    [_qyParm_pagingView whc_AutoSize:0 top:0 right:0 bottom:0];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = [UIColor clearColor];
    MJWeakSelf
    _qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kLog(@"%@", self.qyParm_pagingView.currentList);
        [weakSelf qyFunc_getData];
        QYCLA_Home3SubVC *category = [weakSelf.qyParm_pagingView.validListDict objectForKey:@(weakSelf.categoryView.selectedIndex)];
        [category qyFunc_getData];
    }];
    [self qyFunc_getData];

    
    [QYCLA_MGJRouter registerURLPattern:kHMD("newbie_Next") toHandler:^(NSDictionary *routerParameters) {

        [weakSelf.qyParm_pagingView.mainTableView setContentOffset:CGPointMake(0, kScaleWidth(78)) animated:true];
    }];
}


- (void)qyFunc_getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("technician/skill/home") pamameters:@{kHMD("has_new_market"):@"Y"} qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *d = [responseObject valueForKey:@"d"];



        NSArray *arr = [NSArray yy_modelArrayWithClass:[WSkillHomeModel class] json:[[d valueForKey:@"list"] yy_modelToJSONString]];


        if (arr.count == weakSelf.qyParm_categoryDataSourceArray.count) {
            return;
        }
        
        weakSelf.qyParm_categoryDataSourceArray = [NSArray arrayWithArray:arr];
        CGFloat rows = ceil((arr.count - 1) /2.0);
        CGFloat height =  kScaleWidth(14 *(rows-1)) + kScaleWidth(88 *rows);

        weakSelf.collectionView.whc_Height(height);
        
        weakSelf.qyParm_headView.height = height + 60;

        [weakSelf.collectionView reloadData];
        [weakSelf.qyParm_pagingView refreshTableHeaderView];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    
}

- (void)qyFunc_getBannerData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getBannerwithType:kHMD("index") qySucHandler:^(NSArray<YZEBasicBannerModel *> * _Nonnull qyParm_bannerArray) {

        weakSelf.qyParm_bannerArray = qyParm_bannerArray;
        NSMutableArray *urlArr = [NSMutableArray array];
        for (YZEBasicBannerModel *model in qyParm_bannerArray) {
            [urlArr addObject:model.carousel_url];
        }
        [weakSelf.qyParm_adView setImageURLStringsGroup:urlArr];
        if (urlArr.count > 0) {
        }
    }];
}




- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_categoryDataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_CompanyCategoryCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWCompanyCategoryCell") forIndexPath:indexPath];
    [cell setModel:self.qyParm_categoryDataSourceArray[indexPath.row] :indexPath.row>2];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_CompanyCategoryCell *cell = (QYCLA_CompanyCategoryCell *)[collectionView cellForItemAtIndexPath:indexPath];
    self.qyParm_didCell = cell;
    WSkillHomeModel *model = self.qyParm_categoryDataSourceArray[indexPath.row];
    if ([model.target_type isEqualToString:kHMD("party_room")]) {

        [cell clickRomm];
        return;
    }
    [self headerClick:model];
    [QYCLA_BuriedPointTool insertData:model.page_id];
}



- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (indexPath.row > 2) {
        return CGSizeMake(kScaleWidth(164), kScaleWidth(88));
    }
    return CGSizeMake(kScaleWidth(105), kScaleWidth(88));
}






- (void)headerClick:(WSkillHomeModel *)model {
    
    if ([model.target_type isEqualToString:kHMD("new_market")]) {

        QYCLA_SkillOnePeVC *vc = [QYCLA_SkillOnePeVC new];
        [self.navigationController pushViewController:vc animated:true];
    }else if ([model.target_type isEqualToString:kHMD("skill_item")]) {


        QYCLA_SkillDetailSubVC *vc = [QYCLA_SkillDetailSubVC new];
        vc.skill_id = model.target_id;
        vc.qyParm_skillModel = [WSkillHomeCategoryModel yy_modelWithJSON:[model yy_modelToJSONString]];
        self.navigationController.delegate = self;
        [self.navigationController pushViewController:vc animated:true];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            self.navigationController.delegate = nil;
        });
    }else if ([model.target_type isEqualToString:kHMD("party_room")]) {


        [self.tabBarController setSelectedIndex:1];
    }else if ([model.target_type isEqualToString:kHMD("quick_match")]) {

        QYCLA_QuickMatchVC *vc = [QYCLA_QuickMatchVC new];
        vc.modalPresentationStyle = UIModalPresentationFullScreen;
        [self presentViewController:vc animated:true completion:^{
        }];
    }else if ([model.target_type isEqualToString:kHMD("skill")]) {


        QYCLA_AllSkillVC *vc = [QYCLA_AllSkillVC new];
        vc.qyParm_isFullScreen = true;
        vc.titleName = model.title_name;
        [self.navigationController pushViewController:vc animated:true];
    }else if ([model.target_type isEqualToString:kHMD("friend")]) {

        QYCLA_VoiceCardController *collect = [[QYCLA_VoiceCardController alloc] init];
        [self.navigationController pushViewController:collect animated:YES];
    }else if ([model.target_type isEqualToString:kHMD("online_new_user_list")]) {

        QYCLA_HomeBasePlayingViewController *vc = [QYCLA_HomeBasePlayingViewController new];
        vc.qyParm_isOnline = true;
     
        [self.navigationController pushViewController:vc animated:YES];
    }else if ([model.target_type isEqualToString:kHMD("music_game")]) {

        [self pushMusic];
    }else if ([model.target_type isEqualToString:kHMD("room")]){


        [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/Room/getMostHotValueRoomId") pamameters:@{kHMD("target_type"):kHMD("room"),kHMD("category_id"):model.target_id} qySucHandler:^(id  _Nonnull responseObject) {


            NSString *roomid = [NSString stringWithFormat:@"%@",[[responseObject objectForKey:@"d"] objectForKey:@"room_id"]];
            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:roomid room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {



            }];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    }else{
    }
}


- (id<UIViewControllerAnimatedTransitioning>)navigationController:(UINavigationController *)navigationController animationControllerForOperation:(UINavigationControllerOperation)operation fromViewController:(UIViewController *)fromVC toViewController:(UIViewController *)toVC{
    if (operation == UINavigationControllerOperationPush  || operation == UINavigationControllerOperationPop) {
        if (self.qyParm_didCell) {
            return [[WPushTransition alloc] initWithTransitionType:operation cell:self.qyParm_didCell];
        }
    }
    return nil;
}


- (void)pushMusic {
    [QYCLA_BuriedPointTool insertPointType:PointFindSing];
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].music_game_show_flg isEqualToString:@"N"]) {




    }
    [QYCLA_MGJRouter openURL:kHMD("yze_/openPop")];



}





- (UIView *)qyParm_headView{
    if (!_qyParm_headView) {
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 40 + 30 + kScaleWidth(8))];
        
        UILabel *lab = [UILabel new];
        lab.textColor = kTitleColor999;
        lab.font = kGlobelMediumFont(14);
        lab.text = @"技能";
        [view addSubview:lab];
        
        lab.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(4)).whc_Height(36);
        

        
        [view addSubview:self.collectionView];
        self.collectionView.whc_TopSpaceToView(kScaleWidth(4), lab).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0);

        _qyParm_headView = view;
    }
    return _qyParm_headView;
}



- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.minimumLineSpacing = kScaleWidth(14);
        layout.minimumInteritemSpacing = kScaleWidth(14);
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));

        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.scrollEnabled = false;
        collectionView.backgroundColor = [UIColor clearColor];
        [collectionView registerClass:[QYCLA_CompanyCategoryCell class] forCellWithReuseIdentifier:kHMD("WQWCompanyCategoryCell")];




        _collectionView = collectionView;
    }
    return _collectionView;
}




- (void)mainTableViewDidScroll:(UIScrollView *)scrollView{
    CGFloat OffsetY = scrollView.contentOffset.y;
    if (OffsetY >= self.qyParm_headView.height) {
        if (self.categoryView.contentEdgeInsetLeft == kScaleWidth(90)) {
            return;
        }
        [self.categoryView setContentEdgeInsetLeft:kScaleWidth(90)];
        self.categoryView.titleSelectedColor = kTitleColor222;
        self.categoryView.titleFont = kGlobelMediumFont(16);
        [self.categoryView reloadDataWithoutListContainer];
        [UIView animateWithDuration:0.3 animations:^{
            [self.categoryView viewWithTag:888].alpha = 1;
        }];
    }else{
        if (self.categoryView.contentEdgeInsetLeft == kScaleWidth(16)) {
            return;
        }
        [self.categoryView setContentEdgeInsetLeft:kScaleWidth(16)];
        self.categoryView.titleSelectedColor = kTitleColor999;
        self.categoryView.titleFont = kGlobelMediumFont(14);
        [self.categoryView reloadDataWithoutListContainer];
        [UIView animateWithDuration:0.3 animations:^{
            [self.categoryView viewWithTag:888].alpha = 0;
        }];
    }
    
        UILabel *lab = [self.qyParm_headView viewWithTag:888];

}

- (void)viewToTop {
    UIViewController *category = [self.qyParm_pagingView.validListDict objectForKey:@(self.categoryView.selectedIndex)];
    [category performSelector:@selector(viewToTop)];
    [self.qyParm_pagingView.mainTableView scrollToTop];
}

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("first_page_recommend");

}

- (UIView *)listView{
    return self.view;
}

- (NSArray *)qyParm_categoryDataSourceArray{
    if (!_qyParm_categoryDataSourceArray) {
        _qyParm_categoryDataSourceArray = @[];
    }
    return _qyParm_categoryDataSourceArray;
}


- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headView.height;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 25;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return 1;
}



- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    MJWeakSelf;
    QYCLA_Home3SubVC *vc = [[QYCLA_Home3SubVC alloc] init];
    vc.qyParm_refreshEndBlock = ^{
        [pagerView.mainTableView.mj_header endRefreshing];
    };
    return vc;
}
 

- (JXCategoryTitleView *)categoryView {
    
    if (!_categoryView) {
        _categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, 25)];
        _categoryView.titles = @[[NSString stringWithFormat: @"%@小耳朵",kPRODUCTNAME]];
        _categoryView.backgroundColor = [UIColor whiteColor];
        _categoryView.delegate = self;
        _categoryView.titleSelectedColor = kTitleColor999;
        _categoryView.titleFont = kGlobelMediumFont(14);
        _categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
        _categoryView.cellSpacing = kScaleWidth(15);
        _categoryView.averageCellSpacingEnabled = NO;
        
        
        UILabel *lab2 = [UILabel new];
        lab2.textColor = kTitleColor999;
        lab2.font = kGlobelMediumFont(14);
        lab2.text = @"技能";
        lab2.tag = 888;
        lab2.alpha = 0;
        lab2.userInteractionEnabled = true;
        MJWeakSelf
        [lab2 addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [weakSelf viewToTop];
        }]];
        [_categoryView addSubview:lab2];
        lab2.whc_LeftSpace(kScaleWidth(16)).whc_CenterY(0).whc_Height(40);
    }
    return _categoryView;
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    YZEBasicBannerModel *model = self.qyParm_bannerArray[index];
    if (model.qyParm_targetType == YZEAppTargetRoom || model.qyParm_targetType == YZEAppTargetRoomNumber) {
        [QYCLA_BuriedPointTool insertPointRoomType:PointRoomBannerEnter];
    }
    [self qyFunc_gotoTargetWithTargetType:model.qyParm_targetType targetUrl:model.carousel_href targetID:model.carousel_id shareFlg:model.share_flg webCategory:YZEWebCarousel];
}


- (SDCycleScrollView *)qyParm_adView {
    if (!_qyParm_adView) {
        SDCycleScrollView *qyParm_cycleView = [[SDCycleScrollView alloc] init];
        qyParm_cycleView.backgroundColor = [UIColor clearColor];
        qyParm_cycleView.currentPageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_current_dot")];

        qyParm_cycleView.pageDotImage = [QYCLA_Image qyFunc_imageNamed:kHMD("home_page_other_dot")];

        qyParm_cycleView.layer.masksToBounds = true;
        qyParm_cycleView.layer.cornerRadius = kScaleWidth(12);
        qyParm_cycleView.delegate = self;
        _qyParm_adView = qyParm_cycleView;
    }
    return _qyParm_adView;
}



@end
