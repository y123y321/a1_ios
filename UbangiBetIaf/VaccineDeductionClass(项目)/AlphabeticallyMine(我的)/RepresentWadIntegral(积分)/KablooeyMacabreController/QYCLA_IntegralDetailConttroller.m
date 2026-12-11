
#import "QYCLA_IntegralDetailConttroller.h"
#import "QYCLA_IntegralDetailCell.h"
#import "QYCLA_IntegralDetailModel.h"
@interface QYCLA_IntegralDetailConttroller ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@end

@implementation QYCLA_IntegralDetailConttroller



- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.gk_navTitle = @"积分明细";
    self.view.backgroundColor = kColor(0xffffff);


    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_setUpView {
    
    
    UITableView *tableView = [[UITableView alloc] init];
    self.qyParm_associatedScollView = tableView;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorColor = kLineColor;
    tableView.rowHeight = kScaleWidth(58);
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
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
    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/scoreLog") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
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
            
            QYCLA_IntegralDetailModel *model = [QYCLA_IntegralDetailModel qyFunc_modelWithJson:dic];
            
            [self.dataSourceArray addObject:model];
            
        }

        [self.tableView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
       
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    }  qyFiaHandler:^(NSError * _Nonnull error) {
       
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
    
    QYCLA_IntegralDetailCell *cell = [QYCLA_IntegralDetailCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_IntegralDetailModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}




- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
