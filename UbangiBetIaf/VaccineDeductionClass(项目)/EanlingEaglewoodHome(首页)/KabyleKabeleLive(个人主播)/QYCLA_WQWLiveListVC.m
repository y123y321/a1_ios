
#import "QYCLA_WQWLiveListVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_MainLiveCell.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_VoiceRoomTool.h"
#import "UIScrollView+EmptyDataSet.h"

#import "QYCLA_GradientView.h"
#import "QYCLA_RoomRankModel.h"
#import "QYCLA_WQWLiveRankVC.h"
#import "QYCLA_HomeNewbieGuidanceView.h"
#import "QYCLA_GradientView.h"

#import "SDCycleScrollView.h"
#import "UIViewController+Extension.h"
#import "LiveLoadingCollectionViewCell.h"

   
@interface QYCLA_WQWLiveListVC ()<UICollectionViewDelegate,UICollectionViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate,SDCycleScrollViewDelegate,UICollectionViewDelegateFlowLayout>
@property (nonatomic, strong) NSMutableArray *qyParm_listDataArray;
@property (nonatomic, assign) NSInteger page;


@property (nonatomic, strong) NSArray *qyParm_rankHeadImgArr;


@property (nonatomic, strong) NSArray *qyParm_bgArr;
@property (nonatomic, strong) NSArray *qyParm_categoryArr;
@property (nonatomic, strong) NSArray *showAnimArr;


@property (strong, nonatomic) SDCycleScrollView *qyParm_adView;
@property (nonatomic, strong) NSArray *qyParm_bannerArray;



@end

@implementation QYCLA_WQWLiveListVC




- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    self.page = 1;
    
    self.collectionView.tabAnimated = [TABCollectionAnimated animatedWithCellClass:[LiveLoadingCollectionViewCell class] cellSize:CGSizeMake(kScaleWidth(160),kScaleWidth(160))];
    self.collectionView.tabAnimated.adjustBlock = ^(TABComponentManager * _Nonnull manager) {
//        manager.animationN(1).color([UIColor yellowColor]);

    };
    [self.collectionView tab_startAnimation];
    
    [self qyFunc_getData];
}

- (NSString *)voicepp_pointUpLoadPage_id {
    if (self.qyParm_categoryId) {
        return kstrForMat(kHMD("live_"), self.qyParm_categoryId);

    }
    return kHMD("live_null");

}


- (void)qyFunc_getData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    parameters[kHMD("category_id")] = self.qyParm_categoryId;

    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/live/liveRoomlist") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSArray *list = [data valueForKey:@"list"];

        if (weakSelf.page == 1) {
            [weakSelf.qyParm_listDataArray removeAllObjects];
            weakSelf.collectionView.mj_footer.hidden = NO;
        }
        if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
            weakSelf.collectionView.mj_footer.hidden = YES;
        }
        for (NSDictionary *dic in list) {
            YZELiveRoomCategoryModel *model = [YZELiveRoomCategoryModel qyFunc_modelWithJson:dic];
            [weakSelf.qyParm_listDataArray addObject:model];
        }
        
        if (weakSelf.page == 1 && weakSelf.qyParm_bannerArray.count > 0) {
            [weakSelf insertBannerModel];
        }

        [weakSelf.collectionView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.collectionView.mj_header endRefreshing];
        [weakSelf.collectionView.mj_footer endRefreshing];
            [weakSelf.collectionView tab_endAnimationEaseOut];
//            [QYCLA_HomeNewbieGuidanceView qyFunc_liveNewbieGuidanceView];
    
    } showLoading:NO];
    
    if (self.index == 0 && self.page == 1) {
        [self qyFunc_getBannerData];
    }

}
- (void)insertBannerModel {
    YZELiveRoomCategoryModel *model = [YZELiveRoomCategoryModel new];
    model.room_number = kHMD("banner");

    if (self.qyParm_listDataArray.count > 9) {
        [self.qyParm_listDataArray insertObject:model atIndex:8];
    }else{
        if (self.qyParm_listDataArray.count != 0) {
            if (self.qyParm_listDataArray.count % 2 != 0) {
                YZELiveRoomCategoryModel *model = [YZELiveRoomCategoryModel new];
                model.room_number = kHMD("banner2");

                [self.qyParm_listDataArray addObject:model];
            }
        }
        [self.qyParm_listDataArray addObject:model];
    }
}

- (void)qyFunc_getBannerData {
    if (self.qyParm_bannerArray.count > 0) {
        return;
    }
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getBannerwithType:kHMD("live") qySucHandler:^(NSArray<YZEBasicBannerModel *> * _Nonnull qyParm_bannerArray) {


        weakSelf.qyParm_bannerArray = qyParm_bannerArray;
        NSMutableArray *urlArr = [NSMutableArray array];
        for (YZEBasicBannerModel *model in qyParm_bannerArray) {
            [urlArr addObject:model.carousel_url];
        }
        [weakSelf.qyParm_adView setImageURLStringsGroup:urlArr];
        if (urlArr.count > 0) {
            [weakSelf insertBannerModel];
            [weakSelf.collectionView reloadData];
        }
    }];
}





- (void)setupUI {
//    QYCLA_GradientView *view = [[QYCLA_GradientView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight - kNavigationBarHeight-kSafeAreaBottomHeight)];
//    view.qyParm_gradientType = YZEGradientTypeTopToBottom;
//    view.qyParm_gradientColorArrays = @[kWhiteColor,kBackgroundColor,kBackgroundColor];
//    [self.view addSubview:view];

    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(170), kScaleWidth(210));
    layout.minimumLineSpacing = kScaleWidth(18);
    layout.minimumInteritemSpacing = kScaleWidth(4);
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin16, 0, kWidth - kMargin16, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.emptyDataSetDelegate = self;
    collectionView.emptyDataSetSource = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[QYCLA_MainLiveCell class] forCellWithReuseIdentifier:kHMD("WQWMainLiveCell")];
    [collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kHMD("celll")];



    [collectionView registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:kHMD("UICollectionReusableViewID")];


    self.collectionView = collectionView;
    [self.view addSubview:collectionView];
    [collectionView whc_AutoSize:kScaleWidth(12) top:kScaleWidth(8) right:kScaleWidth(12) bottom:kTabbarHeight];

    MJWeakSelf
    collectionView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf qyFunc_getData];
    }];
    collectionView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf qyFunc_getData];
    }];
    
//    collectionView.tabAnimated = [TABCollectionAnimated animatedWithCellClass:[QYCLA_MainLiveCell class] cellSize:layout.itemSize];
//    collectionView.tabAnimated.superAnimationType = TABViewSuperAnimationTypeShimmer;
    
//    collectionView.tabAnimated.adjustBlock = ^(TABComponentManager * _Nonnull manager) {
//        manager.animationN(kHMD("qyParm_categoryLab")).width(1).height(1);
//
//        manager.animationN(kHMD("qyParm_inpkImg")).width(1).height(1);;
//
//        manager.animationN(kHMD("roomNameLab")).width(1).height(1);;
//
//    };
//    [collectionView tab_startAnimation];

}



- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.qyParm_listDataArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    YZELiveRoomCategoryModel *model = self.qyParm_listDataArray[indexPath.row];

    if ([model.room_number isEqualToString:kHMD("banner")]) {

        UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("celll") forIndexPath:indexPath];


        if (![cell.contentView viewWithTag:1123]) {
            [self.qyParm_adView removeFromSuperview];
            self.qyParm_adView.tag = 1123;
            [cell.contentView addSubview:self.qyParm_adView];
            self.qyParm_adView.frame = CGRectMake(0, kScaleWidth(2), floor(kScaleWidth(343)), kScaleWidth(80));

        }
        return cell;
    }else{
        QYCLA_MainLiveCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWMainLiveCell") forIndexPath:indexPath];
        if ([model.room_number isEqualToString:kHMD("banner2")]) {

            cell.hidden = true;
        }else{
            cell.hidden = false;
            [cell setModel:model];
        }
        return cell;
    }
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    YZELiveRoomCategoryModel *model = self.qyParm_listDataArray[indexPath.row];
    if ([model.room_number isEqualToString:kHMD("banner")]) {
        return CGSizeMake(kScaleWidth(343), kScaleWidth(88));
    }
    return CGSizeMake(kScaleWidth(170), kScaleWidth(210));
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZELiveRoomCategoryModel *model = self.qyParm_listDataArray[indexPath.row];
    if ([model.room_number isEqualToString:kHMD("banner")]) {

        return;
    }

    NSString *room_id = model.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




    }];
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:@"哎呀，还没有主播开播哦~"];
    string.yy_color = kTitleColor222;
    string.yy_font = kGlobelRegularFont(12);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kIMAGEMake(kHMD("live_main_list_null"));

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -50;
}

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return true;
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

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    YZEBasicBannerModel *model = self.qyParm_bannerArray[index];
    if (model.qyParm_targetType == YZEAppTargetRoom || model.qyParm_targetType == YZEAppTargetRoomNumber) {
        [QYCLA_BuriedPointTool insertPointRoomType:PointRoomBannerEnter];
    }
    [self qyFunc_gotoTargetWithTargetType:model.qyParm_targetType targetUrl:model.carousel_href targetID:model.carousel_id shareFlg:model.share_flg webCategory:YZEWebCarousel];
}



- (UIView *)listView{
    return self.view;
}


- (NSMutableArray *)qyParm_listDataArray {
    if (!_qyParm_listDataArray) {
        _qyParm_listDataArray = @[].mutableCopy;
    }
    return _qyParm_listDataArray;
}

- (NSArray *)qyParm_bgArr{
    if (!_qyParm_bgArr) {
        _qyParm_bgArr = @[@[kColor(0xBF8EFF),kColor(0x54A0FF)],@[kColor(0xFFA49D),kRedColor],@[kColor(0x61DEFA),kColor(0x32BAF3)],@[kColor(0xFFAADB),kPinkColor]];
        _showAnimArr = @[[SDAnimatedImage imageNamed:[kHMD("live_cell_white")qyFunc_AppendGif]],[SDAnimatedImage imageNamed:[kHMD("live_cell_plue")qyFunc_AppendGif]],[SDAnimatedImage imageNamed:[kHMD("live_cell_red2")qyFunc_AppendGif]],[SDAnimatedImage imageNamed:[kHMD("live_cell_blue")qyFunc_AppendGif]],[SDAnimatedImage imageNamed:[kHMD("live_cell_red")qyFunc_AppendGif]]];

    }
    return _qyParm_bgArr;
}

- (NSArray *)qyParm_categoryArr{
    if (!_qyParm_categoryArr) {
        _qyParm_categoryArr = @[kColor(0x54A0FF),kRedColor,kColor(0x3EC6FF),kPinkColor];
    }
    return _qyParm_categoryArr;
}



- (UIView *)returnHeadView {
    UIView *view = [UIView new];



    
    QYCLA_GradientView *qyParm_headView = [[QYCLA_GradientView alloc] init];
    qyParm_headView.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_headView.qyParm_gradientColorArrays = @[kColor(0xEDE0FF),kColor(0xFCF9FF)];
    qyParm_headView.layer.masksToBounds = YES;
    qyParm_headView.layer.cornerRadius = kScaleWidth(6);
    [view addSubview:qyParm_headView];
    qyParm_headView.whc_CenterX(0).whc_Size(kScaleWidth(343), kScaleWidth(60)).whc_TopSpace(0);
    UIImageView *img1 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("live_main_head1"))];

    UIImageView *img2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("live_main_head2"))];

    [qyParm_headView addSubview:img1];
    [qyParm_headView addSubview:img2];
    img1.whc_CenterY(0).whc_LeftSpace(12);
    img2.whc_CenterY(0).whc_RightSpace(17);
    
    NSMutableArray *arr = [NSMutableArray array];
    CGFloat left = 43;
    for (int i = 0; i<3; i++) {
        QYCLA_BUserImageView *img1 = [[QYCLA_BUserImageView alloc]init];
        img1.contentMode = UIViewContentModeScaleAspectFill;

        [qyParm_headView addSubview:img1];
        img1.whc_CenterY(0).whc_RightSpace(left).whc_Size(40, 40);
        left += 8+40;
        img1.hidden = true;
        [arr addObject:img1];
        kCornerViewBorderRadius(img1, 20, 1, [UIColor whiteColor]);
    }
    self.qyParm_rankHeadImgArr = [NSArray arrayWithArray:arr];
    qyParm_headView.userInteractionEnabled = true;
    [qyParm_headView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        QYCLA_WQWLiveRankVC *rank = [[QYCLA_WQWLiveRankVC alloc] init];
        rank.qyParm_isLive = true;
        [self.navigationController pushViewController:rank animated:YES];
    }]];
    return view;
}




@end
