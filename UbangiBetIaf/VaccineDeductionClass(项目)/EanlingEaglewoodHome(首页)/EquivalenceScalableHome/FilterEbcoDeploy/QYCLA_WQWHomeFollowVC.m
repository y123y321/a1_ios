
#import "QYCLA_WQWHomeFollowVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HNZoneCell.h"
#import "QYCLA_HNZoneDetailPageController.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "QYCLA_TagViewModel.h"

#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"

#import "QYCLA_DiscoveryBaseSectionView.h"

#import "QYCLA_WQWFollowPartyCell.h"
#import "QYCLA_YZEHomePartyCollectionCell.h"
#import "QYCLA_WQWLiveRoomCell.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_HomeFollowModel.h"
#import "QYCLA_DiscoveryBaseSectionView.h"

#import "QYCLA_XZZoneBaseVC.h"
#import "QYCLA_VoiceRoomTool.h"


@interface WQWHomeFollowHeadView:UIView<UICollectionViewDelegate,UICollectionViewDataSource,DZNEmptyDataSetSource>
@property (strong, nonatomic) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *qyParm_listDataArray;

@property (strong, nonatomic) UICollectionView *collectionView2;
@property (nonatomic, strong) NSMutableArray *listDataArray2;

@property (strong, nonatomic) QYCLA_DiscoveryBaseSectionView *head1;
@property (strong, nonatomic) QYCLA_DiscoveryBaseSectionView *head2;
@property (strong, nonatomic) QYCLA_DiscoveryBaseSectionView *head3;

@property(nonatomic, strong) QYCLA_HomeFollowModel *model;
@property(nonatomic, assign) NSInteger qyParm_dymicCount;
@end

@implementation WQWHomeFollowHeadView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
        [self refreshData];
    }
    return self;
}



- (void)setupUI {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(164), kScaleWidth(215));
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin15, 0, kWidth - kMargin15, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xFFFFFF);
    collectionView.emptyDataSetSource = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[QYCLA_WQWLiveRoomCell class] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_WQWLiveRoomCell")];


    self.collectionView = collectionView;


    UICollectionViewFlowLayout *layout2 = [[UICollectionViewFlowLayout alloc] init];
    layout2.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout2.minimumLineSpacing = 10;
    layout2.itemSize = CGSizeMake(kScaleWidth(232), kScaleWidth(90));
    UICollectionView *collectionView2 = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin15, 0, kWidth - kMargin15, kHeight - kNavigationBarHeight) collectionViewLayout:layout2];
    collectionView2.dataSource = self;
    collectionView2.delegate = self;
    collectionView2.backgroundColor = kColor(0xFFFFFF);
    collectionView2.showsHorizontalScrollIndicator = NO;
    [collectionView2 qyFunc_contentInsetAdjustmentBehavior];
    [collectionView2 registerClass:[QYCLA_WQWFollowPartyCell class] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_WQWFollowPartyCell")];


    self.collectionView2 = collectionView2;

    
    
    QYCLA_DiscoveryBaseSectionView *head1 = [[QYCLA_DiscoveryBaseSectionView alloc] init];
    [head1 qyFunc_dSetimg:@"icon-直播中"];
    [head1 qyFunc_setTitle:@"直播中"];
    self.head1 = head1;
    [self addSubview:head1];

    QYCLA_DiscoveryBaseSectionView *head2 = [[QYCLA_DiscoveryBaseSectionView alloc] init];
    [head2 qyFunc_dSetimg:@"icon-派对"];
    [head2 qyFunc_setTitle:@"派对中"];
    self.head2 = head2;
    [self addSubview:head2];

    QYCLA_DiscoveryBaseSectionView *head3 = [[QYCLA_DiscoveryBaseSectionView alloc] init];
    [head3 qyFunc_dSetimg:@"icon-关注动态"];
    [head3 qyFunc_setTitle:@"动态"];
    [head3 setQyParm_moreHandler:^{
        QYCLA_XZZoneBaseVC *coin = [[QYCLA_XZZoneBaseVC alloc] init];
        [coin setQyParm_defaultIndex:2];
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:coin animated:YES];
    }];
    [self addSubview:head3];
    self.head3 = head3;

    
    [self addSubview:collectionView];
    [self addSubview:collectionView2];
    head1.backgroundColor = [UIColor clearColor];
    head2.backgroundColor = [UIColor clearColor];
    head3.backgroundColor = [UIColor clearColor];

    
    head1.whc_TopSpace(kScaleWidth(2)).whc_Height(kScaleWidth(45)).whc_LeftSpace(0).whc_RightSpace(0);
    collectionView.whc_LeftSpace(kMargin16).whc_TopSpaceToView(0, head1).whc_RightSpace(0).whc_Height(kScaleWidth(220));
    head2.whc_TopSpaceToView(0, collectionView).whc_Height(kScaleWidth(45)).whc_LeftSpace(0).whc_RightSpace(0);
    collectionView2.whc_LeftSpace(kScaleWidth(4)).whc_TopSpaceToView(0, head2).whc_RightSpace(0).whc_Height(kScaleWidth(90));
    head3.whc_TopSpaceToView(0, collectionView2).whc_Height(kScaleWidth(45)).whc_LeftSpace(0).whc_RightSpace(0);
}

- (void)setModel:(QYCLA_HomeFollowModel *)model{
    _model = model;
    [self refreshData];
}
- (void)refreshData {
        [self.qyParm_listDataArray removeAllObjects];
        [self.qyParm_listDataArray addObjectsFromArray:self.model.live_follow_user_room];
        [self.listDataArray2 removeAllObjects];
        [self.listDataArray2 addObjectsFromArray:self.model.follow_room];
        
        CGFloat headH = kScaleWidth(45);
        CGFloat height = kScaleWidth(220)+headH;

    if (self.model.live_follow_user_room.count > 0){
        self.head1.hidden = false;
        self.collectionView.whc_Height(kScaleWidth(220));
    }else{
        self.head1.hidden = true;
        height -= kScaleWidth(40);
        self.collectionView.whc_Height(kScaleWidth(180));
    }
    
        if (self.model.follow_room.count > 0) {
            self.head2.hidden = false;
            height += headH + kScaleWidth(90);
            self.head2.whc_Height(headH);
            self.collectionView2.whc_Height(kScaleWidth(90));
        }else{
            self.head2.hidden = true;
            self.head2.whc_Height(0);
            self.collectionView2.whc_Height(0);

        }
        if (self.qyParm_dymicCount > 0) {
            self.head3.whc_Height(headH);
            self.head3.hidden = false;
            height += headH;
        }else{
            self.head3.hidden = true;
            self.head3.whc_Height(0);
        }
        [self.collectionView reloadData];
        [self.collectionView2 reloadData];
        self.frame = CGRectMake(0, 0, kWidth,height);
}



- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    if (collectionView == self.collectionView2) {
        return self.listDataArray2.count;
    }
    return self.qyParm_listDataArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    if (collectionView == self.collectionView2) {
        QYCLA_WQWFollowPartyCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_WQWFollowPartyCell") forIndexPath:indexPath];


        [cell setModel:self.listDataArray2[indexPath.row]];
        return cell;
    }
    QYCLA_WQWLiveRoomCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_WQWLiveRoomCell") forIndexPath:indexPath];


    [cell setModel2:self.qyParm_listDataArray[indexPath.row]];
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    NSString *room_id = @"";




    if (collectionView == self.collectionView2) {
        WQWHomeFollowRoomModel *model = self.listDataArray2[indexPath.row];
        room_id = model.room_id;
    }else{
        WQWHomeFollowRoomModel *model = self.qyParm_listDataArray[indexPath.row];
        room_id = model.room_id;
    }
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




    }];
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:[self.model.has_follow_user isEqualToString:@"Y"]?@"还没有主播开播哦~":@"没有添加过关注哦~"];
    string.yy_color = kTitleColor222;
    string.yy_font = kGlobelRegularFont(12);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    UIImage *qyParm_img = [self.model.has_follow_user isEqualToString:@"Y"]?kIMAGEMake(kHMD("live_main_list_null")):kIMAGEMake(kHMD("live_main_list_null"));
    return qyParm_img;
}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return 0;
}


- (NSMutableArray *)qyParm_listDataArray {
    if (!_qyParm_listDataArray) {
        _qyParm_listDataArray = @[].mutableCopy;
    }
    return _qyParm_listDataArray;
}
- (NSMutableArray *)listDataArray2 {
    if (!_listDataArray2) {
        _listDataArray2 = @[].mutableCopy;
    }
    return _listDataArray2;
}


@end





@interface QYCLA_WQWHomeFollowVC ()<UITableViewDelegate,UITableViewDataSource,UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, strong) NSMutableArray *qyParm_zoneDataArr;
@property (nonatomic, strong) QYCLA_HNZoneLayout *qyParm_playingLayout;
@property (nonatomic, weak) UITableView *tableView;


@property (strong, nonatomic) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *qyParm_likeArray;

@property (nonatomic, strong) UIView *qyParm_footView;

@property (nonatomic, weak) WQWHomeFollowHeadView *qyParm_headView;
@end

@implementation QYCLA_WQWHomeFollowVC

- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("first_page_interest");

}

- (void)viewToTop {
    [self.tableView scrollToTop];
}

- (void)viewDidLoad {
    [super viewDidLoad];

    [self setupUI];
    
    [self qyFunc_getData];
    self.tableView.backgroundColor = [UIColor clearColor];
}
- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
}

- (void)setupUI {



    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.view addSubview:tableView];
    tableView.tableFooterView = [[UIView alloc] init];
    self.tableView = tableView;
    [tableView whc_AutoSize:0 top:kNoStatusNavigationBarHeight+kStatusBarHeight+15 right:0 bottom:0];
    
    
    self.qyParm_footView.height = kScaleWidth(45);
    tableView.tableFooterView = self.qyParm_footView;
    
    WQWHomeFollowHeadView *head = [WQWHomeFollowHeadView new];
    tableView.tableHeaderView = head;
    self.qyParm_headView = head;

    MJWeakSelf;
    tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf qyFunc_getData];
    }];

}

- (void)qyFunc_getData {
    [self getCollectData];
}

- (void)getFollowData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/follow") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {


        QYCLA_HomeFollowModel *model = [QYCLA_HomeFollowModel qyFunc_modelWithJson:[responseObject objectForKey:@"d"]];




        weakSelf.qyParm_headView.qyParm_dymicCount = weakSelf.qyParm_zoneDataArr.count;
        [weakSelf.qyParm_headView setModel:model];
        weakSelf.tableView.tableHeaderView = weakSelf.qyParm_headView;
        [weakSelf.qyParm_likeArray removeAllObjects];
        [weakSelf.qyParm_likeArray addObjectsFromArray:model.guess_you_like];
        [weakSelf.collectionView reloadData];
        weakSelf.qyParm_footView.height = kScaleWidth(65)+kScaleWidth(215)*(ceil(model.guess_you_like.count/2.0));
        weakSelf.tableView.tableFooterView = weakSelf.qyParm_footView;
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)getCollectData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("position")] = kHMD("follow");




    parameters[kHMD("pagesize")] = @"3";




    parameters[@"page"] = @(1);


    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *items = [data valueForKey:kHMD("items")];

        [weakSelf.qyParm_zoneDataArr removeAllObjects];
        for (NSDictionary *dic in items) {
            HNZoneModel *qyParm_zoneModel = [HNZoneModel qyFunc_modelWithJson:dic];
            QYCLA_HNZoneLayout *layout = [[QYCLA_HNZoneLayout alloc] init];
            if ([qyParm_zoneModel.short_posts_id isEqualToString:weakSelf.qyParm_playingLayout.qyParm_zoneModel.short_posts_id]) {
                qyParm_zoneModel.isPlaying = YES;
                weakSelf.qyParm_playingLayout = layout;
            }
            [layout qyFunc_layoutWithZoneModel:qyParm_zoneModel];
            [weakSelf.qyParm_zoneDataArr addObject:layout];
        }
        [weakSelf.tableView reloadData];
        
        [weakSelf getFollowData];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:NO];
}







- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.qyParm_likeArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    WQWHomeFollowRoomModel *model = self.qyParm_likeArray[indexPath.row];
    if ([model.type isEqualToString:kHMD("live")]) {

        QYCLA_WQWLiveRoomCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_WQWLiveRoomCell") forIndexPath:indexPath];


        [cell setModel2:model];
        return cell;
    }
    QYCLA_YZEHomePartyCollectionCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_YZEHomePartyCollectionCell") forIndexPath:indexPath];


    [cell qyFunc_setCellDataWithModel3:model];
    return cell;
}




- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    WQWHomeFollowRoomModel *model = self.qyParm_likeArray[indexPath.row];
    NSString *room_id = model.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




    }];
}

- (UIView *)qyParm_footView{
    if (!_qyParm_footView) {
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(45))];
        view.backgroundColor = [UIColor whiteColor];
        QYCLA_DiscoveryBaseSectionView *qyParm_doughnutSectionView = [[QYCLA_DiscoveryBaseSectionView alloc] init];
        [qyParm_doughnutSectionView qyFunc_dSetimg:@"icon-猜你喜欢"];
        [qyParm_doughnutSectionView qyFunc_setTitle:@"热门房间"];
        [view addSubview:qyParm_doughnutSectionView];

        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        layout.itemSize = CGSizeMake(kScaleWidth(164), kScaleWidth(215));
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin15, 0, kWidth - kMargin15, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = kColor(0xFFFFFF);
        [collectionView qyFunc_contentInsetAdjustmentBehavior];
        collectionView.bounces = false;
        collectionView.scrollEnabled = false;
        [collectionView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_YZEHomePartyCollectionCell")];


        [collectionView registerClass:[QYCLA_WQWLiveRoomCell class] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_WQWLiveRoomCell")];


        self.collectionView = collectionView;
        [view addSubview:collectionView];
        
        qyParm_doughnutSectionView.whc_TopSpace(0).whc_Height(kScaleWidth(45)).whc_LeftSpace(0).whc_RightSpace(0);
        collectionView.whc_TopSpace(kScaleWidth(45)).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_BottomSpace(0);
        _qyParm_footView = view;
    }
    return _qyParm_footView;
}



- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_zoneDataArr.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HNZoneCell *cell = [QYCLA_HNZoneCell qyFunc_createCellWithTableView:tableView];
    QYCLA_HNZoneLayout *layout = self.qyParm_zoneDataArr[indexPath.row];
    [cell qyFunc_setCellDataWithLayout:layout indexPath:indexPath];
    kWeakObj(self);
    cell.qyParm_clickHandler = ^(NSIndexPath * _Nonnull indexPath, QYCLA_HNZoneLayout * _Nonnull layout, TTZZoneDetailViewClickType type, QYCLA_HNZoneCell * _Nonnull cell) {
        kStrongObj(self);
        if (type == TTZZoneDetailViewClickAvatar) {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: layout.qyParm_zoneModel.user_id];

        } else if (type == TTZZoneDetailViewClickMore) {
            [self ttz_showPopViewWithIndexPath:indexPath layout:layout cell:cell];
        } else if (type == TTZZoneDetailViewClickLike) {
            [self ttz_followWithIndexPath:indexPath layout:layout cell:cell];
        } else if (type == TTZZoneDetailViewClickVoice) {
            [self qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
        } else if (type == TTZZoneDetailViewClickGift) {
        }
    };
    cell.qyParm_tagClickHandler = ^(id  _Nonnull model) {
        XZTagModel *qyParm_tagModel = model;
        QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
        vc.qyParm_tag_id = qyParm_tagModel.short_posts_tag_id;
        [self.navigationController pushViewController:vc animated:YES];
    };
    return cell;
}


- (void)qyFunc_didTouchToPlayVoiceWithIndexPath:(NSIndexPath *)indexPath {
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    QYCLA_HNZoneLayout *layout = self.qyParm_zoneDataArr[indexPath.row];
    if ([QYCLA_CZHAudioPlayer shareInstance].isPlaying == YES) {
        if (layout.qyParm_zoneModel.isPlaying == YES) {
            [self qyFunc_pauseWithLayout:layout];
        } else {
            [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
            [self qyFunc_playWithLayout:layout];
        }
    } else {
        [self qyFunc_playWithLayout:layout];
    }
}

- (void)qyFunc_playWithLayout:(QYCLA_HNZoneLayout *)layout {
    NSInteger index = [self.qyParm_zoneDataArr indexOfObject:layout];
    self.qyParm_playingLayout = layout;
    HNZoneModel *qyParm_listModel = layout.qyParm_zoneModel;
    qyParm_listModel.isPlaying = YES;
    [layout qyFunc_layoutWithZoneModel:qyParm_listModel];
    QYCLA_HNZoneCell *cell = (QYCLA_HNZoneCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    [cell qyFunc_setCellDataWithLayout:layout indexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        kWeakObj(self);
        [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:layout.qyParm_zoneModel.short_posts_voice_url qyParm_finishPlayingHandler:^{
            kStrongObj(self);
            [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
        }];
    });
}


- (void)qyFunc_pauseWithLayout:(QYCLA_HNZoneLayout *)layout {
    NSInteger index = [self.qyParm_zoneDataArr indexOfObject:layout];
    HNZoneModel *qyParm_listModel = layout.qyParm_zoneModel;
    qyParm_listModel.isPlaying = NO;
    [layout qyFunc_layoutWithZoneModel:qyParm_listModel];
    QYCLA_HNZoneCell *cell = (QYCLA_HNZoneCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    [cell qyFunc_setCellDataWithLayout:layout indexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    self.qyParm_playingLayout = nil;
}

- (void)ttz_showPopViewWithIndexPath:(NSIndexPath *)indexPath layout:(QYCLA_HNZoneLayout *)layout cell:(QYCLA_HNZoneCell *)cell {
    [QYCLA_CommonRequestManager qyFunc_requestZoneWithUser_id:layout.qyParm_zoneModel.user_id posts_id:layout.qyParm_zoneModel.short_posts_id byView:cell.containerView.qyParm_moreButton];
}

- (void)ttz_followWithIndexPath:(NSIndexPath *)indexPath layout:(QYCLA_HNZoneLayout *)layout cell:(QYCLA_HNZoneCell *)cell {
    HNZoneModel *qyParm_zoneModel = layout.qyParm_zoneModel;
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = qyParm_zoneModel.short_posts_id;


    if (qyParm_zoneModel.posts_like_id == YES) {
        parameters[kHMD("is_like")] = @"N";




    } else {
        parameters[kHMD("is_like")] = @"Y";




    }
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/like") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSInteger count = [qyParm_zoneModel.short_posts_like_num integerValue];
        if (qyParm_zoneModel.posts_like_id == YES) {
            count--;
        } else {
            count++;
        }
        qyParm_zoneModel.short_posts_like_num = [NSString stringWithFormat:kHMD("%ld"), count];


        qyParm_zoneModel.posts_like_id = !qyParm_zoneModel.posts_like_id;
        [layout qyFunc_layoutWithZoneModel:qyParm_zoneModel];
        [cell qyFunc_setCellDataWithLayout:layout indexPath:indexPath];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}



- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    __block QYCLA_HNZoneLayout *layout = self.qyParm_zoneDataArr[indexPath.row];
    __block HNZoneModel *qyParm_zoneModel = layout.qyParm_zoneModel;
    
    qyParm_zoneModel.isPlaying = NO;
    QYCLA_HNZoneDetailPageController *qyParm_detail = [[QYCLA_HNZoneDetailPageController alloc] init];
    qyParm_detail.qyParm_posts_id = qyParm_zoneModel.short_posts_id;
    qyParm_detail.qyParm_listZoneModel = qyParm_zoneModel;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_detail animated:YES];
    kLog(@"----qyParm_zoneModel=%@", qyParm_zoneModel);
    
    
    kWeakObj(self);
    qyParm_detail.qyParm_returnHandler = ^(HNZoneModel * _Nonnull newestZoneModel) {
        kStrongObj(self);
        kLog(@"----newestZoneModel=%@", newestZoneModel);
        qyParm_zoneModel.showAllText = NO;
        qyParm_zoneModel.isPlaying = NO;
        qyParm_zoneModel.posts_like_id = newestZoneModel.posts_like_id;
        qyParm_zoneModel.short_posts_watch_num = newestZoneModel.short_posts_watch_num;
        qyParm_zoneModel.short_posts_collect_num = newestZoneModel.short_posts_collect_num;
        qyParm_zoneModel.short_posts_like_num = newestZoneModel.short_posts_like_num;
        qyParm_zoneModel.short_posts_comment_num = newestZoneModel.short_posts_comment_num;
        qyParm_zoneModel.short_posts_gift_num = newestZoneModel.short_posts_gift_num;
        
        [layout qyFunc_layoutWithZoneModel:qyParm_zoneModel];
        
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    };
    
    qyParm_detail.qyParm_deleteHandler = ^{
        kStrongObj(self);
        [self.qyParm_zoneDataArr removeObject:layout];
        [self.tableView reloadData];
    };
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_zoneDataArr.count == 0) {
        return CGFLOAT_MIN;
    }
    QYCLA_HNZoneLayout *layout = self.qyParm_zoneDataArr[indexPath.row];
    return layout.cellHeight;
}








- (UIView *)listView{
    return self.view;
}





- (NSMutableArray *)qyParm_zoneDataArr {
    
    if (!_qyParm_zoneDataArr) {
        _qyParm_zoneDataArr = [NSMutableArray array];
    }
    
    return _qyParm_zoneDataArr;
}

- (NSMutableArray *)qyParm_likeArray {
    if (!_qyParm_likeArray) {
        _qyParm_likeArray = @[].mutableCopy;
    }
    return _qyParm_likeArray;
}



@end
