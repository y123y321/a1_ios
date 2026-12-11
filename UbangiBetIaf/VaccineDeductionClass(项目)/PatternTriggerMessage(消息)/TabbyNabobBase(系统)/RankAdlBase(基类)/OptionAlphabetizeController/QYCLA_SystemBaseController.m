
#import "QYCLA_SystemBaseController.h"
#import "QYCLA_SystemBaseCell.h"

@interface QYCLA_SystemBaseController ()<UITableViewDataSource>
@property (nonatomic, assign) NSInteger page;
@end

@implementation QYCLA_SystemBaseController

- (NSString *)qyFunc_requestPath {
    return @"";
}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
}

- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.contentInset = UIEdgeInsetsMake(0, 0, kScaleWidth(15), 0);

    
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



    parameters[kHMD("show_list_flg")] = @"Y";




    
    [[RequestManager shareInstance] qyFunc_requestWithPath:[self qyFunc_requestPath] pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *qyParm_listArray = [data valueForKey:@"list"];



        
        if (self.page == 1) {
            
            [self.dataSourceArray removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (qyParm_listArray.count <= 0 || qyParm_listArray.count < qyParm_MCOListMaxcount) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        for (NSDictionary *dic in qyParm_listArray) {
            
            QYCLA_SystemBaseModel *model = [QYCLA_SystemBaseModel qyFunc_modelWithJson:dic];
            
            QYCLA_SystemBaseLayout *layout = [[QYCLA_SystemBaseLayout alloc] init];
        
            [layout qyFunc_layoutWithModel:model];
            
            [self.dataSourceArray addObject:layout];
            
        }
        
        [self.tableView reloadData];
        
        
       
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
       
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
        
        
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
    
    QYCLA_SystemBaseCell *cell = [QYCLA_SystemBaseCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_SystemBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    
    return cell;

}



- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_SystemBaseLayout *layout = self.dataSourceArray[indexPath.row];
    return layout.cellHeight;
}



- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}

@end
