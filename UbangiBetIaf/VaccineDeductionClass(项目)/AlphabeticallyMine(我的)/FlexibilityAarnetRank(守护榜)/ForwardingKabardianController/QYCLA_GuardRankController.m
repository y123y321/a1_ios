
#import "QYCLA_GuardRankController.h"
#import "QYCLA_GuardHeaderView.h"
#import "QYCLA_GuardRankCell.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_RadioBuyGuardView.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
@interface QYCLA_GuardRankController ()<UITableViewDataSource,UITableViewDelegate>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, weak) QYCLA_GuardHeaderView *qyParm_headerView;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_joinButton;
@end

@implementation QYCLA_GuardRankController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"守护榜";
    self.page = 1;
    self.view.backgroundColor = kColor(0xffffff);
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    [self qyFunc_registObserver];
}

- (void)qyFunc_registObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_guardSuccess:) name:qyParm_MCOBuyGuardSuccessNotification object:nil];
    
}




- (void)qyFunc_setUpView {
    
    QYCLA_GuardHeaderView *qyParm_headerView = [[QYCLA_GuardHeaderView alloc] init];
    qyParm_headerView.qyParm_hostModel = self.qyParm_hostModel;
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = CELL_HEIGHT;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    
    if (![self.qyParm_hostModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        QYCLA_GradientButton *qyParm_joinButton = [[QYCLA_GradientButton alloc] init];
        qyParm_joinButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
        qyParm_joinButton.qyParm_gradientColorArrays = @[kThemeColor2,kThemeColor3];
        [qyParm_joinButton setTitle:@"加入守护团" forState:UIControlStateNormal];
        [qyParm_joinButton setTitleColor:kColor(0xFEFEFE) forState:UIControlStateNormal];
        qyParm_joinButton.titleLabel.font =  kGlobelRegularFont(14);
        [qyParm_joinButton addTarget:self action:@selector(qyFunc_joinGuard) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:qyParm_joinButton];
        self.qyParm_joinButton = qyParm_joinButton;
    }
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
    }];
    
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self qyFunc_getData];
    }];
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    parameters[@"room_id"] = self.room_id;



    parameters[kHMD("guard_user_id")] = self.qyParm_hostModel.user_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/rank/radioGuard") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *rank = [data valueForKey:kHMD("rank")];

        
        NSString *qyParm_total_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"total"]];
        
        self.qyParm_headerView.qyParm_total_count = qyParm_total_count;
        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;

        }
        
        if (rank.count <= 0 || rank.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        
        for (NSDictionary *dic in rank) {
            
            QYCLA_GuardRankLayout *layout = [[QYCLA_GuardRankLayout alloc] init];
            
            QYCLA_GuardRankModel *model = [QYCLA_GuardRankModel qyFunc_modelWithJson:dic];
            
            [layout qyFunc_layoutWithModel:model];
            
            [self.dataSourceArray addObject:layout];
            
        }
        [self.tableView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_GuardRankCell *cell = [QYCLA_GuardRankCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_GuardRankLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout indexPath:indexPath];
    
    return cell;

}


- (void)qyFunc_joinGuard {
    
    QYCLA_RadioBuyGuardView *buy = [[QYCLA_RadioBuyGuardView alloc] initWithFrame:self.view.bounds];
    
    [self.view addSubview:buy];
    
    [buy qyFunc_selectDeFaultGuardType:YZEGuardGold];
    
    [buy qyFunc_setHostDataWithModel:self.qyParm_hostModel room_id:self.room_id];
    
}

- (void)qyFunc_guardSuccess:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *room_total_radio_guard = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_total_radio_guard"]];
    
    self.qyParm_headerView.qyParm_total_count = room_total_radio_guard;
    
    NSString *guard_user_id = [data valueForKey:kHMD("guard_user_id")];

    
    if (![guard_user_id isEqualToString:self.qyParm_hostModel.user_id]) {
        return;
    }
    self.page = 1;
    [self qyFunc_getData];
    
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.view.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(142);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    CGFloat templeY = self.view.height;
    
    if (![self.qyParm_hostModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        
        CGFloat joinButtonW = kScaleWidth(270);
        CGFloat joinButtonH = kScaleWidth(40);
        CGFloat joinButtonX = (self.view.width - joinButtonW) * 0.5;
        CGFloat joinButtonY = self.view.height - joinButtonH - kScaleWidth(20) - kSafeAreaBottomHeight;
        self.qyParm_joinButton.frame = CGRectMake(joinButtonX, joinButtonY, joinButtonW, joinButtonH);
        [self.qyParm_joinButton qyFunc_cornerAllCornersWithCornerRadius:joinButtonH * 0.5];
        
        templeY = joinButtonY - kScaleWidth(20);
        
    }
    
    
    
    CGFloat tableViewX = headerViewX;
    CGFloat tableViewY = self.qyParm_headerView.bottom;
    CGFloat tableViewW = headerViewW;
    CGFloat tableViewH = templeY - tableViewY;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
}

@end
