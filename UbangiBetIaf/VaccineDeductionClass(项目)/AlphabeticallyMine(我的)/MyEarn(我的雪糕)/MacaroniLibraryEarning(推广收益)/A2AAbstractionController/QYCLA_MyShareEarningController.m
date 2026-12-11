
#import "QYCLA_MyShareEarningController.h"
#import "QYCLA_MyShareEarningHeaderView.h"
#import "QYCLA_MyShareEarningCell.h"
#import "QYCLA_MyShareEarningModel.h"
#import "QYCLA_MyEarningSectionView.h"
#import "QYCLA_ExchangeBaseController.h"
@interface QYCLA_MyShareEarningController ()<UITableViewDataSource, UITableViewDelegate, YZEMyShareEarningHeaderViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, weak) QYCLA_MyShareEarningHeaderView *qyParm_headerView;

@end

@implementation QYCLA_MyShareEarningController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = [NSString stringWithFormat:@"推广%@", kDotName];
    self.page = 1;
    self.view.backgroundColor = kBackgroundColor;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    
    [self qyFunc_getData];
}

- (void)qyFunc_setUpView {
    
    QYCLA_MyShareEarningHeaderView *qyParm_headerView = [[QYCLA_MyShareEarningHeaderView alloc] init];
    qyParm_headerView.delegate = self;
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.bounces = YES;
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorColor = kLineColor;
    tableView.rowHeight = kScaleWidth(74);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    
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
    parameters[@"category"] = kHMD("all");




    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/cashLog") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        for (NSDictionary *dic in list) {
            
            QYCLA_MyShareEarningModel *model = [QYCLA_MyShareEarningModel qyFunc_modelWithJson:dic];
            
            [self.dataSourceArray addObject:model];
            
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
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(100) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyShareEarningCell *cell = [QYCLA_MyShareEarningCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_MyShareEarningModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    
    
    return kScaleWidth(44);
    
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    QYCLA_MyEarningSectionView *sectionView = [[QYCLA_MyEarningSectionView alloc] init];
    sectionView.lineColor = kColor(0xFF9FE5);
    
    return sectionView;
}

- (void)qyFunc_didTouchToWithdrawWithHeaderView:(QYCLA_MyShareEarningHeaderView *)qyParm_headerView{
    
    
}

- (void)qyFunc_didTouchToExchangeWithHeaderView:(nonnull QYCLA_MyShareEarningHeaderView *)qyParm_headerView {
    
    QYCLA_ExchangeBaseController *exchange = [[QYCLA_ExchangeBaseController alloc] init];
    exchange.qyParm_exchangeType = YZEExchangeShare;
    [self.navigationController pushViewController:exchange animated:YES];
    kWeakObj(self);
    exchange.qyParm_updateHandler = ^{
        
        kStrongObj(self);
        
        if (self.qyParm_updateHandler) {
            self.qyParm_updateHandler();
        }
        
        [qyParm_headerView qyFunc_updateShareEarning];
        
        self.page = 1;
        [self qyFunc_getData];
    };
    
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.view.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(180);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    CGFloat tableViewX = headerViewX;
    CGFloat tableViewY = self.qyParm_headerView.bottom;
    CGFloat tableViewW = headerViewW;
    CGFloat tableViewH = self.view.height - tableViewY;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}




@end
