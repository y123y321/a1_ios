
#import "QYCLA_YZESkillSharingCategoryListVC.h"
#import "QYCLA_YZESkillSharingGodCell.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_SkillSharingHomeModel.h"

#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_YZESkillSharingUserDetailController.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_NewOrderVC.h"

@interface QYCLA_YZESkillSharingCategoryListVC ()<UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout>

@property (nonatomic, copy) void (^qyParm_refreshEndHandler)(void);


@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property (nonatomic, strong) NSIndexPath *qyParm_playIndexPath;


@end
static NSString *const cellReuseId = @"QYCLA_YZESkillSharingGodCell";
@implementation QYCLA_YZESkillSharingCategoryListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    [self qyFunc_setUpView];
    [self qyFunc_setUpRefresh];
    
    if (self.titleName){
        self.gk_navTitle = self.titleName;
    }
    self.gk_navLeftBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(goBack) resourceImage:[UIImage backNavBlackStr]];

    if (self.qyParm_byHome) {
    }else{
        kWeakObj(self);
        self.collectionView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
            kStrongObj(self);
            [self reloadData];
        }];
    }
    [self qyFunc_getData];
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}


- (void)qyFunc_setUpView {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
    layout.itemSize = CGSizeMake(kWidth, kScaleWidth(194));
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0, kNavigationBarHeight, kWidth, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    self.qyParm_associatedScollView = collectionView;
    collectionView.backgroundColor = [UIColor whiteColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[QYCLA_YZESkillSharingGodCell class] forCellWithReuseIdentifier:cellReuseId];
    [self.view addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    [collectionView whc_AutoSize:0 top:0 right:0 bottom:0];
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.collectionView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self qyFunc_getData];
    }];
    
}

- (void)reloadData {
    self.page = 1;
    [self qyFunc_getData];
}
- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    [self reloadData];
}


- (void)qyFunc_getData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[@"pageSize"] = @(qyParm_MCOListMaxcount);

    parameters[kHMD("skill_id")] = self.qyParm_skill_id;

    if ([self.qyParm_skill_id isEqualToString:@"0"]) {



        parameters[kHMD("location")] = kHMD("recommend");

    }else{
        parameters[kHMD("location")] = kHMD("skill");


    }
    parameters[kHMD("sort_category")] = self.sort_category.isNotBlank?self.sort_category:@"";



    parameters[kHMD("gender_category")] = self.gender_category.isNotBlank?self.gender_category:@"";



    parameters[kHMD("min_price")] = self.min_price.isNotBlank?self.min_price:@"";



    parameters[kHMD("max_price")] = self.max_price.isNotBlank?self.max_price:@"";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSKillCategoryUserList pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        if (self.page == 1) {
            [self.dataSourceArray removeAllObjects];
        }
        [self.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserModel class] json:[list yy_modelToJSONString]]];
        if (list.count < 20) {
            [self.collectionView.mj_footer endRefreshingWithNoMoreData];
        }
        [self.collectionView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.collectionView.mj_header endRefreshing];
        [self.collectionView.mj_footer endRefreshing];
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }
    } showLoading:NO];
}



- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    YZESkillSharingCategoryUserModel *model = self.dataSourceArray[indexPath.row];
    return CGSizeMake(kWidth, kScaleWidth(130));
}



- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZESkillSharingCategoryUserModel *model = self.dataSourceArray[indexPath.row];
    QYCLA_YZESkillSharingGodCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:cellReuseId forIndexPath:indexPath];
    [cell setDataModel:model];
    kWeakObj(self);
    cell.qyParm_playVoiceHandler = ^{
        kStrongObj(self);
        [self qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
    };
    cell.yueBlock = ^{
        kStrongObj(self);
        [QYCLA_YZEGlobalTool qyFunc_gotoTaskPlaceOrderByUserid:model.user_id WithSuccessHandler:^{
            
            QYCLA_NewOrderVC *orderVC = [[QYCLA_NewOrderVC alloc] init];
            orderVC.qyParm_skillModel = model;
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:orderVC];
            
        }];
    };
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_YZESkillSharingUserDetailController *vc = [QYCLA_YZESkillSharingUserDetailController new];
    YZESkillSharingCategoryUserModel *model = self.dataSourceArray[indexPath.row];
    vc.model = model;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
}

- (void)qyFunc_didTouchToPlayVoiceWithIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_playIndexPath == nil || self.qyParm_playIndexPath == indexPath) {
        self.qyParm_playIndexPath = indexPath;
        return;
    }
    QYCLA_YZESkillSharingGodCell *cell = (QYCLA_YZESkillSharingGodCell *)[self.collectionView cellForItemAtIndexPath:self.qyParm_playIndexPath];
    [cell qyFunc_changgeVoiceViewPlaying:false];
    self.qyParm_playIndexPath = indexPath;
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(100) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
    } qyParm_hideHandler:nil];

}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}



- (UIScrollView *)listScrollView {
    return self.collectionView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}




-(void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}






- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    [self pasueVoice];
}
- (void)listDidDisappear{
    [self pasueVoice];
}
- (void)dealloc{
}
- (void)pasueVoice {
    if (self.qyParm_playIndexPath != nil ){
        QYCLA_YZESkillSharingGodCell *cell = (QYCLA_YZESkillSharingGodCell *)[self.collectionView cellForItemAtIndexPath:self.qyParm_playIndexPath];
        [cell qyFunc_changgeVoiceViewPlaying:false];
        self.qyParm_playIndexPath = nil;
    }
}

@end
