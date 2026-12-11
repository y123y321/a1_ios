
#import "QYCLA_UserRelationBaseController.h"
#import "QYCLA_UserRelationBaseCell.h"
@interface QYCLA_UserRelationBaseController ()

@end

@implementation QYCLA_UserRelationBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.page = 1;
   
    self.parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    [self qyFunc_setUpView];

    if (self.qyParm_doNotNeedRequestFirstTime == NO) {
        [self qyFunc_getData];
    }
    
    if (self.qyParm_doNotneedShowDefaultPage == NO) {
        
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    }
}



- (void)qyFunc_setUpView {

    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = CELL_HEIGHT;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorColor = kLineAlphaColor(0.5);
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    
    if (self.qyParm_doNotneedShowDefaultPage == NO) {
        self.qyParm_associatedScollView = tableView;
    }
    
}

- (void)qyFunc_getData {
 
    self.parameters[@"page"] = @(self.page);


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:self.url.isNotBlank?self.url:qyParm_MCOUserList pamameters:self.parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        self.qyParm_listArray = [data valueForKey:@"list"];



        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (self.qyParm_listArray.count <= 0 || self.qyParm_listArray.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        [self qyFunc_setData];
        
        [self.tableView reloadData];
        
        
        if (self.qyParm_doNotneedShowDefaultPage == NO) {
            [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        if (self.qyParm_doNotneedShowDefaultPage == NO) {
            [self qyFunc_showDefaultPageWithNetworkStatus:NO];
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        if (self.qyParm_doNotneedShowDefaultPage == NO) {
            [self qyFunc_showDefaultPageWithNetworkStatus:NO];
        }
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];
    
    
}

- (void)qyFunc_setData {
    
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(200) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_UserRelationBaseCell *cell = [QYCLA_UserRelationBaseCell qyFunc_cellWithTableView:tableView];
    
    return cell;
}



- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableDictionary *)parameters {
    
    if (!_parameters) {
        _parameters = [NSMutableDictionary dictionary];
    }
    return _parameters;
}

@end
